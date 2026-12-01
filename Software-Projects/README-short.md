# Short software interview presentation

For NVIDIA System Software Engineer – Embedded Power Management and Server Firmware Developer interviews, by **Yu-Jui (Stanley) Liang**.

**11 PDF pages: 6 main slides and 5 Q&A backups. Main talk target: 4 minutes 25 seconds.** This leaves 35 seconds before a five-minute limit. The target includes pauses and transitions; actual delivery time requires rehearsal. Use either the English or Traditional Chinese script in `speaker_notes-short.md`, not both. The English script is approximately 495 words, averaging 112 words per minute at the target duration.

## Deliverables

- `main-short.tex`: editable 16:9 Beamer and TikZ source.
- `main-short.pdf`: compiled presentation.
- `speaker_notes-short.md`: complete bilingual scripts and backup Q&A cues.
- `README-short.md`: organization, sources, build instructions, and verification.

An untracked `main-short.tex` draft already existed. It was refined after preserving a copy at `/tmp/interview-short-review/main-short.original.tex`. The other three files were created. Original full-length and archived files were preserved.

## Slide organization

| PDF page | ID | Title | Main talk time |
| --- | --- | --- | --- |
| 1 | S01 | Education & Professional Experience | 30 seconds |
| 2 | S02 | Master's Research: Heterogeneous GPU LLM Serving | 65 seconds |
| 3 | S03 | Research Methodology: System-Level Simulation | 55 seconds |
| 4 | S04 | NeoPower: Software Development | 40 seconds |
| 5 | S05 | NeoPower: System Simulation & Software Testing | 65 seconds |
| 6 | S06 | Thank You | 10 seconds |
| 7 | B01 | NeoPower: Testing & Production Reliability | Q&A only |
| 8 | B02 | Research Objectives & Future Work | Q&A only |
| 9 | B03 | SAT-LEX: LLM and SMT-Based Document Verification | Q&A only |
| 10 | B04 | ABC Mapper: SO Technology Mapper Baseline | Q&A only |
| 11 | B05 | Single-Output vs Multi-Output Cell Mapping | Q&A only |

Main footers use S01–S06; backup footers use B01–B05 and say “Backup / Q&A.” Stop the timed presentation at Thank You. There is no separate cover or backup divider. Each main section stands alone for technical interruptions.

## Sources, scope, and assumptions

Reviewed HEAD `05a3e00a12e2985b8dbcf497e1fbf39abad118de` (2026-12-01), “Update software resume with Stanley name and LLM project.” Remote HEAD matched this local commit when inspected.

The latest `../Resume/Software/resume.tex` supplies the preferred name, education, employment status, and research title and scope. The short deck uses **Heterogeneous GPU LLM Serving with Multi-Tier KV Cache Management**. The full-length README and notes use an older research title; the short version resolves that discrepancy without editing the original files or resume.

The research is ongoing and limited to a single server with heterogeneous GPUs and GPU HBM, host DRAM, and SSD cache tiers. Architecture links represent logical cache movement, without assuming a physical interconnect or direct GPU-to-SSD access. Simulator integration, hardware profiling, calibration, and optimization experiments are conservatively presented as future steps. No HBF architecture, MoE disaggregation, fabricated measurements, or completed optimization results are introduced.

NeoPower engineering details follow the supplied request and existing presentation and notes. The resume emphasizes simulation and validation and does not enumerate all backend responsibilities. The deck presents platform work as team contributions, while independent ownership applies to the custom simulator. “Contract Software Engineer” preserves the resume's employment description.

B01 retains the charging-power allocation comparison as observational cross-site production validation, distinct from simulator-based pre-deployment tests. No randomized experiment or quantified improvement is claimed. B02 contains modeling assumptions, carbon accounting, and geographically distributed clusters as a possible future direction only. Allocated embodied carbon is an accounting estimate, not avoided manufacturing emissions; energy accounting should avoid double counting.

No unresolved content inconsistencies remain within the short deliverables. Timing is a rehearsal target. No Notion changes were made.

## Design and reused assets

Preserves the Madrid-inspired Beamer theme, Latin Modern typography, ink/teal/blue palette, rounded boxes, and editable TikZ diagrams. The research architecture is reorganized with readable directions beside it; no slide-wide shrinking is used.

S03 directly reuses the content and layout of slide 7 in `main.tex` / `main.pdf`, including the detailed proposed simulator diagram, while retaining the short deck footer. The 55-second script summarizes this diagram; detailed labels can be discussed during Q&A.

Mapping backups retain the original crops of:

- `../EDA-CAD-Project/figures/aig-technology-mapping.png`
- `../EDA-CAD-Project/figures/single-output-cell-mapping.png`
- `../EDA-CAD-Project/figures/multi-output-cell-mapping.png`

Keep this relative directory structure when building.

## Compilation

From the repository root:

```bash
cd Software-Projects
latexmk -pdf main-short.tex
```

Uses the existing pdfLaTeX/latexmk installation, Beamer, TikZ, Latin Modern, and standard packages declared in the source. Notes remain separate from the PDF.

## Verification

- Successful latexmk/pdfLaTeX compilation; exactly 11 pages at 16:9.
- Six main and five backup identifiers, consistent with the bilingual scripts.
- No overfull or underfull box warnings in the final LaTeX log.
- Every final page rendered with Poppler at 1400-pixel width and visually inspected for diagrams, image crops, readable text, spacing, clipping, and overlaps.
- Research title and ongoing status checked against the latest resume.
- Tracked repository files, including the full-length presentation, original notes, README, archived files, and resume, verified byte-for-byte unchanged from HEAD.
