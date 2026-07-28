;;; parchment.el --- Example light palette for themegen -*- lexical-binding: t; -*-
;;; Commentary:
;; A warm, low-contrast light theme.
;;; Code:

(require 'themegen)

(defvar themegen-palette-parchment
  (themegen-define 'parchment
    :description "A warm, low-contrast light theme."
    :variant 'light
    :palette '(bg      "#f4ecd8"
               bg-alt  "#ece3ca"
               bg-hl   "#e2d6b5"
               fg      "#3b3222"
               fg-alt  "#5a4d38"
               fg-dim  "#9a8c6d"
               comment "#9a8c6d"
               accent  "#a15c2b"
               keyword "#8a3324"
               string  "#4f6a34"
               func    "#a15c2b"
               var     "#3b3222"
               type    "#7a5c1e"
               const   "#8a5a00"
               builtin "#2a6b6b"
               red     "#a83232"
               green   "#4f6a34"
               yellow  "#8a6d00"
               blue    "#2a5b8a"
               magenta "#7a3a6a"
               cyan    "#2a6b6b"
               orange  "#a15c2b")))

(provide 'parchment)
;;; parchment.el ends here
