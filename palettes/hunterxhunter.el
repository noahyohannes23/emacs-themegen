;;; hunterxhunter.el --- Hunter x Hunter palette for themegen -*- lexical-binding: t; -*-
;;; Commentary:
;; A dark theme cast from the Hunter x Hunter main cast.  Colors are
;; best-guess estimations from the characters' signature designs:
;;
;;   Leorio   charcoal blue-grey suit  -> the backdrop (bg / bg-alt / bg-hl)
;;   Gon      vivid green              -> datatypes (type / const / builtin)
;;   Kurapika scarlet (eyes + tabard)  -> control flow (keyword)
;;   Killua   godspeed electric blue   -> accent, cursor, functions
;;   Melody   indigo                   -> variables
;;   Chrollo  elegant violet           -> preprocessor / regex
;;   Hisoka   bungee-gum pink          -> strings + magenta pop
;;   Netero   Nen gold                 -> warnings / yellow
;;; Code:

(require 'themegen)

(defvar themegen-palette-hunterxhunter
  (themegen-define 'hunterxhunter
    :description "A Hunter x Hunter dark theme: Gon green, Kurapika scarlet, Killua godspeed, on Leorio charcoal."
    :variant 'dark
    :palette '(;; Leorio -- charcoal blue-grey backdrop
               bg      "#1b1e26"
               bg-alt  "#15171d"
               bg-hl   "#2b3040"
               ;; text
               fg      "#dfe3ea"
               fg-alt  "#b7bdca"
               fg-dim  "#6b7385"
               comment "#5f6779"
               ;; Killua -- godspeed electric blue (accent + functions)
               accent  "#54d1ff"
               func    "#54d1ff"
               ;; Kurapika -- scarlet, control flow
               keyword "#ff3b47"
               ;; Gon -- vivid green, datatypes
               type    "#3ddc6b"
               const   "#5be08a"
               builtin "#2ec4b6"
               ;; Hisoka -- bungee-gum pink, strings
               string  "#ff7bc4"
               ;; Melody -- indigo, variables
               var     "#9aa5ff"
               ;; Chrollo -- elegant violet, preprocessor / regex
               violet  "#b884ff"
               ;; rainbow / ANSI
               red     "#ff3b47"
               green   "#3ddc6b"
               yellow  "#f2c14e"
               blue    "#54d1ff"
               magenta "#ff7bc4"
               cyan    "#2ec4b6"
               orange  "#ff9f45")))

(provide 'hunterxhunter)
;;; hunterxhunter.el ends here
