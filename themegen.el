;;; themegen.el --- Generate Emacs deftheme files from a palette -*- lexical-binding: t; -*-

;; Author: noahy
;; Version: 0.1.0
;; Package-Requires: ((emacs "27.1"))
;; Keywords: faces, tools

;;; Commentary:

;; themegen turns a small semantic color palette into a complete,
;; self-contained `deftheme' file.  You describe the ~20 colors that
;; matter (background, foreground, accent, the syntax roles, and the
;; ANSI-ish rainbow); themegen maps them onto a large table of faces
;; -- core Emacs, font-lock, UI chrome, and popular packages -- and
;; writes out `NAME-theme.el' with literal hex values baked in.
;;
;; Basic use:
;;
;;   (require 'themegen)
;;   (require 'themegen-faces)          ; loads `themegen-face-spec'
;;
;;   (themegen-write
;;    (themegen-define 'ocean
;;      :description "A deep blue-green dark theme."
;;      :variant 'dark
;;      :palette '(bg      "#0d1b2a"
;;                 fg      "#e0e1dd"
;;                 accent  "#00b4d8")))
;;
;; Only the palette keys you supply override the variant defaults, so a
;; usable theme can be as short as three colors.  See `themegen-faces.el'
;; for the full list of semantic palette keys.

;;; Code:

(require 'cl-lib)

;;;; Default palettes

(defconst themegen-default-dark-palette
  '(bg      "#1a1b26"
    bg-alt  "#16161e"
    bg-hl   "#292e42"
    fg      "#c0caf5"
    fg-alt  "#a9b1d6"
    fg-dim  "#565f89"
    comment "#565f89"
    accent  "#7aa2f7"
    keyword "#bb9af7"
    string  "#9ece6a"
    func    "#7aa2f7"
    var     "#c0caf5"
    type    "#2ac3de"
    const   "#ff9e64"
    builtin "#7dcfff"
    red     "#f7768e"
    green   "#9ece6a"
    yellow  "#e0af68"
    blue    "#7aa2f7"
    magenta "#bb9af7"
    cyan    "#7dcfff"
    orange  "#ff9e64"
    violet  "#9d7cd8"
    ;; rainbow-delimiters bracket cycle (VS Code-style gold/orchid/blue)
    bracket1 "#ffd700"
    bracket2 "#da70d6"
    bracket3 "#179fff"
    bracket-unmatched "#ff1212")
  "Fallback palette for `dark' variant themes (Tokyo-Night-ish).")

(defconst themegen-default-light-palette
  '(bg      "#fafafa"
    bg-alt  "#eaeaeb"
    bg-hl   "#e5e5e6"
    fg      "#383a42"
    fg-alt  "#4f525e"
    fg-dim  "#a0a1a7"
    comment "#a0a1a7"
    accent  "#4078f2"
    keyword "#a626a4"
    string  "#50a14f"
    func    "#4078f2"
    var     "#383a42"
    type    "#c18401"
    const   "#986801"
    builtin "#0184bc"
    red     "#e45649"
    green   "#50a14f"
    yellow  "#c18401"
    blue    "#4078f2"
    magenta "#a626a4"
    cyan    "#0184bc"
    orange  "#986801"
    violet  "#7a3ecc"
    ;; rainbow-delimiters bracket cycle (light-friendly gold/orchid/blue)
    bracket1 "#7c6f00"
    bracket2 "#a020a0"
    bracket3 "#0066cc"
    bracket-unmatched "#d00000")
  "Fallback palette for `light' variant themes (One-Light-ish).")

