;;; draw.el --- Draw some lines and paste them in the current buffer.  -*- lexical-binding: t; -*-

;; Copyright (C) 2026  Nicolas Pablo Gonzalez Carrasco

;; Author: Nicolas Pablo Gonzalez Carrasco <nico@localhost.localdomain>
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

(defun draw ()
  (interactive)
  (call-process-shell-command  "magick -size 1200x800 xc:white png:- |
  flatpak run org.satty.Satty --filename - --output-filename - \
  --initial-tool pen --annotation-size-factor 0.5 \
  --actions-on-enter save-to-file --early-exit |
  magick png:- -fuzz 10% -transparent white -trim +repage PNG8:- |
  wl-copy --type image/png")
  (yank-media))



(provide 'draw)
;;; draw.el ends here
