Miguel Antonio Caro's *Georgics*: corpus and code
=================================================

*Versión en español: [README_es.md](README_es.md).*

This repository holds the data and the code behind the article
*Las Geórgicas de Miguel Antonio Caro: esbozo de una valoración*, by
Nicolás Vaughan (Universidad de los Andes, Bogotá). The article measures
the lexical fidelity of Miguel Antonio Caro's verse translation of
Virgil's *Georgics* (1873; 2nd ed. 1943) against seven other verse
translations, with the quantitative method of M. L. Gasparov as
systematized by Vera Polilova (2023), and with a TEI-XML encoding of each
translation that records, segment by segment, how it renders the Latin.

The work is part of the PAPIIT project IA401025 "Modernidad iberoamericana
de las *Geórgicas* virgilianas" (Instituto de Investigaciones Filológicas,
UNAM).

Everything here is in Spanish (file names, comments, the sub-READMEs),
as is the article.


Purpose
-------

Gasparov's indices are counts, and a count is only as good as the
decisions behind it: which words are significant, which Latin word a
translated word answers to, whether a change is a substitution or an
omission. In most studies these decisions stay in the analyst's notes.
Here they are in the corpus. Every correspondence between a translation
and the Latin is written down in the TEI files, with its kind (`@ana`)
and its quality (`@cert`), so that any reader can check it, dispute it,
or change it and count again.

The code does that counting. From the annotated TEI files it computes
every number and draws every chart of the article: the descriptive
statistics of `@cert` for each translation (table 7), the heat maps and
the verse-by-verse profiles of fidelity (figures 5–8), and the
correspondence tables of Annex 1 with the indices of exactness and
freedom. Only the counts of significant words in each translation are
made by hand, as explained below. The
same code can be applied to other passages of the *Georgics*, or to any
corpus of translations encoded in the same way.


How the code was made
---------------------

The project began in March 2025, for a first version of the paper read at
the II Jornadas Virgilianas (Universidad Nacional de Colombia, Bogotá,
27–28 March 2025). I first wrote down the categories of analysis, in an
Org file (`TEI/otros/atributos de análisis.org`), and encoded in TEI six
translations of the two passages: those of Caro, Pérez del Camino,
Espinosa Pólit, Bonifaz Nuño, Lembke and Fallon. Each segment got an
`@ana` and a `@cert`. A few XSLT stylesheets turned the files into LaTeX,
and from there into the grids of coloured squares that are still in
`TEI/análisis/`: one square for each line, or for each segment, green,
orange or red after its `@cert`. At that stage the statistics were
computed on a scale of 0, 5 and 10, and copied into an Org file by hand
(`TEI/org/_estadísticas.org`).

In March and April 2026, when I wrote the article itself, the corpus was
rebuilt. I encoded the Latin text (`V_G04.xml`), with an `@xml:id` for
each segment, so that each segment of a translation could point to its
source with `@source`, and I added two translations, López Álvarez and
Bekes. The categories changed too. At first an omission had sub-types
(omitted conjunction, verb, participle, determiner); they were dropped
for a single `<gap ana="#om">` that carries the omitted Latin word in
`@orig`, and the semantic substitutions were split into `#sem`, `#semd`
and `#sema`. The definitions went into `TEI/atributos.xml`, which the
Latin text and some of the translations include with XInclude. I wrote a TEI ODD customization
(`TEI/schema/tei-nv-v.xml`) to validate the files, mainly to define the
values of `@ana` and the attribute `@subana`, which TEI does not have.
The stylesheets were rewritten for XSLT 3.0: `analysetext.xsl` computes
the statistics, `calculate_cert_l.xsl` computes the `@cert` of each line
from its segments, and three others draw the grids and typeset the text
with coloured brackets. The scale of `@cert` became 1, 2 and 3, and the
thresholds between line values were set at 1.67 and 2.34, which divide
the range in three equal parts. In April I also tried a second count of
significant words (N = 213, against the 187 of the article); its files
are in `TEI/nuevos/`, and the article does not use it.

In October 2026, during the revision of the article, two Python scripts
replaced the work that was still done by hand. `analisis_fidelidad.py`
reads all the translations at once, computes the statistics of table 7
and draws figures 5–8 with matplotlib and seaborn; before it, each
statistic had to be run file by file through the stylesheet and copied.
`generar_tablas.py` builds the three correspondence tables and the
indices of Annex 1 from the `@source`, `@ana` and `<gap>` of the TEI
files. Not every correspondence is explicit in the XML (many segments
answer to the Latin only through the `@corresp` of their line), so the
script keeps, for the cells it cannot read, the values of the earlier
tables. In December 2026 the code and the data were gathered in this
repository.


