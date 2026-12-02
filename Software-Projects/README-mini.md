# Mini software interview presentation

A concise, expertise-oriented introduction by **Yu-Jui (Stanley) Liang** for NVIDIA System Software, Embedded Power Management, and Server Firmware interviews.

**12 PDF pages: exactly 3 main slides and 9 technical Q&A backups. Target speaking duration: 3 minutes.** Use either the English or Traditional Chinese script in `speaker_notes-mini.md`. The English script contains 266 whitespace-delimited words. Timing includes pauses and transitions and is a rehearsal target, not a measured delivery time.

## Files and relationship to existing presentations

- `main-mini.tex`: editable 16:9 Beamer source with native TikZ diagrams.
- `main-mini.pdf`: compiled 12-page presentation.
- `speaker_notes-mini.md`: bilingual scripts and separate backup Q&A cues.
- `README-mini.md`: organization, sources, scope, compilation, and verification.

Based on `main-short.tex` and `main-short.pdf` from local repository HEAD `f664ee52a8cba75e8b89a5473a70ff1edcddfaa9` (2026-12-01), “Add concise software interview presentation and bilingual notes.” The latest local commit and its additions were inspected; remote freshness was not checked.

`main.pdf` remains the full-length presentation. `main-short.pdf` remains the 11-page version with six main slides, including Thank You, and five backups, targeting 4 minutes 25 seconds. The mini version preserves the introduction, replaces the four project-focused main slides with two expertise overviews, moves those four technical slides into the backup section, and omits Thank You. The closing is spoken during M03. There is no added cover or appendix divider.

All existing presentations, resumes, figures, notes, README files, and archives remain unchanged.

## Slide organization

| PDF page | ID | Title | Source / target time |
| --- | --- | --- | --- |
| 1 | M01 | Education & Professional Experience | Short S01, updated expected graduation date; 45 seconds |
| 2 | M02 | Master's Research & GPU Systems | New expertise overview; 65 seconds |
| 3 | M03 | NeoPower: Software Engineering Expertise | New expertise overview; 70 seconds including closing |
| 4 | B01 | Master's Research: Heterogeneous GPU LLM Serving | Short S02 |
| 5 | B02 | Research Methodology: System-Level Simulation | Short S03 |
| 6 | B03 | NeoPower: Software Development | Short S04 |
| 7 | B04 | NeoPower: System Simulation & Software Testing | Short S05 |
| 8 | B05 | NeoPower: Testing & Production Reliability | Short B01 |
| 9 | B06 | Research Objectives & Future Work | Short B02 |
| 10 | B07 | SAT-LEX: LLM and SMT-Based Document Verification | Short B03 |
| 11 | B08 | ABC Mapper: SO Technology Mapper Baseline | Short B04 |
| 12 | B09 | Single-Output vs Multi-Output Cell Mapping | Short B05 |

Stop the main introduction at M03. Main footers show M01–M03; all subsequent footers show “Backup / Q&A” and B01–B09. Original backup title prefixes are renumbered B05–B09. Former S02–S05 retain their original titles and use the footer for the new backup IDs, preserving their layouts.

## Design and reused sources

Uses the short deck's Madrid-inspired Beamer theme, Latin Modern typography and font sizes, 16:9 canvas, ink/blue/teal palette, rounded panels, and footer design. M01 retains the original layout, with the requested expected graduation date updated to “Expected Jul.–Sep. 2027.” M02's compact research-scope diagram is editable TikZ. M03 has equal-width, equal-height panels with exactly four capability items each and a highlighted individual simulator contribution.

All nine technical frames retain their original bodies, diagrams, text, and styling; original backup title identifiers are renumbered, and B03 uses the requested correction “Electric Vehicle Charging Management Platform” in place of “Electric Bus Charging Management Platform.” B02 is also identical at frame-source level to the corresponding system-level simulation frame in `main.tex` (slide 7 of the full deck).

B08–B09 retain the original figure sizes and crops:

- `../EDA-CAD-Project/figures/aig-technology-mapping.png`
- `../EDA-CAD-Project/figures/single-output-cell-mapping.png`
- `../EDA-CAD-Project/figures/multi-output-cell-mapping.png`

Keep this relative directory structure when compiling. No new raster figures are required.

## Research scope and implementation status

The research is **Heterogeneous GPU LLM Serving with Multi-Tier KV Cache Management**, scoped to heterogeneous GPUs within a single server. M02 emphasizes developing expertise in GPU architecture, memory hierarchy, hardware–software co-design, resource scheduling, system-level simulation, and performance/energy modeling.

Research and simulator development are ongoing. Integration, hardware profiling, calibration/model validation, and optimization experiments remain future work. No completed simulator integration, validated model, measured optimization result, GPU RTL, or silicon development is claimed. Detailed cache tiers, batching, modeling inputs, contention, metrics, and carbon accounting remain in the technical backups. Distributed clusters are only a possible future extension.

NeoPower platform work is described as a team contribution. Independent ownership applies specifically to the custom system simulator. Production validation remains distinct from pre-deployment simulator testing; the cross-site algorithm comparison remains observational, with no causal or quantified improvement claimed.

The script describes contract experience as starting during undergraduate study, preserving the displayed AIMobile dates through July 2025 and the June 2025 graduation date.

## Compilation

From the repository root:

```bash
cd Software-Projects
latexmk -pdf main-mini.tex
```

Requires pdfLaTeX/latexmk, Beamer, TikZ, Latin Modern, and the standard packages declared in the source. Speaker notes remain separate from the PDF.

Optional page-count and render checks:

```bash
pdfinfo main-mini.pdf
pdftoppm -scale-to 1400 -png main-mini.pdf /tmp/main-mini
```

## Verification results

- Successfully compiled using `latexmk -pdf main-mini.tex`; exactly 12 pages, 16:9 (453.543 × 255.118 PDF points).
- No LaTeX warnings, overfull boxes, or underfull boxes in the final build log.
- Every page rendered with Poppler at 1400-pixel width and visually inspected. No clipping, text overlap, unreadable new text, or inconsistent new panel sizes found. M03 was refined to equalize panel heights and re-rendered for inspection.
- M01 retains short S01's frame source except for the requested expected graduation date update to “Expected Jul.–Sep. 2027.” All nine backup frame sources match the originals after normalizing backup title IDs and the requested Bus → Vehicle terminology correction in B03. B02 also matches the full deck's original simulator frame exactly.
- Before the subsequent graduation-date correction in M01 and Bus → Vehicle terminology correction in B03, pixel comparisons using the same renderer confirmed identical reused content after masking footers and, on the five renumbered original backups, the title band. Title text preservation was separately verified at source level.
- All 12 footer identifiers and main/backup labels checked against extracted PDF text.
- Main slides contain no container-deployment or regression-testing capabilities. B03 preserves “Container-Based Service Isolation”; B04 and B05 preserve regression testing.
- M03 has exactly four items in each capability column. Research status and individual/team contribution wording checked in slides and both scripts.
- All existing tracked files verified byte-for-byte against HEAD, with no modifications. The pre-existing untracked resume PDF was left untouched.
- No Notion changes, commits, or pushes. No unresolved layout or compilation issues. Speaking duration still requires rehearsal.
