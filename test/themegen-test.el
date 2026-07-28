;;; themegen-test.el --- ERT tests for themegen -*- lexical-binding: t; -*-
;;; Commentary:
;; Run with:  emacs --batch -L . -l test/themegen-test.el -f ert-run-tests-batch-and-exit
;;; Code:

(require 'ert)
(require 'themegen)
(require 'themegen-faces)

(ert-deftest themegen-merge-overrides ()
  "User overrides win; untouched keys keep their default."
  (let ((p (themegen--merge-palette '(bg "#000" fg "#fff")
                                    '(bg "#111"))))
    (should (equal (themegen--palette-get p 'bg) "#111"))
    (should (equal (themegen--palette-get p 'fg) "#fff"))))

(ert-deftest themegen-resolve-deep-colors ()
  "Palette symbols resolve; other atoms pass through untouched."
  (let ((palette '(accent "#00b4d8" red "#e76f51")))
    (should (equal (themegen--resolve-deep 'accent palette) "#00b4d8"))
    (should (eq    (themegen--resolve-deep 'bold palette) 'bold))
    (should (eq    (themegen--resolve-deep t palette) t))
    (should (equal (themegen--resolve-deep :foreground palette) :foreground))
    ;; nested list (a :box / wave underline spec)
    (should (equal (themegen--resolve-deep '(:style wave :color red) palette)
                   '(:style wave :color "#e76f51")))))

(ert-deftest themegen-define-defaults ()
  "A spec with no palette still fills in from the variant default."
  (let ((spec (themegen-define 'x :variant 'dark)))
    (should (eq (themegen-spec-variant spec) 'dark))
    (should (equal (themegen--palette-get (themegen-spec-palette spec) 'bg)
                   (themegen--palette-get themegen-default-dark-palette 'bg)))))

(ert-deftest themegen-generate-is-readable-elisp ()
  "Generated output parses and contains the expected top-level forms."
  (let* ((spec (themegen-define 'testtheme
                 :description "T."
                 :palette '(bg "#010203" accent "#0a0b0c")))
         (out  (themegen-generate spec)))
    ;; baked-in literal hex, not palette symbols
    (should (string-match-p "#010203" out))
    ;; a bare palette symbol as an attribute value would look like
    ;; ":foreground bg)" -- make sure none survived resolution.
    (should-not (string-match-p ":\\(fore\\|back\\)ground \\(bg\\|fg\\|accent\\)[ )]"
                                out))
    ;; every form reads back without error
    (with-temp-buffer
      (insert out)
      (goto-char (point-min))
      (let ((forms 0))
        (condition-case nil
            (while t (read (current-buffer)) (setq forms (1+ forms)))
          (end-of-file nil))
        (should (>= forms 4))))         ; deftheme + set-vars + set-faces + provide
    (should (string-match-p "(deftheme testtheme" out))
    (should (string-match-p "(provide-theme 'testtheme)" out))))

(ert-deftest themegen-write-roundtrip ()
  "Writing a theme produces a loadable file on disk."
  (let* ((dir  (make-temp-file "themegen-test" t))
         (spec (themegen-define 'tmptheme :palette '(bg "#111111")))
         (path (themegen-write spec dir)))
    (unwind-protect
        (progn
          (should (file-exists-p path))
          (should (string-suffix-p "tmptheme-theme.el" path)))
      (delete-directory dir t))))

;;; themegen-test.el ends here
