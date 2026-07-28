;;; build.el --- Generate all example themes -*- lexical-binding: t; -*-
;;; Commentary:
;; Run with:  emacs --batch -L . -L palettes -l examples/build.el
;; Writes NAME-theme.el files into the ./themes/ directory.
;;; Code:

(let* ((root (or (and load-file-name
                      (file-name-directory
                       (directory-file-name
                        (file-name-directory load-file-name))))
                 default-directory))
       (out  (expand-file-name "themes/" root)))
  (add-to-list 'load-path root)
  (add-to-list 'load-path (expand-file-name "palettes" root))
  (require 'themegen)
  (require 'themegen-faces)
  (require 'ocean)
  (require 'parchment)
  (require 'hunterxhunter)
  (make-directory out t)
  (dolist (spec (list themegen-palette-ocean
                      themegen-palette-parchment
                      themegen-palette-hunterxhunter))
    (themegen-write spec out))
  (message "themegen: done -> %s" out))

;;; build.el ends here
