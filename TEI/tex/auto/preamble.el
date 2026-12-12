;; -*- lexical-binding: t; -*-

(TeX-add-style-hook
 "preamble"
 (lambda ()
   (TeX-add-to-alist 'LaTeX-provided-class-options
                     '(("memoir" "12pt" "article" "oneside")))
   (TeX-add-to-alist 'LaTeX-provided-package-options
                     '(("ifluatex" "") ("fontspec" "") ("babel" "spanish" "es-minimal" "es-nolayout" "") ("junicodevf" "medium") ("fontenc" "T1") ("inputenc" "utf8") ("junicode" "medium") ("DejaVuSansMono" "scaled=0.7") ("atkinson" "scaled=0.9") ("microtype" "babel=true" "verbose=false" "tracking=true" "expansion=true" "protrusion=true" "final" "draft=false") ("csquotes" "autostyle=false" "style=british") ("luacolor" "") ("geometry" "margin=3cm") ("graphicx" "") ("enumitem" "") ("tikz" "") ("xcolor" "svgnames" "")))
   (TeX-run-style-hooks
    "latex2e"
    "g"
    "memoir"
    "memoir12"
    "ifluatex"
    "fontspec"
    "babel"
    "junicodevf"
    "fontenc"
    "inputenc"
    "junicode"
    "DejaVuSansMono"
    "atkinson"
    "microtype"
    "csquotes"
    "xcolor"
    "luacolor"
    "geometry"
    "graphicx"
    "enumitem"
    "tikz")
   (TeX-add-symbols
    '("bracebelow" ["argument"] 1)
    '("recttext" 2)
    '("dottedunderline" 1)
    '("breakablerule" 2)
    '("circledtext" 1)
    "elipsis"
    "elipsisb")
   (LaTeX-add-xcolor-definecolors
    "shade0"
    "shade1"
    "shade2"
    "shade3"
    "shade4"
    "shade5"
    "shade6"
    "shade7"
    "shade8"
    "shade9"))
 :latex)

