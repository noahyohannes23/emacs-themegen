;;; vscode2026.el --- VS Code 2026 dark palette for themegen -*- lexical-binding: t; -*-
;;; Commentary:
;; A port of a VS Code 2026 dark theme export.  Structure/UI colors are
;; taken from the export's `colors' block (custom near-black ground with a
;; teal-blue accent); syntax colors are the *effective* token colors --
;; the export stacks VS Code Dark+ under a GitHub-Dark layer, and in
;; TextMate the last rule wins, so the GitHub-Dark values are what
;; actually render:
;;
;;   bg        #121314  editor.background
;;   fg        #bbbebf  editor.foreground
;;   accent    #3994bc  focus / bracket-match blue (theme identity)
;;   comment   #8B949E  comment
;;   keyword   #FF7B72  keyword / storage
;;   string    #A5D6FF  string
;;   func      #D2A8FF  entity.name.function
;;   type      #4EC9B0  entity.name.type / support.class
;;   var       #FFA657  variable
;;   const     #79C0FF  constant / support.constant
;;
;; Bracket-pair colorization (rainbow-delimiters) uses the export's
;; editorBracketHighlight.foreground1..3 gold/orchid/blue cycle.
;;; Code:

(require 'themegen)

(defvar themegen-palette-vscode2026
  (themegen-define 'vscode2026
    :description "A VS Code 2026 dark theme port: GitHub-Dark syntax on a near-black teal-accented ground."
    :variant 'dark
    :palette '(;; structure / UI (from the `colors' block)
               bg      "#121314"   ; editor.background
               bg-alt  "#191a1b"   ; sidebar / dropdown / command-center
               bg-hl   "#276782"   ; editor.selectionBackground (region / current line)
               fg      "#bbbebf"   ; editor.foreground
               fg-alt  "#cccccc"
               fg-dim  "#8c8c8c"   ; descriptionForeground / inactive
               comment "#8B949E"   ; comment
               accent  "#3994bc"   ; focus border / bracket match (identity blue)
               ;; syntax (effective, GitHub-Dark-on-top token colors)
               keyword "#FF7B72"   ; keyword / storage
               string  "#A5D6FF"   ; string
               func    "#D2A8FF"   ; entity.name.function
               var     "#FFA657"   ; variable
               type    "#4EC9B0"   ; entity.name.type / support.class
               const   "#79C0FF"   ; constant / support.constant
               builtin "#79C0FF"   ; support
               violet  "#D2A8FF"   ; preprocessor / regexp grouping
               ;; rainbow / ANSI
               red     "#F44747"   ; error / invalid
               green   "#7EE787"   ; entity.name.tag / inserted
               yellow  "#D7BA7D"   ; escapes / quantifiers
               blue    "#79C0FF"
               magenta "#C586C0"
               cyan    "#9CDCFE"   ; attribute / property names
               orange  "#FFA657"
               ;; bracket-pair colorization (editorBracketHighlight)
               bracket1 "#ffd700"  ; foreground1  (gold)
               bracket2 "#da70d6"  ; foreground2  (orchid)
               bracket3 "#179fff"  ; foreground3  (blue)
               bracket-unmatched "#ff1212")))

(provide 'vscode2026)
;;; vscode2026.el ends here