(defun themegen-default-palette (variant)
  "Return the built-in default palette for VARIANT (`dark' or `light')."
  (pcase variant
    ('light themegen-default-light-palette)
    ('dark  themegen-default-dark-palette)
    (_ (error "Unknown variant: %S (expected `dark' or `light')" variant))))

;;;; Palette helpers

(defun themegen--palette-get (palette key)
  "Return the color string for KEY in PALETTE, or nil.
PALETTE is a plist keyed by unquoted symbols such as `bg'."
  (plist-get palette key #'eq))

(defun themegen--merge-palette (base overrides)
  "Return a fresh plist: BASE with OVERRIDES applied on top."
  (let ((result (copy-sequence base)))
    (cl-loop for (key val) on overrides by #'cddr
             do (setq result (plist-put result key val #'eq)))
    result))

(defun themegen--resolve-deep (value palette)
  "Recursively replace palette symbols in VALUE with their colors.
A bare symbol that names a PALETTE key becomes its hex string; every
other symbol (`bold', `italic', `t', keywords like `:foreground') and
every literal is returned unchanged.  Lists are walked element by
element so nested attribute specs (e.g. `:box') resolve too."
  (cond
   ((and (symbolp value)
         (not (keywordp value))
         (not (memq value '(t nil unspecified)))
         (themegen--palette-get palette value))
    (themegen--palette-get palette value))
   ((consp value)
    (cons (themegen--resolve-deep (car value) palette)
          (themegen--resolve-deep (cdr value) palette)))
   (t value)))

;;;; Theme specs

(cl-defstruct (themegen-spec (:constructor themegen--make-spec))
  name description variant palette)

(defun themegen-define (name &rest args)
  "Define a theme spec called NAME.
ARGS is a plist accepting:

  :description  STRING shown in the theme header (default generic).
  :variant      `dark' (default) or `light'; picks the default palette.
  :palette      PLIST of palette overrides, e.g. (bg \"#000\" accent \"#0f0\").

Returns a `themegen-spec' suitable for `themegen-generate' or
`themegen-write'."
  (let* ((variant     (or (plist-get args :variant) 'dark))
         (description  (or (plist-get args :description)
                           (format "The %s color theme." name)))
         (overrides    (plist-get args :palette))
         (palette      (themegen--merge-palette
                        (themegen-default-palette variant)
                        overrides)))
    (themegen--make-spec
     :name name
     :description description
     :variant variant
     :palette palette)))

;;;; Generation

(defvar themegen-face-spec)             ; provided by themegen-faces.el

(defun themegen--format-face (entry palette)
  "Format one ENTRY of `themegen-face-spec' into a quoted face form string.
ENTRY is (FACE ATTR VAL ...); colors in ATTR/VAL are resolved via PALETTE."
  (let* ((face  (car entry))
         (attrs (cdr entry))
         (resolved (themegen--resolve-deep attrs palette))
         (form (list face (list (list t resolved)))))
    (concat " '" (prin1-to-string form))))

(defun themegen-generate (spec)
  "Return, as a string, the full `NAME-theme.el' contents for SPEC."
  (unless (boundp 'themegen-face-spec)
    (error "`themegen-face-spec' is not loaded; (require 'themegen-faces)"))
  (let* ((name    (themegen-spec-name spec))
         (desc    (themegen-spec-description spec))
         (variant (themegen-spec-variant spec))
         (palette (themegen-spec-palette spec))
         (faces   (mapconcat (lambda (e) (themegen--format-face e palette))
                             themegen-face-spec "\n")))
    (concat
     ";;; " (symbol-name name) "-theme.el --- " desc
     "  -*- lexical-binding: t; -*-\n\n"
     ";;; Commentary:\n"
     ";; Generated by themegen (https://github.com/noahy/emacs-themegen).\n"
     ";; Edit the palette and regenerate rather than hand-editing this file.\n\n"
     ";;; Code:\n\n"
     "(deftheme " (symbol-name name) "\n  " (prin1-to-string desc) ")\n\n"
     "(custom-theme-set-variables\n '" (symbol-name name) "\n"
     " '(frame-background-mode '" (symbol-name variant) "))\n\n"
     "(custom-theme-set-faces\n '" (symbol-name name) "\n"
     faces ")\n\n"
     "(provide-theme '" (symbol-name name) ")\n\n"
     ";;; " (symbol-name name) "-theme.el ends here\n")))

(defun themegen-write (spec &optional dir)
  "Generate SPEC and write it to `NAME-theme.el' in DIR (default `default-directory').
Returns the path written."
  (let* ((name (themegen-spec-name spec))
         (dir  (or dir default-directory))
         (path (expand-file-name (format "%s-theme.el" name) dir)))
    (with-temp-file path
      (insert (themegen-generate spec)))
    (message "themegen: wrote %s" path)
    path))

(provide 'themegen)
;;; themegen.el ends here
