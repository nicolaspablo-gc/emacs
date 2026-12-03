;;; magit-line-numbers.el --- Show file line numbers in Magit diff hunks.  -*- lexical-binding: t; -*-

;; Copyright (C) 2026  Nicolas Pablo Gonzalez Carrasco

;; Author: Nicolas Pablo Gonzalez Carrasco <nico@asus-zenbook-13>
;; Keywords: tools
;; Package-Requires: ((emacs "28.1") (magit "20200426"))

;; This program is free software; you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <https://www.gnu.org/licenses/>.

;;; Commentary:

;; Show the old and new file line numbers next to every hunk line in Magit
;; diffs, the way git-delta's `line-numbers' or other diff tools do:
;;
;;     44 │ 44 │   niveles.
;;     46 │    │ - The activity's unit of WiFi work...
;;        │ 46 │ + The activity's record of its NCE reads...
;;
;; Enable globally with `magit-line-numbers-mode'.
;;
;; How it works: `magit-diff-wash-diffs-hook' runs on the raw git output
;; before Magit parses it.  This package walks that text, reads the
;; starting line numbers from each `@@ -a,b +c,d @@' header, and adds a
;; display-only `line-prefix' text property to each hunk body line.  The
;; buffer text is left untouched, so Magit's hunk parsing, line counting
;; and patch extraction (stage, unstage, discard, visit file) keep seeing
;; lines that start with [-+ ].  This is what makes it safe where delta's
;; own `line-numbers' is not: delta inserts the numbers as real text
;; before Magit parses the buffer (see magit-delta issue #13).
;;
;; Faces default to the modus-vivendi palette.  For a light theme,
;; override `magit-line-numbers-minus', `-plus', `-context' and
;; `-separator' in the theme itself.
;;
;; Limitations:
;; - Combined diffs (merge conflicts, `@@@' headers) get no line numbers.
;; - The hunk header line is not annotated (Magit already shows it).

;;; Code:

(require 'magit)

(defgroup magit-line-numbers nil
  "Show file line numbers in Magit diff hunks."
  :group 'magit-diff
  :group 'magit-modes)

(defcustom magit-line-numbers-width 4
  "Width of each of the two line-number columns."
  :type 'natnum
  :group 'magit-line-numbers)

(defcustom magit-line-numbers-separator "│"
  "String printed after each line-number column."
  :type 'string
  :group 'magit-line-numbers)

(defface magit-line-numbers-minus
  '((t :foreground "#ffbfbf" :background "#380a0f"))
  "Line-number cell for removed lines.")

(defface magit-line-numbers-plus
  '((t :foreground "#a0e0a0" :background "#002910"))
  "Line-number cell for added lines.")

(defface magit-line-numbers-context
  '((t :foreground "#989898" :background "#1e1e1e"))
  "Line-number cell for context lines.")

(defface magit-line-numbers-separator
  '((t :foreground "#646464"))
  "Separator after each line-number column.")

(defconst magit-line-numbers--hunk-header-re
  "^@@ -\\([0-9]+\\)\\(?:,[0-9]+\\)? +\\+\\([0-9]+\\)"
  "Regexp for the start of a unified diff hunk header.
Submatch 1 and 2 are the first old and new line number.")

(defun magit-line-numbers--cell (number face)
  "Make one column: NUMBER right-aligned in FACE, or blank when nil, then the separator."
  (concat (if number
              (propertize (format (format "%%%dd" magit-line-numbers-width) number)
                          'face face)
            (make-string magit-line-numbers-width ?\s))
          (propertize magit-line-numbers-separator
                      'face 'magit-line-numbers-separator)))

(defun magit-line-numbers-annotate-diff ()
  "Add old/new file line numbers as a `line-prefix' to every hunk body line.

Intended for `magit-diff-wash-diffs-hook', on raw git diff output.
Context lines carry both numbers, removed lines only the old one, added
lines only the new one."
  (save-excursion
    (goto-char (point-min))
    (let ((inhibit-read-only t) (in-hunk nil) (old 0) (new 0))
      (while (not (eobp))
        (cond
         ((looking-at "^@@")
          (setq in-hunk (looking-at magit-line-numbers--hunk-header-re))
          (when in-hunk
            (setq old (string-to-number (match-string 1))
                  new (string-to-number (match-string 2)))))
         ((looking-at "^diff ")
          (setq in-hunk nil))
         ((and in-hunk (memq (char-after) '(?\s ?- ?+)))
          (let* ((marker (char-after))
                 (old-p (memq marker '(?\s ?-)))
                 (new-p (memq marker '(?\s ?+)))
                 (face (pcase marker
                         (?- 'magit-line-numbers-minus)
                         (?+ 'magit-line-numbers-plus)
                         (_  'magit-line-numbers-context))))
            (put-text-property
             (point) (1+ (point)) 'line-prefix
             (concat (magit-line-numbers--cell (and old-p old) face)
                     (magit-line-numbers--cell (and new-p new) face)
                     " "))
            (when old-p (setq old (1+ old)))
            (when new-p (setq new (1+ new))))))
        (forward-line 1)))))

;;;###autoload
(define-minor-mode magit-line-numbers-mode
  "Show old and new file line numbers next to hunk lines in Magit diffs."
  :global t
  (if magit-line-numbers-mode
      (add-hook 'magit-diff-wash-diffs-hook #'magit-line-numbers-annotate-diff)
    (remove-hook 'magit-diff-wash-diffs-hook #'magit-line-numbers-annotate-diff)))

(provide 'magit-line-numbers)
;;; magit-line-numbers.el ends here
