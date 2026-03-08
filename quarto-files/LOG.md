# LOG

## 2026-03-08

- A previous generated rule applied opacity to `.reveal .slides section.cut-first`.
- That interfered with revealjs slide visibility and caused a slide to remain visible over later slides.
- Editorial tags such as `cut-first` must therefore use local markers only, such as a badge, border, or heading decoration.