Requirements
------------

- **Python 3.14** or later, and [uv](https://docs.astral.sh/uv/) for the
  statistics and the figures. uv installs the libraries listed in
  `analisis_fidelidad/pyproject.toml` and pinned in `uv.lock`:
  lxml (≥ 6.0.2), pandas (≥ 3.0.2), matplotlib (≥ 3.10.8) and seaborn
  (≥ 0.13.2). `generar_tablas.py` uses only the standard library.
- **Java** and an XSLT 3.0 processor for the stylesheets:
  [Saxon-HE](https://www.saxonica.com/download/java.xml) (free), or
  `xslt3` from npm.
- **A LaTeX distribution** (TeX Live 2026 was used) to compile the
  `.tex` files that the stylesheets make, with pdfLaTeX or LuaLaTeX. The
  fonts and packages are those of `TEI/tex/preamble.tex` (Junicode,
  Atkinson Hyperlegible, DejaVu Sans Mono, among others).
- **A RELAX NG validator**, if the TEI files are to be checked against
  the schema: `xmllint` (from libxml2) or Jing.

It runs on Linux, macOS and Windows. Only the first run of uv needs the
internet, to download the libraries. The code was written and run on
Fedora Linux, and the TEI files were edited in Oxygen XML Editor
(`TEI/mac_georg.xpr` is its project file), though any XML editor will do.


The corpus
----------

Two passages of *Georgics* 4: lines 281–316 (the *bugonia*) and lines
511–515 (the simile of Philomela), in Virgil's Latin and in eight
translations:

| Siglum | Translator | Year | Language |
|---|---|---|---|
| MAC | Miguel Antonio Caro | 1873/1943 | Spanish |
| NPC | Norberto Pérez del Camino | 1876 | Spanish |
| LLA | Leopoldo López Álvarez | 1936 | Spanish |
| AEP | Aurelio Espinosa Pólit | 1961 | Spanish |
| RBN | Rubén Bonifaz Nuño | 1963 | Spanish |
| JL | Janet Lembke | 2005 | English |
| PF | Peter Fallon | 2006 | English |
| AB | Alejandro Bekes | 2007 | Spanish |

Each text is a TEI file in `TEI/`: `V_G04.xml` for the Latin, and
`SIGLUM_G04.xml` for each translation. In the Latin, every segment worth
analysing is a `<seg>` with an `@xml:id`. In a translation, each `<seg>`
points to its Latin source with `@source`, describes the kind of
correspondence with `@ana`, and grades its quality with `@cert`
(`low`, `medium` or `high`); a Latin segment that the translation leaves
out is a `<gap ana="#om">`. The values of `@ana` are defined in
`TEI/atributos.xml`:

| `@ana` | Meaning |
|---|---|
| `#add` | addition: a term with no counterpart in the Latin |
| `#met` | metonymic substitution |
| `#rep` | repetition of a term the Latin has only once |
| `#sem` | semantic substitution of comparable extension |
| `#semd` | semantic substitution that narrows the extension |
| `#sema` | semantic substitution that widens the extension |
| `#sint` | morphosyntactic change (person, number, voice, mood, tense) |
| `#om` | omission (on `<gap>`) |

The schema, written as a TEI ODD customization, is
`TEI/schema/tei-nv-v.xml`, compiled to RELAX NG in
`TEI/schema/out/tei-nv-v.rng`. It adds the non-standard attribute
`@subana`, which gives the type of phrase (nominal, verbal...).


Contents
--------

| Path | What it is |
|---|---|
| `TEI/*_G04.xml` | The corpus: the Latin text and the eight translations |
| `TEI/NVC_G04.xml` | My own working translation of the passages (2025), not part of the corpus |
| `TEI/atributos.xml` | Definitions of the `@ana` values |
| `TEI/schema/` | ODD schema and its RELAX NG |
| `TEI/xslt/` | XSLT 3.0 stylesheets: statistics of `@cert`, the `@cert` of each line, and LaTeX visualizations (see `README_xsl.md`) |
| `TEI/tex/` | LaTeX files made by the stylesheets, with their `preamble.tex` |
| `TEI/análisis/` | PDF visualizations of `@cert` by line (`por l`) and by segment (`por seg`), from 2025 |
| `analisis_fidelidad/` | Python script for the statistics of `@cert` and for figures 5–8 of the article (see `README_analisis_fidelidad.md`) |
| `generar_tablas_correspondencia/` | Python script that builds the correspondence tables and the Gasparov indices (Annex 1 of the article) from the TEI files (see `README_tablas.md`) |
| `TEI/nuevos/` | A trial with another count of significant words (N = 213 instead of 187); not used in the article |
| `TEI/bak/`, `TEI/org/`, `TEI/otros/` | Earlier versions of the files, and working notes |
| `TEI/mac_georg.xpr` | Oxygen XML Editor project |


How to use it
-------------

All commands are run from the root of the repository.

### 1. Validate the TEI files

```bash
xmllint --noout --xinclude --relaxng TEI/schema/out/tei-nv-v.rng TEI/*_G04.xml
```

`--xinclude` is needed because some files include `TEI/atributos.xml`.

### 2. Statistics and figures (`analisis_fidelidad.py`)

```bash
uv run --project analisis_fidelidad python analisis_fidelidad/analisis_fidelidad.py
```

The script reads the XML files in `TEI/`, prints the statistics and
writes to `output/`: `estadisticas.csv` (table 7 of the article), two heat
maps (`heatmap_bugonia.svg`, `heatmap_filomena.svg`) and two line charts
of fidelity verse by verse (`lineas_bugonia.svg`, `lineas_filomena.svg`).
The copies used in the article, renamed after their figure numbers, are
in `analisis_fidelidad/output/`. The passages, the colours and the list of
translations are set at the top of the script.

The script gives `@cert` the values 1 (`low`), 2 (`medium`) and 3
(`high`). The article uses the scale 0, 5 and 10, which is the same scale
shifted and stretched: a mean *m* in the script is (*m* − 1) × 5 in the
article (MAC: 2.500 → 7.500), and a standard deviation *s* is *s* × 5.

### 3. Correspondence tables (`generar_tablas.py`)

```bash
python3 generar_tablas_correspondencia/generar_tablas.py \
    --corpus TEI \
    --prev-bug generar_tablas_correspondencia/bugonia_correspondencias.csv \
    --prev-fil generar_tablas_correspondencia/filomela_correspondencias.csv \
    --prev-idx generar_tablas_correspondencia/bugonia_indices.csv \
    --out tablas
```

It writes `bugonia_correspondencias.csv`, `bugonia_indices.csv` and
`filomela_correspondencias.csv` to `tablas/`, and prints the indices of
each translation. Cells that the XML does not make explicit are taken
from the earlier tables given with `--prev-*`; the counts of significant
words in each translation (`PSt`, `PAt`, `Il`) are made by hand and kept
from the earlier `bugonia_indices.csv`. `README_tablas.md` explains this
in full. The CSV files in `generar_tablas_correspondencia/` are the
tables of the article.

### 4. XSLT stylesheets

```bash
# Statistics of one translation
java -jar saxon-he.jar -xsl:TEI/xslt/analysetext.xsl -s:TEI/MAC_G04.xml

# Recompute the @cert of each line, then draw the grid of segments
java -jar saxon-he.jar -xsl:TEI/xslt/calculate_cert_l.xsl -s:TEI/MAC_G04.xml -o:TEI/MAC_cert.xml
java -jar saxon-he.jar -xsl:TEI/xslt/seg-certainty.xsl -s:TEI/MAC_cert.xml -o:TEI/tex/MAC-seg.tex
```

The `.tex` files load `preamble.tex`, so they are compiled inside
`TEI/tex/` (`cd TEI/tex && pdflatex MAC-seg.tex`). The other stylesheets, and the order in which to run them,
are described in `TEI/xslt/README_xsl.md`.

### Changing the annotation

To correct or extend the analysis: edit the `@ana`, `@cert`, `@source`
or `@orig` of the segments in the TEI files; validate them (step 1);
recompute the `@cert` of the lines with `calculate_cert_l.xsl` if the
line charts are wanted; then run steps 2 and 3 again. If additions or
omissions changed, update `PSt`, `PAt` and `Il` in `bugonia_indices.csv`
by hand. A new translation needs a TEI file of its own, and an entry in
`TRADUCCIONES` and `COLORES` at the top of `analisis_fidelidad.py`.


Licence
-------

The code (the Python scripts and the XSLT stylesheets), the TEI encoding
and the schema are released under the GNU General Public License,
version 3 or later (GPL-3.0-or-later); see `LICENSE`.

The texts of the translations quoted in the corpus are short excerpts,
reproduced for scholarly analysis. Their rights remain with their
authors and publishers; the licence above covers only the markup and the
annotation added to them.


Contact
-------

Nicolás Vaughan, Associate Professor of Literature, School of Arts and
Humanities, Universidad de los Andes, Bogotá, Colombia ·
nicolasvaughan@proton.me ·
ORCID [0000-0002-2877-0539](https://orcid.org/0000-0002-2877-0539)
