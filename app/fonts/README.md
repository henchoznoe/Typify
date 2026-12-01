# Fonts used by Typify

| Family | Use | Source | License |
| --- | --- | --- | --- |
| Noto Sans | Body text and headings | [Noto Sans v2.015, hinted TTF](https://github.com/notofonts/latin-greek-cyrillic/releases/tag/NotoSans-v2.015) | [SIL Open Font License](NotoSans/OFL.txt) |
| JetBrains Mono | Code | [JetBrains Mono project](https://github.com/JetBrains/JetBrainsMono) | [SIL Open Font License](JetBrainsMono/OFL.txt) |

Compile with `typst compile --ignore-system-fonts --font-path app/fonts main.typ`. The build script uses the same flags so local builds and CI use the same font files.
