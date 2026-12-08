# educMath

LaTeX classes and packages for math courses, exams and answer keys (French, Luxembourg secondary school).

**Documentation (French, with every command shown next to its output): [doc/educMath-doc.pdf](doc/educMath-doc.pdf).**

## Install

Clone the repository and run `./install.sh`: it links the folder into your personal
texmf tree, so every editor and `pdflatex` find the package. `git pull` then updates it.
For the machine-wide tree (texmf-local, where TeXstudio on a shared Mac looks) use
`sudo ./install.sh local`; if you copy the files there instead, run `sudo mktexlsr`
after adding new files. Without installing, set `TEXINPUTS=/path/to/educMath//:`.

Compile with **pdfLaTeX**. Exams need 2–3 runs for the point totals; `latexmk` with the
`.latexmkrc` in this repo does that automatically (copy it to `~/.latexmkrc`).

## Classes

| Class | For | Options |
| --- | --- | --- |
| `course` | course notes | `classe`, `saison`, `author`, `logo`, `date`, `theme` |
| `educExam` | tests and exams | same, plus `ca` / `cna` (calculator note), `test` (title "Contrôle continu"), `level=CB\|CA` |
| `TV` | travail de vacances | same, plus `eleve`, `email`, `place`, `chapitres` |

All classes build on `designBase` (KOMA `scrbook`, A4, 11pt). `author` defaults to Jeff Winandy.
LaTeX removes spaces from class options, even inside braces (`classe = {1re GIG}` gives "1reGIG"):
for values with spaces use `\classe{…}`, `\saison{…}`, `\date{…}` or `\def\leAuteur{…}` in the preamble. `logo` takes a file name
(`LMA`, `LTC`, `LGE`, `LTL`, `LTMA`, `LMRL`). Load `\usepackage{educMath}` after the class.

`theme=classic` (default) or `theme=compact` picks the look, e.g. `\documentclass[theme=compact, classe=2BIF]{course}`.
The compact theme has sans-serif headings with thin rules, left-bar boxes that never split across pages,
tighter spacing and a smaller logo; same commands and environments. Themes live in `Design/JWTheme-<name>.sty`.

## Main commands

**Exams** (`educExam`; the old name `exam` still works but warns)
- `\devoir{n}{m}` title "Devoir en mathématiques n.m", name line and total-points circle
- `\begin{quest}[(remark)] … \end{quest}` question with its own points circle (sum of the points inside)
- `\points{2}`, `\doublepoints{1}{2}`, `\triplepoints{1}{1}{1}` points in the margin
- `\begin{questionEnum}(3) \task[\noStar{2}] …` sub-questions in 3 columns with points;
  `\oneStar`, `\twoStar`, `\threeStar` add difficulty stars, `\bonus{1}` bonus points (not counted)
- `\SL{2}`, `\SLGeometrie{2}` "soin et langage" points; `\compTableau{…}{…}{…}{…}{…}`, `\compTableauSix{…}{…}{…}{…}` competence grids
- `\entete{session}{section}{I|II}{durée}` official exam header; `\turnpage`

**Courses** (`course`)
- Boxes: `defn`, `prop`, `thm`, `rappel`, `activite`, `station`, `checkpoint`, `algo`, `retenir`, `regle` (optional title in `[…]`)
- Exercises: `\addexoInlineNoSol{…}`, `\addexoInline{exo}{sol}`, `\addexoInlineVertical`, `\addexoInlineDouble`, `\addexo` (collected, printed by `\printExoswithBreaksAfter` / `\printSolswithBreaksAfter`), `\addexoCB`, `\addexoCA`
- `\exoBox{…}`, `\solBox{…}`, `\addexemple{…}`, `\addobservation{…}`; `\highlight{…}`
- Lists: `multicolEnum[3]`, `multicolItem[2]` (items with `\task`)

**Answer keys** (any class)
- `\sq{a}{…}` sub-question "a)", `\pt{…}` grey note on the right, `\expl{…}` grey tag of a displayed equation, `\cote{0.5}{…}` top-aligned column, `\abs{x}`; chains of calculations line by line with `\calc{math}{expl}` (first line), `\equi{math}{expl}` (⇔ line), `\egal{math}{expl}` (= line), also inside a `\task`
- `\usepackage[corrige]{JWQuestionBank}`: `question` / `solution` environments, `\corrigeBanner`

**Math**
- `repere[xmin=…, xmax=…, ymin=…, ymax=…, width=…, labelsize=…]` axis for `\addplot`; `\discontinuity{(axis cs:x,y)}`, `\continuity{…}`; `CFPlot` cumulative frequencies
- Intervals: `\closedInterval{a}{b}`, `\openInterval`, `\leftOpenInterval`, `\rightOpenInterval`, `\leftUnboundedInterval`, `\rightUnboundedInterval`, `\graduatedAxis{min}{max}`
- Fractions: `\fracPie{k}{n}`, `\fracPieOutline`, `\fracRectH`, `\fracRectV`, `\fracRectTwoD` (option `[scale=…, color=…, opacity=…]`)
- `proptableau[width][columns][column width]`, `\equationBalance{left}{right}`, `\pyramide{rows}{values}`
- `\vect[AB]{x}{y}` or `\vect{x}{y}{z}`, `\lk … \rk` for `\left( … \right)`, `\R \N \Z \Q \C`, `\PGCD`, `\PPCM`, `\cis`, `\degre`
- Writing areas: `\blank{cm}`, `\blankspace`, `\midblank{cm}`, `\emptyfrac`, `\heft{w}{h}`, `\blankfield{h}`, `\halfblankfield{h}`
- Geometry: tkz-euclide is loaded; `xkcd` TikZ style for hand-drawn lines

## Layout

```
educMath.sty            loads Utils/ and Math/
designBase.cls          base class; course.cls, educExam.cls, TV.cls build on it
Utils/                  imports, colors, shared class setup (JWClassCommon)
Design/                 boxes, exercises, headings, lists, corrigé helpers, question bank
Math/                   graphs, tables, fractions, algebra, geometry
Tests/                  one test file per area; compiled on GitHub at every push
```
