;;; my-x-olivetti.el --- My `olivetti' extensions.   -*- lexical-binding: t; -*-

;; Copyright (C) 2026  Nico

;; Author: Nico <nico@thinkpad-nico>
;; Keywords:

;; This program is free software; you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <https://www.gnu.org/licenses/>.

;;; Commentary:

;;

;;; Code:

(defun my-x-olivetti-expand-margin-width (n)
  (interactive "p")
  (setq-local olivetti-margin-width (+ (or olivetti-margin-width 0)
                                       n))
  (olivetti-reset-window (selected-window)))

(defun my-x-olivetti-shrink-margin-width (n)
  (interactive "p")
  (my-x-olivetti-expand-margin-width (- n)))

(provide 'my-x-olivetti)
;;; my-x-olivetti.el ends here
