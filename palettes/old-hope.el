;;; old-hope.el --- An Old Hope (Star Wars) palette for themegen -*- lexical-binding: t; -*-
;;; Commentary:
;; A faithful port of doomemacs' `doom-old-hope' theme onto themegen's
;; semantic palette, with one deliberate improvement.
;;
;; The syntax roles are lifted verbatim from doom-old-hope:
;;
;;   keywords  scarlet   #ea3d54    strings   saber-blue #4fb3d8
;;   functions crawl-gold #fedd38   type/const ion-orange #ee7b29
;;   builtin   crawl-gold #fedd38   operators  jedi-green #78bd65
;;   comments  base5      #5B6268   variables  fg         #cbccd1
;;
;; THE FIX: in doom-old-hope the rainbow-delimiters depth faces are drawn
;; from those same six token colors (red/orange/green/cyan/blue/yellow),
;; so nested brackets blend straight into the code.  themegen keeps the
;; bracket cycle in its own key group, so here the delimiters get a
;; dedicated trio drawn from the galaxy's materials, off the syntax hues
;; entirely -- cloak tan-amber, robe brown, and rainstorm ship/armor grey
;; -- so a paren can never be mistaken for a keyword, string, function, or
;; type.
;;
;;   Anakin/Luke  blue saber    -> accent, cursor, links, prompts, strings
;;   Yoda/Jedi    green         -> operators
;;   Sith/Krayt   scarlet       -> keywords, errors
;;   Twin suns    crawl gold    -> functions, builtins
;;   Jedi cloak   tan / amber   -> bracket depth 1 / 4 / 7
;;   Chewie/robe  brown         -> bracket depth 2 / 5 / 8
;;   Ships/armor  rainstorm grey -> bracket depth 3 / 6 / 9
;;; Code:

(require 'themegen)

(defvar themegen-palette-old-hope
  (themegen-define 'old-hope
    :description "An Old Hope: a Star Wars dark theme ported from doom-old-hope, with cloak/robe/ship delimiter colors that never collide with syntax."
    :variant 'dark
    :palette '(;; --- structure (doom-old-hope bg / base ramp) ------------
               bg      "#1c1d20"   ; doom bg
               bg-alt  "#151619"   ; doom bg-alt (tooltips, sidebars)
               bg-hl   "#2d3038"   ; selection / current line / modeline
               fg      "#cbccd1"   ; doom fg
               fg-alt  "#9ca0a4"   ; base7  -- muted mid-tone text
               fg-dim  "#3f444a"   ; base4  -- line numbers, fringe
               comment "#5B6268"   ; base5  -- doom comments
               ;; --- accent: the blue lightsaber -------------------------
               accent  "#4fb3d8"
               ;; --- syntax roles (verbatim from doom-old-hope) ----------
               keyword "#ea3d54"   ; red    -- control flow
               string  "#4fb3d8"   ; blue   -- strings
               func    "#fedd38"   ; yellow -- functions / methods
               builtin "#fedd38"   ; yellow -- builtins
               type    "#ee7b29"   ; orange -- types
               const   "#ee7b29"   ; orange -- constants / numbers
               var     "#cbccd1"   ; fg     -- variables
               ;; --- ANSI / rainbow (doom-old-hope accents) --------------
               red     "#ea3d54"
               green   "#78bd65"
               yellow  "#fedd38"
               blue    "#4fb3d8"
               magenta "#b978ab"
               cyan    "#4fb3d8"   ; doom folds cyan into blue
               orange  "#ee7b29"
               violet  "#b978ab"
               ;; --- delimiters: galaxy materials, off the syntax hues ---
               bracket1 "#e0ac6a"          ; Jedi/Jawa cloak tan-amber
               bracket2 "#9e6d44"          ; Chewie / robe brown (lifted for legibility)
               bracket3 "#8b96a6"          ; ships & armor -- rainstorm steel-grey
               bracket-unmatched "#ff2b3d")))  ; red alert

(provide 'old-hope)
;;; old-hope.el ends here
