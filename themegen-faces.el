;;; themegen-faces.el --- Face table for themegen -*- lexical-binding: t; -*-

;;; Commentary:

;; `themegen-face-spec' maps Emacs faces onto semantic palette keys.
;; Each entry is (FACE ATTR VALUE ATTR VALUE ...).  A VALUE that is a
;; symbol naming a palette key (bg, accent, red, ...) is replaced with
;; that color at generation time; anything else (bold, italic, t, a
;; nested list) is emitted verbatim.
;;
;; The semantic palette keys are:
;;
;;   Structure : bg bg-alt bg-hl fg fg-alt fg-dim comment accent
;;   Syntax    : keyword string func var type const builtin
;;   Rainbow   : red green yellow blue magenta cyan orange violet
;;   Brackets  : bracket1 bracket2 bracket3 bracket-unmatched
;;
;; To cover more faces, just add entries here and regenerate.

;;; Code:

(defvar themegen-face-spec
  '(;; --- Core frame ---------------------------------------------------
    (default              :background bg :foreground fg)
    (cursor               :background accent)
    (region               :background bg-hl :extend t)
    (highlight            :background bg-hl)
    (secondary-selection  :background bg-alt :extend t)
    (fringe               :background bg :foreground fg-dim)
    (vertical-border      :foreground bg-hl)
    (window-divider       :foreground bg-hl)
    (window-divider-first-pixel :foreground bg-hl)
    (window-divider-last-pixel  :foreground bg-hl)
    (minibuffer-prompt    :foreground accent :weight bold)
    (shadow               :foreground fg-dim)
    (link                 :foreground accent :underline t)
    (link-visited         :foreground magenta :underline t)
    (error                :foreground red :weight bold)
    (warning              :foreground yellow :weight bold)
    (success              :foreground green :weight bold)
    (escape-glyph         :foreground orange)
    (homoglyph            :foreground orange)
    (match                :background yellow :foreground bg)
    (trailing-whitespace  :background red)

    ;; --- Line numbers -------------------------------------------------
    (line-number              :background bg :foreground fg-dim)
    (line-number-current-line :background bg-hl :foreground fg :weight bold)

    ;; --- Mode line ----------------------------------------------------
    (mode-line            :background bg-hl :foreground fg
                          :box (:line-width 1 :color bg-hl))
    (mode-line-inactive   :background bg-alt :foreground fg-dim
                          :box (:line-width 1 :color bg-alt))
    (mode-line-highlight  :foreground accent)
    (mode-line-buffer-id  :foreground accent :weight bold)
    (header-line          :background bg-alt :foreground fg)

    ;; --- Search -------------------------------------------------------
    (isearch              :background accent :foreground bg :weight bold)
    (isearch-fail         :background red :foreground bg)
    (lazy-highlight       :background bg-hl :foreground yellow)
    (query-replace        :background accent :foreground bg)

    ;; --- Parens & delimiters -----------------------------------------
    (show-paren-match           :background accent :foreground bg :weight bold)
    (show-paren-mismatch        :background red :foreground bg :weight bold)
    (show-paren-match-expression :background bg-hl)

    ;; --- rainbow-delimiters ------------------------------------------
    ;; VS Code bracket-pair colorization cycles through 3 colors; we map
    ;; the 9 depth faces onto that repeating bracket1/bracket2/bracket3
    ;; cycle so nesting reads exactly like VS Code.
    (rainbow-delimiters-depth-1-face   :foreground bracket1)
    (rainbow-delimiters-depth-2-face   :foreground bracket2)
    (rainbow-delimiters-depth-3-face   :foreground bracket3)
    (rainbow-delimiters-depth-4-face   :foreground bracket1)
    (rainbow-delimiters-depth-5-face   :foreground bracket2)
    (rainbow-delimiters-depth-6-face   :foreground bracket3)
    (rainbow-delimiters-depth-7-face   :foreground bracket1)
    (rainbow-delimiters-depth-8-face   :foreground bracket2)
    (rainbow-delimiters-depth-9-face   :foreground bracket3)
    (rainbow-delimiters-base-face      :foreground fg)
    (rainbow-delimiters-unmatched-face  :foreground bracket-unmatched :weight bold)
    (rainbow-delimiters-mismatched-face :foreground bracket-unmatched :weight bold)

    ;; --- Font lock (syntax) ------------------------------------------
    ;; Syntax faces carry color only -- no bold/italic in code itself.
    (font-lock-builtin-face          :foreground builtin)
    (font-lock-comment-face          :foreground comment)
    (font-lock-comment-delimiter-face :foreground comment)
    (font-lock-doc-face              :foreground comment)
    (font-lock-doc-markup-face       :foreground builtin)
    (font-lock-constant-face         :foreground const)
    (font-lock-function-name-face    :foreground func)
    (font-lock-function-call-face    :foreground func)
    (font-lock-keyword-face          :foreground keyword)
    (font-lock-string-face           :foreground string)
    (font-lock-type-face             :foreground type)
    (font-lock-variable-name-face    :foreground var)
    (font-lock-variable-use-face     :foreground var)
    (font-lock-property-name-face    :foreground cyan)
    (font-lock-property-use-face     :foreground cyan)
    (font-lock-preprocessor-face     :foreground violet)
    (font-lock-negation-char-face    :foreground red)
    (font-lock-warning-face          :foreground red)
    (font-lock-regexp-grouping-backslash :foreground violet)
    (font-lock-regexp-grouping-construct :foreground violet)

    ;; --- Tab bar / tab line ------------------------------------------
    (tab-bar              :background bg-alt :foreground fg-dim)
    (tab-bar-tab          :background bg :foreground fg :weight bold
                          :box (:line-width 2 :color bg))
    (tab-bar-tab-inactive :background bg-alt :foreground fg-dim)
    (tab-line             :background bg-alt :foreground fg-dim)

    ;; --- Completion (built-in) ---------------------------------------
    (completions-common-part      :foreground accent :weight bold)
    (completions-first-difference :foreground fg :weight bold)
    (completions-annotations      :foreground fg-dim :slant italic)

    ;; --- vertico / marginalia / orderless ----------------------------
    (vertico-current            :background bg-hl :extend t)
    (marginalia-key             :foreground accent)
    (marginalia-documentation   :foreground comment :slant italic)
    (orderless-match-face-0     :foreground accent :weight bold)
    (orderless-match-face-1     :foreground magenta :weight bold)
    (orderless-match-face-2     :foreground green :weight bold)
    (orderless-match-face-3     :foreground yellow :weight bold)

    ;; --- corfu / company ---------------------------------------------
    (corfu-default              :background bg-alt :foreground fg)
    (corfu-current              :background bg-hl :foreground fg)
    (corfu-border               :background bg-hl)
    (corfu-bar                  :background accent)
    (company-tooltip                 :background bg-alt :foreground fg)
    (company-tooltip-selection       :background bg-hl :foreground fg)
    (company-tooltip-common          :foreground accent :weight bold)
    (company-tooltip-annotation      :foreground fg-dim)
    (company-scrollbar-bg            :background bg-alt)
    (company-scrollbar-fg            :background accent)
    (company-preview                 :foreground fg-dim)
    (company-preview-common          :foreground accent)

    ;; --- which-key ----------------------------------------------------
    (which-key-key-face                :foreground accent :weight bold)
    (which-key-command-description-face :foreground fg)
    (which-key-group-description-face  :foreground magenta)
    (which-key-separator-face          :foreground fg-dim)

    ;; --- diff / ediff -------------------------------------------------
    (diff-added        :background green :foreground bg :extend t)
    (diff-removed      :background red :foreground bg :extend t)
    (diff-changed      :background yellow :foreground bg :extend t)
    (diff-header       :background bg-hl :foreground fg)
    (diff-file-header  :foreground accent :weight bold)
    (diff-hunk-header  :background bg-hl :foreground fg-dim)

    ;; --- magit (common) ----------------------------------------------
    (magit-section-heading      :foreground accent :weight bold)
    (magit-section-highlight    :background bg-hl :extend t)
    (magit-branch-local         :foreground cyan)
    (magit-branch-remote        :foreground green)
    (magit-diff-added           :background bg-alt :foreground green :extend t)
    (magit-diff-added-highlight :background bg-hl :foreground green :extend t)
    (magit-diff-removed         :background bg-alt :foreground red :extend t)
    (magit-diff-removed-highlight :background bg-hl :foreground red :extend t)
    (magit-diff-context-highlight :background bg-hl :extend t)
    (magit-hash                 :foreground fg-dim)

    ;; --- flymake / flycheck ------------------------------------------
    (flymake-error     :underline (:style wave :color red))
    (flymake-warning   :underline (:style wave :color yellow))
    (flymake-note      :underline (:style wave :color green))
    (flycheck-error    :underline (:style wave :color red))
    (flycheck-warning  :underline (:style wave :color yellow))
    (flycheck-info     :underline (:style wave :color green))

    ;; --- org ----------------------------------------------------------
    (org-level-1        :foreground accent :weight bold)
    (org-level-2        :foreground magenta :weight bold)
    (org-level-3        :foreground green :weight bold)
    (org-level-4        :foreground yellow)
    (org-level-5        :foreground cyan)
    (org-level-6        :foreground orange)
    (org-level-7        :foreground blue)
    (org-level-8        :foreground red)
    (org-document-title :foreground accent :weight bold :height 1.3)
    (org-headline-done  :foreground fg-dim)
    (org-todo           :foreground red :weight bold)
    (org-done           :foreground green :weight bold)
    (org-date           :foreground cyan :underline t)
    (org-link           :foreground accent :underline t)
    (org-block          :background bg-alt :extend t)
    (org-block-begin-line :foreground comment :background bg-alt :extend t)
    (org-code           :foreground orange)
    (org-verbatim       :foreground green)
    (org-table          :foreground fg-alt)
    (org-quote          :foreground fg-alt :slant italic :extend t)
    (org-agenda-date    :foreground accent :weight bold)
    (org-agenda-date-today :foreground accent :weight bold :underline t)
    (org-scheduled      :foreground green)
    (org-deadline       :foreground red)

    ;; --- markdown -----------------------------------------------------
    (markdown-header-face-1     :foreground accent :weight bold)
    (markdown-header-face-2     :foreground magenta :weight bold)
    (markdown-header-face-3     :foreground green :weight bold)
    (markdown-code-face         :background bg-alt :foreground orange)
    (markdown-inline-code-face  :foreground orange)
    (markdown-pre-face          :background bg-alt :foreground fg :extend t)
    (markdown-link-face         :foreground accent :underline t)
    (markdown-blockquote-face   :foreground fg-alt :slant italic)

    ;; --- dired --------------------------------------------------------
    (dired-directory   :foreground accent :weight bold)
    (dired-symlink     :foreground cyan)
    (dired-flagged     :foreground red :weight bold)
    (dired-marked      :foreground yellow :weight bold)

    ;; --- eshell / term -----------------------------------------------
    (ansi-color-black   :foreground bg-alt :background bg-alt)
    (ansi-color-red     :foreground red :background red)
    (ansi-color-green   :foreground green :background green)
    (ansi-color-yellow  :foreground yellow :background yellow)
    (ansi-color-blue    :foreground blue :background blue)
    (ansi-color-magenta :foreground magenta :background magenta)
    (ansi-color-cyan    :foreground cyan :background cyan)
    (ansi-color-white   :foreground fg :background fg))
  "Face table consumed by `themegen-generate'.
See the Commentary for the semantic palette keys these entries reference.")

(provide 'themegen-faces)
;;; themegen-faces.el ends here
