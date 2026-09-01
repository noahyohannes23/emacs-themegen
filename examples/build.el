;;; build.el --- Generate the themes -*- lexical-binding: t; -*-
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
  (require 'hunterxhunter)
  (require 'vscode2026)
  (require 'old-hope)
  (make-directory out t)
  (dolist (spec (list themegen-palette-hunterxhunter
                      themegen-palette-vscode2026
                      themegen-palette-old-hope))
    (themegen-write spec out))
  (message "themegen: done -> %s" out))

;;; build.el ends here
