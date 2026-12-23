;;; my-bindings.el --- My init bindings.           -*- lexical-binding: t; -*-

;; Copyright (C) 2026  Nicolas Pablo Gonzalez Carrasco

;; Author: Nicolas Pablo Gonzalez Carrasco <nico@laptop-nico>
;; Keywords:

;; This program is free software; you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public Licensen
;; along with this program.  If not, see <https://www.gnu.org/licenses/>.

;;; Commentary:

;; One file for all bindings.

;;; Code:

;;;; Requirements

(require 'eglot)
(require 'modal)
(require 'modal-variant)
(require 'my-init-helpers)
(require 'my-faces)
(require 'my-vars)
(require 'rx)
(require 'ui-simple-theme)
(require 'tab-bar-icons)

;;;; Variables

;; Do this before anything that could write to custom file.
(setq custom-file my-custom-file)

(setq auto-dark-themes '((modus-vivendi ui-simple) (modus-operandi ui-simple)))
(setq agent-shell-context-sources '(files region error))
(setq breadcrumb-imenu-crumb-separator (propertize " > " 'face '(:height 0.5))) ;; dont ask
(setq breadcrumb-imenu-max-length 1.0)
(setq bookmark-save-flag 1)
(setq completion-styles '(initials partial-completion basic partial-completion emacs22 orderless))
(setq create-lockfiles nil)
(setq custom-file (locate-user-emacs-file "custom.el"))
(setq custom-safe-themes t)
(setq delete-pair-blink-delay 0)
(setq dictionary-server "dict.org")
(setq display-time-format " %d %b, %H:%M")
(setq display-time-default-load-average nil)
(setq display-time-mail-function #'ignore)
(setq echo-bar-format 'global-mode-string)
(setq echo-bar-minibuffer nil)
(setq ediff-merge-split-window-function #'split-window-horizontally)
(setq ediff-split-window-function #'split-window-horizontally)
(setq ediff-window-setup-function 'ediff-setup-windows-plain)
(setq enable-recursive-minibuffers t)
(setq epg-pinentry-mode 'loopback)
(setq desktop-environment-brightness-small-increment "1%+")
(setq desktop-environment-brightness-small-decrement "1%-")
(setq fit-window-to-buffer-horizontally t)
(setopt flymake-error-bitmap '(flymake-double-exclamation-mark error))
(setopt flymake-warning-bitmap '(exclamation-mark warning))
(setopt flymake-note-bitmap '(exclamation-mark success))
(setq highlight-indent-guides-auto-enabled nil)
(setq highlight-indent-guides-bitmap-function #'highlight-indent-guides--bitmap-line)
(setq highlight-indent-guides-method 'bitmap)
(setq inhibit-startup-screen t)
(setq initial-buffer-choice #'vterm)
(setq kill-whole-line t)
(setq magit-bury-buffer-function #'my-x-magit-bury-buffer-function)
(setq magit-delta-default-dark-theme "modus-vivendi")
(setq magit-delta-default-light-theme "modus-operandi")
(setq magit-delta-hide-plus-minus-markers nil)
(setq magit-format-file-function (if (display-graphic-p) #'magit-format-file-nerd-icons #'magit-format-file-default))
(setq make-backup-files nil)
(setq modal-global-mode-cursor-color "royal blue")
(setq nerd-icons-scale-factor 0.85)
(setq olivetti-style 'fancy)
(setq outline-blank-line t)
(setq org-gcal-remove-api-cancelled-events t)
(setq plstore-cache-passphrase-for-symmetric-encryption t)
(setq project-buffers-viewer #'project-list-buffers-buffer-menu)
(setq recenter-positions '(top middle bottom))
(setq ring-bell-function #'ignore)
(setq shr-max-width 80)
(setq shr-use-fonts nil)
(setq tab-always-indent 'complete)
(setq tab-line-new-button-show nil)
(setq tab-line-tabs-function #'tab-line-tabs-window-buffers)
(setq tab-line-tab-name-function #'tab-line-tab-name-truncated-buffer)
(setq telega-chat-show-avatars nil)
(setq telega-notifications-msg-body-limit 0)
(setq telega-mode-line-format
      '("   "
        (:eval
         (let ((unread (telega-mode-line-unread-unmuted)))
           (when unread
             (concat
              (nerd-icons-faicon "nf-fae-telegram"
                                 :face 'nerd-icons-blue-alt   ; or any face, e.g. 'telega-blue
                                 :v-adjust 0.10)
              unread))))))
(setq text-scale-mode-step 1.05)
(setq theme-reload-themes '(ui-simple))
(setq tramp-copy-size-limit nil)
(setq tramp-default-method "ssh")
(setq use-short-answers t)
(setq vc-follow-symlinks t)
(setq vterm-copy-mode-remove-fake-newlines t)
(setq vterm-max-scrollback 100000)

(setq major-mode-remap-alist
      (alistq python-mode python-ts-mode
              html-mode web-mode
              mhtml-mode web-mode))

(setq my-x-dired-external-files-regexp
      (rx "."
          (or "png"
              (seq "jp" (? "e") "g")
              "svg")
          string-end))

(setq openwith-associations
      '(("\\.xlsx\\'" "libreoffice" (file))))

(setq treesit-language-source-alist
      '((bash "https://github.com/tree-sitter/tree-sitter-bash" "v0.23.3")
        (c "https://github.com/tree-sitter/tree-sitter-c")
        (cpp "https://github.com/tree-sitter/tree-sitter-cpp" "v0.22.0")
        (css "https://github.com/tree-sitter/tree-sitter-css")
        (go "https://github.com/tree-sitter/tree-sitter-go" "v0.23.4")
        (html "https://github.com/tree-sitter/tree-sitter-html")
        (javascript "https://github.com/tree-sitter/tree-sitter-javascript")
        (json "https://github.com/tree-sitter/tree-sitter-json")
        (python "https://github.com/tree-sitter/tree-sitter-python" "v0.23.6")
        (rust "https://github.com/tree-sitter/tree-sitter-rust")
        (toml "https://github.com/tree-sitter-grammars/tree-sitter-toml")
        (tsx "https://github.com/tree-sitter/tree-sitter-typescript" "master" "tsx/src")
        (typescript "https://github.com/tree-sitter/tree-sitter-typescript" "master" "typescript/src")
        (yaml "https://github.com/tree-sitter-grammars/tree-sitter-yaml" "v0.7.2")))

(setq
 webjump-sites
 '(("DuckDuckGo" . [simple-query "duckduckgo.com" "duckduckgo.com/?q=" ""])
   ("Wikipedia" . [simple-query "wikipedia.org" "wikipedia.org/wiki/" ""])
   ("SpanishDict" . [simple-query "https://spanishdict.com" "https://spanishdict.com/translate/" ""])))

(setq-default cursor-type 'bar)
(setq-default line-spacing 2)
(setq-default olivetti-body-width 0.65)
(setq-default indent-tabs-mode nil)



;; Org

(setq org-agenda-restore-windows-after-quit t)
(setq org-agenda-search-view-max-outline-level 1)
(setq org-agenda-sort-notime-is-late nil)
(setq org-agenda-span 14)
(setq org-agenda-sticky t)
(setq org-agenda-tags-column 0)
(setq org-agenda-time-leading-zero t)
(setq org-agenda-tags-todo-honor-ignore-options t)
(setq org-agenda-todo-ignore-scheduled 'future)
(setq org-agenda-todo-keyword-format "%s")
(setq org-agenda-use-time-grid t)
(setq org-agenda-window-setup 'current-window)
(setq org-appear-autoemphasis t)
(setq org-appear-autolinks t)
(setq org-appear-autosubmarkers t)
(setq org-archive-location ".archive/%s::")
(setq org-babel-no-eval-on-ctrl-c-ctrl-c t)
(setq org-capture-bookmark nil)
(setq org-clock-into-drawer "LOG")
(setq org-confirm-babel-evaluate nil)
(setq org-confirm-elisp-link-function #'y-or-n-p)
(setq org-cycle-separator-lines 0)
(setq org-deadline-warning-days 1)
(setq org-ellipsis (format " [%s]" (if (display-graphic-p) "…" "...")))
(setq org-fontify-done-headline t)
(setq org-fontify-todo-headline nil)
(setq org-fontify-whole-heading-line nil)
(setq org-hide-drawer-startup nil)
(setq org-hide-emphasis-markers t)
(setq org-hide-leading-stars nil)
(setq org-indirect-buffer-display 'current-window)
(setq org-list-allow-alphabetical t)
(setq org-list-demote-modify-bullet (alistq "+" "-"))
(setq org-log-into-drawer "LOG")
(setq org-outline-path-complete-in-steps nil)
(setq org-priority-default 64) ;; uncategorized goes first, so it gets categorized
(setq org-priority-lowest ?E)
(setq org-refile-allow-creating-parent-nodes t)
(setq org-refile-targets (list (cons 'org-agenda-files nil)))
(setq org-refile-use-outline-path 'full-file-path)
(setq org-return-follows-link t)
(setq org-special-ctrl-a t)
(setq org-src-window-setup 'plain)
(setq org-startup-folded t)
(setq org-tags-column 0)
(setq org-todo-keywords '((sequence "HACER" "PAUSA" "|" "HECHO" "YA_NO")))
(setq org-use-speed-commands t)

(setq org-agenda-prefix-format
      (alistq agenda " %i %?-12t% s"
              todo " %i "
              tags " %i "
              search " %i "))
(setq org-agenda-time-grid
      '((daily today)
        (800 1000 1200 1400 1600 1800 2000)
        " ┄┄┄┄┄ " "┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄"))
(setq org-todo-keyword-faces
      (alistq "PAUSA" my-org-wait-face
              "CONFIRMAR" my-org-confirm-face
              "YA NO" my-org-cancel-face
              "YA_NO" my-org-cancel-face))
(setq org-timer-format "⏰ %s ")

(with-eval-after-load 'org
  (setf (cdr (assoc 'state org-log-note-headings)) "LOG: %t  %s"))

(setq dired-side-window-display-buffer-base-action
      '((display-buffer-reuse-window
         display-buffer-in-previous-window
         display-buffer-same-window
         display-buffer-use-some-window
         display-buffer-pop-up-window)
        (reusable-frames . nil)))

(setq dired-side-window-mode-line-format
      '(""
        mode-line-front-space
        " "
        my-x-emacs-mode-line-modes))

(setq dired-dwim-target t)

;; Tab Bar

(setq tab-bar-format
      '(tab-bar-icons-format-tabs
        tab-bar-format-align-right
        tab-bar-format-global))


;; Mode Line

(setq-default
 mode-line-format
 '("%e"
   "  "
   (tab-line-mode
    nil
    (:eval (propertized-buffer-identification (truncate-string-to-width (buffer-name) 30 nil ?\s t))))
   " "
   my-x-emacs-mode-line-modes
   mode-line-format-right-align
   (:propertize
    " "
    display (min-width (6.0)))
   (project-mode-line project-mode-line-format)
   ;; (vc-mode vc-mode)
   "  "
   ;; (eglot--managed-mode (" [" eglot--mode-line-format "] "))
   (tab-bar-mode nil global-mode-string)
   " "
   (tab-bar-mode
    nil
    (""
     (:eval
      (let ((name (my-x-tab-bar-current-tab-name)))
        (format "%-3.2s%-10.10s"
                (if (display-graphic-p)
                    (alist-get name tab-bar-icons-alist
                               tab-bar-icons-default
                               nil
                               #'string-match-p)
                  "/")
                name)))))
   "%5l:"     ; up to 99 999 lines
   (3 "%c")   ; up to 999 columns
   " "
   (-3 "%p")  ; Truncate "Bottom" to "Bot"
   " "
   my-x-emacs-mode-line-mule-info
   mode-line-client
   mode-line-modified
   mode-line-remote
   mode-line-window-dedicated
   "  "
   mode-line-end-spaces))

;; Dired

(setq dired-listing-switches "-alF --group-directories-first"
      dired-omit-files (rx (or (seq bos "." (zero-or-more any))  ; dotfiles
                               (seq bos "#" (zero-or-more any) eos) ; autosave
                               "\\.elc$"
                               "__pycache__"))
      dired-subtree-use-backgrounds nil
      dired-subtree-line-prefix (format
                                 "  %s"
                                 (propertize " " 'face 'my-x-dired-subtree-line-prefix-face)))

;; Window

(setq
 display-buffer-base-action
 '((display-buffer-reuse-window
    display-buffer-in-previous-window
    display-buffer-same-window
    display-buffer-use-some-window
    display-buffer-pop-up-window)
   (reusable-frames . nil))
 display-buffer-fallback-action
 '((display-buffer--maybe-same-window
    display-buffer-reuse-window
    display-buffer-same-window
    display-buffer-use-some-window
    display-buffer--maybe-pop-up-frame-or-window
    display-buffer-in-previous-window
    display-buffer-in-tab
    display-buffer-pop-up-frame)
   (reusable-frames . nil))
 display-buffer-alist
 `(("Rec Edit\\| ?\\*Capture\\|\\*agent-shell-diff\\*\\|*image-dired-display-image\\*\\'"
    display-buffer-same-window)
   ("\\*\\(:?git-grep-transient-.*\\|grep\\|Occur\\|xref\\|Outline .*\\.pdf\\|image-dired\\)\\*"
    display-buffer-in-side-window (side . left) (dedicated . t) (slot . -1))
   ("\\*\\(:?Agenda Commands\\|appt-buf\\)\\*"
    display-buffer-in-side-window (side . top))
   ("\\*\\(:?Server\\|Help\\|Messages\\|Telegram Animations\\| ?docker[- ]containers?.*\\|Password-Store\\|info.*\\|Man .*\\)\\*"
    display-buffer-same-window)
   ("magit-diff\\|\\*\\(:?Org Src.*\\|Typescript\\|PLANTUML Preview\\|eldoc.*\\|Python\\|SQL:.*\\|nodejs\\|git-gutter:diff\\)\\*\\|bash-fc.*"
    (display-buffer-in-direction)
    (inhibit-switch-frame . t)
    (inhibit-same-window . t)
    (direction . rightmost)
    (window-min-height . full-height)
    (reusable-frames . nil)
    (window-width . 0.5)
    (side . right))
   ("\\*\\(:?compilation.*\\|ejc-sql-output\\)\\*"
    display-buffer-in-side-window (side . bottom) (window-height . 0.5))
   ("\\*Calendar\\*"
    display-buffer-in-side-window (side . top) (window-height . 0.3))
   ("\\*\\(:?Completions\\|Backtrace\\)\\*"
    display-buffer-in-side-window (side . bottom) (window-height . 0.25))
   ("\\*\\(:?Warnings\\|Async Shell Command\\|sly-mrepl.*\\|Quail Completions\\|compile-git-hunks\\)\\*"
    display-buffer-no-window)
   ("\\*\\(:?shell\\|Org Select\\|Occur\\|xref\\|undo-tree\\|plz-see-.*\\|ednc-log\\)\\*"
    display-buffer-in-side-window (side . right))))

;; Vertico

(setq
 vertico-flat-annotate nil ;; dont annotate by default
 vertico-resize t
 vertico-cycle t
 vertico-multiform-categories
 '((file (vertico-flat-annotate . t))
   (buffer (vertico-flat-annotate . t)))
 vertico-flat-format
 '( :multiple   ": %s"
    :single     #(": %s" 2 3 (face success))
    :prompt     ": %s"
    :separator  #(", " 0 1 (face minibuffer-prompt))
    :ellipsis   #("..." 0 3 (face minibuffer-prompt))
    :no-match   " [No match]")
 vertico-multiform-commands
 '(("consult-\\(completion-in-region\\|vterm\\|tab-line\\)" (vertico-flat-annotate . nil))
   ("consult-buffer")
   ("consult-\\(project-buffer\\|line\\|outline\\|imenu\\|org-heading\\)"
    buffer
    (:not flat)
    (vertico-buffer-display-action
     (display-buffer-in-side-window)
     (side . left)))
   ("consult.*\\|my-x-vterm-dwim" (:not flat)))
 vertico-sort-function #'vertico-sort-history-length-alpha)

;;;; Keymaps

(with-eval-after-load 'agent-shell
  (define-keymap :keymap agent-shell-mode-map
    "RET" nil
    "M-." #'find-file-at-point
    "M-RET" #'agent-shell-submit
    "M-SPC" #'markdown-insert-gfm-code-block
    "<remap> <backward-paragraph>" #'agent-shell-previous-item
    "<remap> <forward-paragraph>" #'agent-shell-next-item))

(define-keys-after-load corfu corfu-map
  "M-RET"#'corfu-quick-insert)

(define-keys-after-load corfu corfu-mode-map
  "M-/"#'cape-dabbrev)

(define-keymap :keymap ctl-x-4-map
  "s" #'my-x-window-side-window-prefix
  "0" #'ace-delete-window
  "=" #'balance-windows
  "-" #'my-x-ace-window-fit-to-buffer
  "\\" #'my-x-ace-window-fit-to-fill-column
  "d" #'my-x-ace-window-set-dedicated)

(define-keymap :keymap ctl-x-5-map
  "-" #'global-text-scale-adjust
  "=" #'global-text-scale-adjust)

(define-keys-after-load dictionary dictionary-mode-map
  "q" #'my-x-window-quit-dwim)

(define-keys-after-load dired dired-mode-map
  "/" my-x-dired-filter-map
  "M-SPC" #'wdired-change-to-wdired-mode
  "RET" #'my-x-dired-open-dwim
  "SPC"#'dired-subtree-toggle
  ","#'dired-omit-mode
  "<remap> <find-file>"#'my-x-dired-find-file
  "s"#'isearch-forward
  "M-n"#'dired-subtree-next-sibling
  "M-p"#'dired-subtree-previous-sibling
  "M-u"#'dired-subtree-up)

(define-keys-after-load dired-x dired-mode-map
  "F" #'my-x-dired-do-find-all-files)

(define-keys-after-load elfeed-show elfeed-show-mode-map
  "j" #'link-hint-open-link)

(define-keys-after-load eww eww-mode-map
  "i" #'recenter-top-bottom
  "j" #'link-hint-open-link
  "-" #'text-scale-adjust
  "=" #'text-scale-adjust)

(define-keymap :keymap global-map
  "<f8>" #'modal-mode
  "M-i" #'cape-file
  "<f1>" #'keyboard-quit
  "M-`" #'other-window
  "M-1" #'tab-bar-switch-to-recent-tab
  "<f12>" #'mc/mark-next-like-this
  "<f11>" #'mc/mark-next-lines)

(define-keymap :keymap help-map
  "j" #'describe-face
  "z" #'describe-keymap)

(define-keys-after-load help-mode help-mode-map
  "j" #'link-hint-open-link)

(define-keys-after-load info Info-mode-map
  ")" #'Info-forward-node
  "(" #'Info-backward-node)

(define-keys-after-load isearch isearch-mode-map
  "TAB" #'my-x-isearch-repeat-direction
  "<f8>" #'my-x-isearch-change-direction
  "M-SPC" #'avy-isearch)

(define-keys-after-load magit magit-mode-map
  "M-1" nil
  "M-u" #'magit-section-up
  "M-SPC" #'magit-diff-visit-worktree-file)

(define-keys-after-load markdown-mode markdown-mode-map
  "<remap> <beginning-of-defun>" #'my-x-markdown-outline-previous
  "<remap> <end-of-defun>" #'my-x-markdown-outline-next)

(keymap-set minibuffer-local-map "<remap> <keyboard-quit>" #'abort-minibuffers)

(define-keymap :keymap modal-org-mode-map
  "c" #'org-ctrl-c-ctrl-c)

(define-keymap :keymap modal-mode-map
  "!" #'shell-command
  "'" #'pop-to-mark-command
  "(" #'backward-paragraph
  ")" #'forward-paragraph
  "{" #'beginning-of-defun
  "}" #'end-of-defun
  "," #'duplicate-dwim
  "." #'set-mark-command
  "/" #'undo
  ":" #'comment-dwim
  "<" #'beginning-of-buffer
  "<f8>" #'modal-mode
  "<" (command (my-x-isearch-with-active-mark t))
  ">" #'my-x-isearch-with-active-mark
  "?" #'vundo
  "M-SPC" #'my-x-rect-string-rectangle
  "DEL" #'modal-global-mode
  "<backspace>" #'modal-global-mode
  "RET" #'modal-mode
  "SPC" #'execute-extended-command
  "T" #'my-x-isearch-transpose-regions
  "V" #'scroll-down-command
  "\"" #'my-x-simple-unpop-to-mark-command
  "\\" #'cycle-spacing
  "a" #'beginning-of-line
  "b" #'backward-char
  "c" #'keyboard-quit
  "d" #'delete-char
  "e" #'end-of-line
  "f" #'forward-char
  "F" #'my-x-emacs-copy-current-file-name
  "g" goto-map
  "G" #'my-x-project-git-browse-remote-url
  "h" help-map
  "i" #'recenter-top-bottom
  "j" #'my-x-simple-forward-delete-indentation
  "k" #'kill-sexp
  "l" #'kill-line
  "L" #'goto-line
  "m" #'embark-act
  "n" #'next-line
  "o" #'newline
  "p" #'previous-line
  "q" search-map
  "r" #'isearch-backward
  "s" #'isearch-forward
  "t" #'transpose-sexps
  "u" #'universal-argument
  "v" #'scroll-up-command
  "w" #'my-x-simple-kill-dwim
  "x" #'exchange-point-and-mark
  "y" #'my-x-simple-yank-dwim
  "z" #'repeat
  "|" #'shell-command-on-region)

(define-keymap :keymap modal-global-mode-map
  "1" window-prefix-map
  "2" #'my-x-window-move-buffer-below
  "3" #'my-x-window-move-buffer-right
  "4" ctl-x-4-map
  "5" ctl-x-5-map
  "0" #'delete-window
  "?" #'dictionary-search
  "DEL" #'modal-global-mode
  "<backspace>" #'modal-global-mode
  "RET" (command (modal-global-mode -1) (modal-mode -1))
  "<f8>" (command (modal-global-mode -1) (modal-mode -1))
  "," #'tab-bar-history-back
  "-" #'text-scale-adjust
  "." #'tab-bar-history-forward
  "=" #'text-scale-adjust
  "(" #'shrink-window-horizontally
  ")" #'enlarge-window-horizontally
  "a" #'tab-bar-switch-to-prev-tab
  "A" #'my-x-org-agenda-in-tab
  "b" #'teleport-switch-to-window-buffer
  "B" #'switch-to-buffer
  "c" #'keyboard-quit
  "d" #'dired-side-window-dwim
  "e" #'tab-bar-switch-to-next-tab
  "f" #'find-file
  "F" #'my-x-project-workspace-find-file
  "g" #'keyboard-quit
  "h" help-map
  "i" #'my-x-window-other-backward-window
  "j" #'link-hint-open-link
  "J" #'bookmark-jump
  "k" #'my-x-simple-kill-current-buffer-dwim
  "K" #'my-x-project-workspace-execute-command-by-keyseq
  "l" #'my-x-tab-line-switch-to-buffer-tab
  "L" #'my-x-bookmark-url
  "m" (command (modal-global-mode-disable) (magit))
  "n" #'my-x-tab-line-switch-to-next-tab
  "o" #'other-window
  "p" #'my-x-tab-line-switch-to-prev-tab
  "q" #'my-x-window-quit-dwim
  "r" #'revert-buffer-quick
  "R" #'my-x-project-workspace-find-regexp
  "s" #'save-buffer
  "SPC" #'execute-extended-command
  "M-SPC" #'my-x-tab-bar-mode
  "t" tab-prefix-map
  "u" #'universal-argument
  "v" #'scroll-other-window
  "V" #'my-x-project-workspace-vterm
  "w" #'my-x-agent-shell-dwim
  "W" #'my-x-emacs-copy-current-file-name
  "x" (command (modal-global-mode-disable) (my-x-vterm-dwim current-prefix-arg))
  "X" #'my-x-project-workspace-execute-command
  "z" #'repeat
  "TAB" #'tab-bar-switch-to-recent-tab
  "<tab>" #'tab-bar-switch-to-recent-tab)

(define-keys-after-load multiple-cursors-core mc/keymap
  "<return>" nil
  "RET" nil
  "<remap> <keyboard-quit>" #'mc/keyboard-quit)

(define-keymap :keymap my-9th-map
  "s" #'my-x-isearch-with-active-mark)

(define-keymap :keymap my-11th-map
  "b" #'bookmark-set
  "2" #'my-x-window-move-buffer-below
  "3" #'my-x-window-move-buffer-right
  "1" #'delete-other-windows
  "=" #'balance-windows
  "-" #'fit-window-to-buffer)

(define-keys-after-load nov nov-mode-map
  "j" #'link-hint-open-link
  "-" #'text-scale-adjust
  "=" #'text-scale-adjust
  ")" #'nov-next-document
  "(" #'nov-previous-document)

(define-keys-after-load org org-mode-map
  "M-n" #'org-move-subtree-down
  "M-p" #'org-move-subtree-up)

(define-keys-after-load org-agenda org-agenda-mode-map
  "C" (command
       (org-agenda-with-point-at-orig-entry nil
         (org-set-property "CATEGORY" nil)))
  "RET" #'my-x-org-agenda-switch-to
  "TAB" nil
  "<tab>" nil
  "." #'my-x-org-agenda-goto-today-now
  "D" #'org-agenda-deadline
  "S" #'org-agenda-schedule)

(with-eval-after-load 'prog-mode
  (define-keymap :keymap prog-mode-map
    "<remap> <end-of-line>" #'mwim-end
    "<remap> <beginning-of-line>" #'mwim-beginning))

(define-keys-after-load replace read-regexp-map
  "<f2>" (command (insert "\\(\\)") (backward-char 2))
  "<f3>" (command (insert "\\(.*\\)"))
  "<f4>" (command (insert ".*")))

(define-keymap :keymap search-map
  "SPC" #'replace-regexp
  "RET" #'query-replace-regexp)

(define-keys-after-load sh-script sh-mode-map
  "M-SPC" #'my-x-sh-send-line-or-region
  "M-RET" #'my-x-sh-send-paragraph)

(define-keys-after-load sql sql-mode-map
  "M-RET" (command
           (save-mark-and-excursion
             (mark-paragraph)
             (sql-send-region (region-beginning) (region-end)))))

(define-keys-after-load tab-bar tab-prefix-map
  "k" #'my-x-tab-bar-kill-buffer-and-tab
  "SPC" #'my-x-tab-bar-mode)

(define-keys-after-load tab-bar tab-bar-mode-map
  "C-TAB" nil
  "C-<tab>" nil
  "C-S-<iso-lefttab>" nil)

(define-keys-after-load telega-chat telega-chat-mode-map
  "<remap> <isearch-backward>" #'my-x-telega-isearch-backward-dwim)

(define-keys-after-load text-mode text-mode-map
  "<remap> <end-of-line>" #'mwim-end
  "<remap> <beginning-of-line>" #'mwim-beginning)

(define-keys-after-load vertico vertico-map
  "M-SPC" #'vertico-quick-insert)

(define-keys-after-load vterm vterm-mode-map
  "<return>" nil
  "M-1" nil
  "M-`" nil
  "M-SPC" #'vterm-copy-mode
  "<f3>" nil ;; allow macro defining and playup
  "<f4>" nil
  "<f8>" nil
  "C-q" #'vterm-send-next-key
  "<remap> <my-x-simple-yank-dwim>" #'vterm-yank
  "<remap> <my-x-rect-string-rectangle>" #'vterm-copy-mode
  "<remap> <kill-line>" (command (vterm-send "C-k"))
  "<remap> <kill-visual-line>" (command (vterm-send "C-k"))
  "<remap> <kill-sexp>" (command (vterm-send "M-d"))
  "<remap> <previous-line>" (command (vterm-send "C-p"))
  "<remap> <next-line>" (command (vterm-send "C-n"))
  "<remap> <end-of-line>" (command (vterm-send "C-e"))
  "<remap> <beginning-of-line>" (command (vterm-send "C-a"))
  "<remap> <forward-char>" (command (vterm-send "C-f"))
  "<remap> <backward-char>" (command (vterm-send "C-b"))
  "<remap> <delete-char>" (command (vterm-send "C-d"))
  "<remap> <isearch-backward>" (command (vterm-send "C-r"))
  "<remap> <keyboard-quit>" (command (vterm-send "C-c"))
  "<remap> <recenter-top-bottom>" (command (vterm-send "C-l"))
  "M-:" nil)

(define-keys-after-load vterm vterm-copy-mode-map
  "<remap> <backward-paragraph>" #'vterm-previous-prompt
  "<remap> <forward-paragraph>" #'vterm-next-prompt)

(define-keys-after-load wdired wdired-mode-map
  "<remap> <save-buffer>" #'wdired-finish-edit
  "M-SPC" #'wdired-finish-edit)

(define-keymap :keymap window-prefix-map
  "k" #'my-x-window-unset-sibling-buffers
  "1" #'delete-other-windows
  "\\" #'my-x-window-fit-to-fill-column)

;;;; Hooks

(add-hook 'agent-shell-mode-hook #'agent-recall-track-sessions)
(add-hook 'agent-shell-mode-hook #'corfu-mode)

(add-hook 'before-save-hook #'whitespace-cleanup)

(add-hook 'dired-mode-hook #'buffer-wrap-mode)
(add-hook 'dired-mode-hook #'my-x-nerd-icons-dired-maybe-enable)
(add-hook 'dired-side-window-pop-up-hook #'modal-global-mode-disable)
(add-hook 'dired-side-window-setup-hook #'dired-hide-details-mode)
(add-hook 'dired-side-window-setup-hook #'my-x-emacs-truncate-lines)

(add-hook 'echo-bar-mode-hook #'my-x-echo-bar-fill-minibuf-0)

(add-hook 'ediff-before-setup-hook #'my-x-ediff-setup)
(add-hook 'ediff-prepare-buffer-hook #'my-x-ediff-prepare-buffer)
(add-hook 'ediff-quit-hook #'my-x-ediff-restore)
(add-hook 'ediff-startup-hook #'my-x-ediff-prepare-buffer)

(add-hook 'emacs-lisp-mode-hook #'aggressive-indent-mode)

(add-hook 'ibuffer-mode-hook #'nerd-icons-ibuffer-mode)

(add-hook 'marginalia-mode-hook #'my-x-nerd-icons-completion-reactivate)

(add-hook 'magit-ediff-quit-hook #'my-x-ediff-restore)
(add-hook 'magit-mode-hook #'magit-delta-mode)

(add-hook 'occur-hook #'buffer-wrap-mode)
(add-hook 'occur-hook #'my-x-emacs-truncate-lines)

(add-hook 'org-agenda-mode-hook #'hl-line-mode)
(add-hook 'org-insert-heading-hook #'my-x-org-ensure-two-lines-before-heading)
(add-hook 'org-mode-hook #'corfu-mode)
(add-hook 'org-mode-hook #'abbrev-mode)
(add-hook 'org-mode-hook #'auto-fill-mode)

(add-hook 'prog-mode-hook #'breadcrumb-local-mode)
(add-hook 'prog-mode-hook #'corfu-mode)
(add-hook 'prog-mode-hook #'display-fill-column-indicator-mode)
(add-hook 'prog-mode-hook #'display-line-numbers-mode)
(add-hook 'prog-mode-hook #'rainbow-delimiters-mode)

(add-hook 'pdf-view-mode-hook #'pdf-view-restore-mode)
(add-hook 'pdf-view-mode-hook #'pdf-view-auto-slice-minor-mode)
(add-hook 'pdf-view-mode-hook #'pdf-view-themed-minor-mode)

(add-hook 'python-ts-mode-hook #'eglot-ensure)
(add-hook 'python-ts-mode-hook #'highlight-indent-guides-mode)

(add-hook 'shell-mode-hook #'corfu-mode)

(add-hook 'sh-mode-hook #'flymake-mode)

(add-hook 'tabulated-list-mode-hook #'hl-line-mode)

(add-hook 'telega-chat-mode-hook #'abbrev-mode)
(add-hook 'telega-chat-mode-hook #'my-x-input-methods-set-spanish-prefix)
(add-hook 'telega-root-mode-hook #'telega-mode-line-mode)
(add-hook 'telega-root-mode-hook #'telega-notifications-mode)

(add-hook 'vertico-flat-mode-hook #'my-x-vertico-flat-setup)
(add-hook 'vertico-mode-hook #'my-x-vertico-flat-setup)
(add-hook 'vertico-multiform-mode-hook #'my-x-vertico-flat-setup)

(add-hook 'vterm-mode-hook #'my-x-emacs-set-header-line-as-buffer-name)

(add-hook 'web-mode-hook #'highlight-indent-guides-mode)

(add-hook 'xref--xref-buffer-mode-hook #'buffer-wrap-mode)
(add-hook 'xref--xref-buffer-mode-hook #'outline-minor-mode)

(hook-defun dired-mode-hook set-variables
  (setq-local truncate-lines t))

(hook-defun dired-mode-hook setup-omit-mode
  (unless (file-remote-p default-directory)
    (dired-omit-mode)))

(hook-defun dired-side-window-setup-hook set-display-buffer-action
  (setq-local
   display-buffer-overriding-action
   '((display-buffer-in-direction)
     (direction . right))))

(hook-defun ediff-keymap-setup-hook setup-ediff-map
  (define-keymap :keymap ediff-mode-map
    "DEL" (command (my-x-ediff-scroll-up nil))
    "<backspace>" (command (my-x-ediff-scroll-up nil))
    "SPC" (command (my-x-ediff-scroll-down nil))
    "d" #'my-x-ediff-scroll-down
    "u" #'my-x-ediff-scroll-up
    "," #'my-x-ediff-scroll-left
    "." #'my-x-ediff-scroll-right))

(hook-defun eglot-managed-mode-hook disable-inlay-hints
  (eglot-inlay-hints-mode -1))

(hook-defun magit-post-refresh-hook setup
  (my-x-hi-lock-highlight-regexps
   (alistq
    "^unmerged" warning
    "^\\(:?modified\\|merged\\)" success
    "^\\(:?deleted\\|removed\\)" error
    "^changed" link-visited
    "^new file" success
    "^renamed" link))
  (setq truncate-lines t))

(hook-defun modal-mode-hook set-state
  (when cursor-type
    (setq cursor-type (if modal-mode 'box 'bar))))

(hook-defun org-agenda-finalize-hook setup
  (cond
   ((eq org-agenda-type 'agenda)
    (visual-wrap-prefix-mode -1)
    (setq wrap-prefix (make-string 16 ?\s)))
   ((or (eq org-agenda-type 'tags)
        (eq org-agenda-type 'todo))
    (visual-line-mode -1)
    (setq truncate-lines t))))

(hook-defun nov-mode-hook set-vars
  (setq-local
   line-spacing 8
   nov-variable-pitch nil
   nov-text-width 75))

(hook-defun python-mode-hook setup
  (setq truncate-lines t))

(hook-defun sql-mode-hook set-vars
  (setq-local
   cape-dabbrev-buffer-function
   (lambda ()
     (seq-filter (lambda (buf)
                   (with-current-buffer buf
                     (or (eq major-mode #'sql-mode)
                         (eq major-mode #'sql-interactive-mode))))
                 (buffer-list)))))

(hook-defun vterm-mode-hook setup
  (visual-line-mode -1))

(hook-defun vterm-copy-mode-hook truncate-lines
  (setq truncate-lines vterm-copy-mode))

(hook-defun vterm-copy-mode-hook setup-modal-mode
  (modal-mode (if vterm-copy-mode 1 -1)))

(with-eval-after-load 'magit
  (require 'forge))

;;;; Lists

(add-to-list 'initial-frame-alist '(undecorated . t))

(add-to-list 'global-mode-string
             '(telega-mode-line-mode telega-mode-line-format))

(add-to-list 'auto-mode-alist '("/bash-fc.[[:alnum:]]+\\'" . sh-mode))

(with-eval-after-load 'elec-pair
  (add-to-list 'electric-pair-pairs (cons ?¿ ??))
  (add-to-list 'electric-pair-pairs (cons ?¡ ?!)))

(with-eval-after-load 'files
  (add-to-list 'safe-local-eval-forms
               '(set-input-method "spanish-prefix")))

(with-eval-after-load 'corfu
  (when (display-graphic-p)
    (add-to-list 'corfu-margin-formatters #'nerd-icons-corfu-formatter)))

(with-eval-after-load 'org-agenda
  ;; Make priority sorting work on tags views that include categories.
  (setf (alist-get 'tags org-agenda-sorting-strategy) '(priority-down)))

(with-eval-after-load 'org-keys
  (add-to-list 'org-speed-commands (list "S" (command (call-interactively #'org-schedule))))
  (add-to-list 'org-speed-commands (list "C" (command (org-set-property "CATEGORY" nil))))
  (add-to-list 'org-speed-commands (list "d" (command (call-interactively #'org-deadline)))))

(with-eval-after-load 'vterm
  (add-to-list 'vterm-eval-cmds (list "my-x-vterm-rename" #'my-x-vterm-rename))
  (add-to-list 'vterm-eval-cmds (list "execute-extended-command" (command (execute-extended-command nil))))
  (add-to-list 'vterm-eval-cmds (list "magit" #'magit)))

(with-eval-after-load 'eglot
  (add-to-list
   'eglot-server-programs
   `((python-mode python-ts-mode)
     . ,(eglot-alternatives
         '(("basedpyright-langserver" "--stdio"))))))

;;;; Advices

(advice-add #'dired-revert :after #'my-x-nerd-icons-dired--resfresh-advice)
(advice-add #'dired-subtree-toggle :after #'my-x-nerd-icons-dired--resfresh-advice)
(advice-add #'dired-subtree-toggle :after #'my-x-dired-x-omit-mode-refresh)
(advice-add 'magit-delta--make-delta-args :filter-return #'my-x-magit-delta-add-features)


;;;; Mode Lighters

(delete-lighters-after-load-multi
 autorevert auto-revert-mode
 auto-dark auto-dark-mode
 eldoc eldoc-mode
 highlight-indent-guides highlight-indent-guides-mode
 nerd-icons-dired
 nerd-icons-dired-mode
 dired-x dired-omit-mode
 simple visual-line-mode)


;;;; Faces

(custom-theme-set-faces
 'user

 '(default ((t :family "Iosevka Fixed" :width expanded)))

 '(bold ((t :weight medium)))
 '(mode-line ((((type tty)) :background reset)))

 `(hl-line
   ((((type tty)) :background "blue")
    (((background light)) :background "gray97")
    (((background dark)) :background ,ui-simple-dark-border-bg)))

 ;; Avy prompt
 ;;
 '(avy-lead-face-0
   ((t :inherit avy-lead-face
       :background nil)))
 '(avy-lead-face-1
   ((((min-colors 256))
     :inherit avy-lead-face-0
     :weight light
     :foreground "gray")
    (t :inherit avy-lead-face-0)))
 '(avy-lead-face-2
   ((t :inherit avy-lead-face-0
       :background nil)))
 '(avy-lead-face
   ((default
     :slant normal
     :weight bold
     :underline nil
     :width expanded
     :inverse-video nil
     :box ( :line-width (4 . -1)
            :color "royal blue")
     :background "royal blue"
     :foreground "white")
    (((background light) (min-colors 256))
     :underline ( :color "white" :position 0))
    (((background dark) (min-colors 256))
     :underline ( :color "black" :position 0))
    (((min-colors 8))
     :background "blue" :foreground "white" )))
 '(avy-background-face ((t :foreground "gray40")))
 '(aw-leading-char-face
   ((default
     :inverse-video nil
     :box (:line-width (20 . 10) :color "royal blue")
     :inherit avy-lead-face
     :height 4.0)
    (((background dark))
     :foreground "gray10")))

 ;; Display Line Numbers
 ;;
 '(line-number-current-line ((t :background reset)))

 ;; Ediff
 ;;
 '(ediff-current-diff-A ((t :foreground unspecified)))
 '(ediff-current-diff-B ((t :foreground unspecified)))
 '(ediff-current-fine-diff-A ((t :foreground unspecified :weight bold)))
 '(ediff-current-fine-diff-B ((t :foreground unspecified :weight bold)))
 '(ediff-fine-diff-A ((t :foreground unspecified :weight normal)))
 '(ediff-fine-diff-B ((t :foreground unspecified :weight normal)))'(smerge-lower ((t :foreground unspecified)))

 ;; Dired
 ;;
 '(dired-symlink ((t :underline reset)))

 ;; Faces (`faces' package)
 ;;
 '(variable-pitch ((t :family reset)))
 '(variable-pitch-text ((t :height unspecified)))

 ;; Flymake
 ;;
 '(flymake-warning ((t :underline (:style wave :color "#f2f2b2"))))
 '(flymake-error ((t :underline (:style wave :color "#ff8888"))))

 ;; Forge
 ;;
 '(forge-pullreq-open ((t :inherit success )))

 ;; Git Gutter
 ;;
 '(git-gutter:added ((t :foreground "medium aquamarine" :background reset)))
 '(git-gutter:deleted ((t :foreground "orange red" :background reset)))
 '(git-gutter:modified ((t :foreground "gold2" :background reset)))
 '(git-gutter:separator ((t :inherit font-lock-comment-face)))

 ;; Highlight Indent Guides
 ;;
 `(highlight-indent-guides-character-face
   ((((background dark)) :foreground ,ui-simple-dark-border-fg)
    (((background light)) :foreground "gray95")))
 `(highlight-indent-guides-top-character-face
   ((((background dark)) :foreground ,ui-simple-dark-border-fg)
    (((background light)) :foreground "gray95")))

 ;; Info
 ;;
 '(info-title-1 ((t :height 1.2 :underline (:position 0))))
 '(info-title-2 ((t :height 1.1 :underline (:position 0))))
 '(info-title-3 ((t :height 1.1 :underline (:position 0))))
 '(info-title-4 ((t :height 1.1 :underline (:position 0))))

 ;; Magit
 ;;
 '(magit-section-highlight ((((type graphic) (min-colors 256) (background light)) :background "gray98")))
 '(magit-diff-added ((((type tty)) :background reset :foreground "green")))
 '(magit-diff-added-highlight ((((type tty)) :background reset :foreground "green" :weight bold)))
 '(magit-diff-context ((((type tty)) :background reset :foreground "black" :weight bold)))
 '(magit-diff-context-highlight ((((type tty)) :background reset :foreground reset)))
 '(magit-diff-hunk-heading ((((type tty)) :background "blue" :foreground "white")))
 '(magit-diff-hunk-heading-highlight ((((type tty)) :background "blue" :foreground "green")))
 '(magit-diff-hunk-region ((((type tty)) :weight bold)))
 '(magit-diff-removed ((((type tty)) :background reset :foreground "red")))
 '(magit-diff-removed-highlight ((((type tty)) :background reset :foreground "red" :weight bold)))

 ;; Modus Themes
 ;;
 '(modus-themes-completion-selected ((t :weight reset)))

 ;; Num3
 ;;
 `(num3-face-even
   ((t :underline nil
       :weight reset
       :background reset
       :box ( :color ,(face-attribute 'default :background)
              :line-width (4 . 1)))))

 ;; Org
 ;;
 '(org-agenda-done ((t :inherit org-headline-done :extend t :strike-through reset)))
 '(org-headline-todo ((t :foreground unspecified :weight medium)))
 '(org-headline-done ((t :foreground "gray" :strike-through t)))
 '(org-mode-line-clock ((t :inherit reset :weight reset :height 0.9)))
 '(org-level-1 ((t :foreground reset)))
 '(org-level-2 ((t :foreground reset)))
 '(org-level-3 ((t :foreground reset)))
 '(org-level-4 ((t :foreground reset)))
 '(org-level-5 ((t :foreground reset)))
 '(org-level-6 ((t :foreground reset)))
 '(org-level-7 ((t :foreground reset)))
 '(org-level-8 ((t :foreground reset)))

 ;; Rainbow delimiters
 ;;
 '(rainbow-delimiters-base-error-face
   ((default
     :inherit rainbow-delimiters-base-face)
    (((min-colors 8))
     :inherit show-paren-mismatch)))
 '(rainbow-delimiters-base-face ((t)))
 '(rainbow-delimiters-depth-1-face
   ((default
     :inherit rainbow-delimiters-base-face)
    (((min-colors 256) (background dark))
     :foreground "deep sky blue")
    (((min-colors 256) (background light))
     :foreground "#0077c4")
    (((min-colors   8))
     :foreground "blue" :weight bold)))
 '(rainbow-delimiters-depth-2-face
   ((default
     :inherit rainbow-delimiters-base-face)
    (((min-colors 256) (background dark))
     :foreground "turquoise")
    (((min-colors 256) (background light))
     :foreground "medium turquoise")
    (((min-colors   8))
     :foreground "cyan")))
 '(rainbow-delimiters-depth-3-face
   ((default
     :inherit rainbow-delimiters-base-face)
    (((min-colors 256) (background dark))
     :foreground "lime green")
    (((min-colors 256) (background light))
     :foreground "#19b87a")
    (((min-colors   8))
     :foreground "green")))
 '(rainbow-delimiters-depth-4-face
   ((default
     :inherit rainbow-delimiters-base-face)
    (((min-colors 256) (background dark))
     :foreground "OliveDrab1")
    (((min-colors 256) (background light))
     :foreground "#64e72f")
    (((min-colors   8))
     :foreground "green" :weight bold)))
 '(rainbow-delimiters-depth-5-face
   ((default
     :inherit rainbow-delimiters-base-face)
    (((min-colors 256) (background dark))
     :foreground "tan1")
    (((min-colors 256) (background light))
     :foreground "gold3" :weight bold)
    (((min-colors   8))
     :foreground "yellow" :weight bold)))
 '(rainbow-delimiters-depth-6-face
   ((default
     :inherit rainbow-delimiters-base-face)
    (((min-colors 256) (background dark))
     :foreground "tomato1")
    (((min-colors 256) (background light))
     :foreground "coral")
    (((min-colors   8))
     :foreground "red" :weight bold)))
 '(rainbow-delimiters-depth-7-face
   ((default
     :inherit rainbow-delimiters-base-face)
    (((min-colors 256) (background dark))
     :foreground "brown1")
    (((min-colors 256) (background light))
     :foreground "firebrick1")
    (((min-colors 8))
     :foreground "magenta")))
 '(rainbow-delimiters-depth-8-face
   ((default
     :inherit rainbow-delimiters-base-face)
    (((min-colors 256) (background dark))
     :foreground "#f36f8e")
    (((min-colors 256) (background light))
     :foreground "#f36f8e")
    (((min-colors   8))
     :foreground "magenta" :weight bold)))
 '(rainbow-delimiters-depth-9-face
   ((default
     :inherit rainbow-delimiters-base-face)
    (((min-colors 256) (background dark))
     :foreground "#d249cc")
    (((min-colors 256) (background light))
     :foreground "#d249cc")
    (((min-colors   8))
     :foreground "blue")))

 ;; Smerge
 ;;
 '(smerge-refined-changed ((t :foreground unspecified)))
 '(smerge-upper ((t :foreground unspecified)))

 ;; Tab Bar
 ;;
 ;; '(tab-bar ((t :height 1.0)))

 ;; Tab Line
 ;;
 '(tab-line-tab-current ((t :weight reset)))
 '(tab-line-tab-special ((t :family reset)))

 ;; Vertico
 ;;
 '(vertico-quick1 ((t :inherit my-select-char-face :background unspecified :foreground unspecified)))
 '(vertico-quick2 ((t :inherit my-select-char-face :background unspecified :foreground unspecified)))

 ;; Visible Mark
 ;;
 `(visible-mark-face1
   ((((background dark)) :background ,ui-simple-dark-border-bg)
    (((background light)) :background ,ui-simple-light-border-bg))))

(provide 'my-bindings)
;;; my-bindings.el ends here
