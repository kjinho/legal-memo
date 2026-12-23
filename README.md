# Legal Office Memo — Pandoc/Typst Template

`memo.typ` is a Pandoc template that typesets a Markdown memo with a
metadata-driven header and Harvard outline numbering.

## Usage

From this directory:

```bash
pandoc example-memo.md -o example-memo.pdf --pdf-engine=typst --template=memo.typ
```

Or generate a Typst file first:

```bash
pandoc example-memo.md -t typst -s --template=memo.typ -o example-memo.typ
typst compile example-memo.typ example-memo.pdf
```

## Metadata

Put the header fields in the Markdown YAML block:

```yaml
---
title: MEMORANDUM
to: Morgan L. Chen, General Counsel
from: Alex R. Rivera, Associate
date: April 1, 2025
matter: 2025-0417
re: Enforceability of the March 2025 Supply Agreement
cc:
  - Elena Park, Chief Operating Officer
  - Daniel Okafor, Director of Procurement
privilege: "PRIVILEGED AND CONFIDENTIAL — ATTORNEY-CLIENT COMMUNICATION"
---
```

| Key | Required | Behavior |
| --- | --- | --- |
| `title` | No | Centered, bold, uppercased header title; defaults to `MEMORANDUM`. |
| `to` | Recommended | Recipient row. |
| `from` | Recommended | Author row. |
| `date` | Recommended | Date row. |
| `matter` | No | Optional matter/file-number row. |
| `re` | Recommended | Subject row. |
| `cc` | No | Optional copy-to row; accepts a string or a YAML list. |
| `privilege` | No | Optional confidentiality legend centered above the title. |

Rows for omitted fields are skipped. Header values are interpreted as Markdown by
Pandoc, so ordinary inline Markdown (for example, emphasis) works.

## Headings

Top-level headings (`#` in Markdown) are unnumbered, bold, uppercase, and
centered, regardless of the capitalization in the Markdown source.

Numbering below the top level is Harvard-style. Each heading shows only its
label for that level, not the full hierarchy:

```text
# QUESTION PRESENTED              (unnumbered, bold, uppercase, centered)
## I. First-level subsection
### A. Second-level subsection
#### 1. Third-level subsection
##### a. Fourth-level subsection
###### i. Fifth-level subsection
```

The `I.` level sits at the left margin with no indent. Each deeper level is
indented 0.5 inch farther than the level above, so `A.` starts at 0.5 inch,
`1.` at 1.0 inch, and so on. Every numbered level uses a hanging indent so
wrapped lines align under the heading text rather than under the number.
Numbering restarts under each higher-level heading; the `I.` series restarts
within each unnumbered top-level section. Lower-level headings are bold and
preserve the source capitalization.

Use headings hierarchically (for example, follow a `#` heading with `##`, not
`###`); skipped levels can trigger a Typst numbering warning.

## Styling

The template sets US Letter paper, 1-inch margins, 12-point Libertinus Serif, and
centered page numbers. Adjust these values at the top of `memo.typ` if the office
uses different defaults (for example, change the font to `"Times New Roman"` if it
is installed).
