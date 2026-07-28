;;; ocean.el --- Example dark palette for themegen -*- lexical-binding: t; -*-
;;; Commentary:
;; A deep blue-green dark theme.  Load with themegen and write it out.
;;; Code:

(require 'themegen)

(defvar themegen-palette-ocean
  (themegen-define 'ocean
    :description "A deep blue-green dark theme."
    :variant 'dark
    :palette '(bg      "#0d1b2a"
               bg-alt  "#0a1622"
               bg-hl   "#1b3a4b"
               fg      "#e0e1dd"
               fg-alt  "#c9cbc7"
               fg-dim  "#5c7080"
               comment "#5c7080"
               accent  "#00b4d8"
               keyword "#48cae4"
               string  "#95d5b2"
               func    "#90e0ef"
               var     "#e0e1dd"
               type    "#ffd166"
               const   "#f4a261"
               builtin "#83c5be"
               red     "#e76f51"
               green   "#95d5b2"
               yellow  "#ffd166"
               blue    "#00b4d8"
               magenta "#b8c0ff"
               cyan    "#83c5be"
               orange  "#f4a261")))

(provide 'ocean)
;;; ocean.el ends here
