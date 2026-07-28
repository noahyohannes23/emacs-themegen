# emacs-themegen

A small **theme generator** for Emacs. You describe a semantic color
palette — the ~20 colors that actually matter — and themegen maps them
onto a large table of faces (core Emacs, font-lock, UI chrome, and
popular packages) and writes out a complete, self-contained
`NAME-theme.el` `deftheme` file with literal hex values baked in.

Define once, generate many. Change three colors, get a whole new theme.

## Layout

```
themegen.el          Core: define / generate / write
themegen-faces.el    The face → palette-key mapping table (edit to cover more faces)
palettes/            Palette definitions (hunterxhunter)
examples/build.el    Batch script that generates the themes into ./themes/
themes/              Generated, committed *-theme.el output
test/                ERT test suite
Makefile             build / test / compile / clean
```

## Quick start

Generate the themes:

```sh
make build      # writes themes/hunterxhunter-theme.el
make test       # run the ERT suite
```

Then load one from a running Emacs:

```elisp
(add-to-list 'custom-theme-load-path "/home/noahy/projects/emacs-themegen/themes")
(load-theme 'hunterxhunter t)
```

## Defining your own theme

A palette can be as short as a few overrides — everything you don't set
falls back to the variant default (`dark` or `light`).

```elisp
(require 'themegen)
(require 'themegen-faces)

(themegen-write
 (themegen-define 'midnight
   :description "A near-black theme with a violet accent."
   :variant 'dark
   :palette '(bg      "#0b0b12"
              fg      "#d7d7e0"
              accent  "#a685e2"
              string  "#8fd694"
              keyword "#a685e2"))
 "/home/noahy/projects/emacs-themegen/themes")
```

That writes `themes/midnight-theme.el`, ready to `load-theme`.

To make it a permanent example, drop a file in `palettes/` (copy
`palettes/hunterxhunter.el`) and add its spec to `examples/build.el`.

## Palette keys

| Group     | Keys |
|-----------|------|
| Structure | `bg` `bg-alt` `bg-hl` `fg` `fg-alt` `fg-dim` `comment` `accent` |
| Syntax    | `keyword` `string` `func` `var` `type` `const` `builtin` |
| Rainbow   | `red` `green` `yellow` `blue` `magenta` `cyan` `orange` `violet` |

- `bg-alt` is a slightly offset background (tooltips, sidebars); `bg-hl`
  is the selection / current-line highlight.
- `fg-dim` and `comment` are the muted tones.
- `accent` drives the cursor, prompts, links, and primary headings.

## Adding faces

Faces live in `themegen-faces.el` as `(FACE :attr value ...)` entries. A
value that is a **palette key symbol** (`accent`, `red`, …) is resolved
to its hex at generation time; anything else (`bold`, `italic`, `t`, a
nested `(:style wave :color red)` list) is emitted verbatim. Add an
entry, run `make build`, done.

## How it works

`themegen-define` merges your overrides onto a default palette and
returns a spec. `themegen-generate` walks `themegen-face-spec`, deep-
resolves every palette symbol to a literal color, and prints a valid
`custom-theme-set-faces` form. `themegen-write` saves it as
`NAME-theme.el`. The generated file has no dependency on themegen
itself — it's a normal, shippable Emacs theme.
