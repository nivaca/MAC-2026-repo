Las *Geórgicas* de Miguel Antonio Caro: corpus y código
=======================================================

*English version: [README.md](README.md).*

Este repositorio reúne los datos y el código del artículo *Las Geórgicas
de Miguel Antonio Caro: esbozo de una valoración*, de Nicolás Vaughan
(Universidad de los Andes, Bogotá). El artículo mide la fidelidad léxica
de la traducción en verso de las *Geórgicas* de Virgilio que hizo Miguel
Antonio Caro (1873; 2.ª ed., 1943) frente a otras siete traducciones en
verso. Para ello aplica el método cuantitativo de M. L. Gaspárov, tal
como lo sistematizó Vera Polilova (2023), y una codificación TEI-XML de
cada traducción que registra, segmento por segmento, cómo vierte el
latín.

El trabajo forma parte del proyecto PAPIIT IA401025 «Modernidad
iberoamericana de las *Geórgicas* virgilianas» (Instituto de
Investigaciones Filológicas, UNAM).


Para qué sirve
--------------

Los índices de Gaspárov son recuentos, y un recuento vale lo que valen
las decisiones que lo preceden: qué palabras son significativas, a qué
palabra latina responde cada palabra traducida, si un cambio es una
sustitución o una omisión. En la mayoría de los estudios esas decisiones
se quedan en las notas del analista. Aquí están en el corpus. Cada
correspondencia entre una traducción y el latín queda escrita en los
archivos TEI, con su tipo (`@ana`) y su calidad (`@cert`), de modo que
cualquier lector puede comprobarla, discutirla, o cambiarla y volver a
contar.

El código hace ese recuento. A partir de los TEI anotados calcula las
cifras y dibuja las gráficas del artículo: las estadísticas descriptivas
de `@cert` de cada traducción (tabla 7), los mapas de calor y los
perfiles de fidelidad verso a verso (figuras 5–8), y las tablas de
correspondencias del Anexo 1 con los índices de exactitud y de libertad.
Solo los recuentos de palabras significativas de cada traducción se
hacen a mano, como se explica abajo. El mismo código sirve para otros
pasajes de las *Geórgicas*, o para cualquier corpus de traducciones
codificado de la misma manera.


Cómo se hizo el código
----------------------

El proyecto empezó en marzo de 2025, para una primera versión del trabajo
que leí en las II Jornadas Virgilianas (Universidad Nacional de Colombia,
Bogotá, 27 y 28 de marzo de 2025). Primero fijé las categorías de
análisis, en un archivo Org (`TEI/otros/atributos de análisis.org`), y
codifiqué en TEI seis traducciones de los dos pasajes: las de Caro, Pérez
del Camino, Espinosa Pólit, Bonifaz Nuño, Lembke y Fallon. Cada segmento
recibió un `@ana` y un `@cert`. Unas pocas hojas XSLT convertían los
archivos en LaTeX, y de ahí en las grillas de cuadrados de colores que
siguen en `TEI/análisis/`: un cuadrado por verso, o por segmento, verde,
naranja o rojo según su `@cert`. En esa etapa las estadísticas se
calculaban en una escala de 0, 5 y 10, y se copiaban a mano en un archivo
Org (`TEI/org/_estadísticas.org`).

En marzo y abril de 2026, al escribir el artículo, rehíce el corpus.
Codifiqué el texto latino (`V_G04.xml`) con un `@xml:id` para cada
segmento, de modo que cada segmento de una traducción pudiera remitir a
su fuente con `@source`, y añadí dos traducciones, las de López Álvarez y
Bekes. También cambiaron las categorías. Al principio la omisión tenía
subtipos (conjunción, verbo, participio o determinante omitidos); los
reemplazó un único `<gap ana="#om">` que lleva en `@orig` la palabra
latina omitida, y las sustituciones semánticas se dividieron en `#sem`,
`#semd` y `#sema`. Las definiciones pasaron a `TEI/atributos.xml`, que el
texto latino y algunas traducciones incluyen con XInclude. Para validar
los archivos escribí una personalización ODD de TEI
(`TEI/schema/tei-nv-v.xml`), sobre todo para definir los valores de
`@ana` y el atributo `@subana`, que TEI no tiene. Reescribí las hojas en
XSLT 3.0: `analysetext.xsl` calcula las estadísticas,
`calculate_cert_l.xsl` deduce el `@cert` de cada verso a partir de sus
segmentos, y otras tres dibujan las grillas y componen el texto con
corchetes de colores. La escala de `@cert` pasó a ser de 1, 2 y 3, y los
umbrales entre los valores de verso quedaron en 1,67 y 2,34, que dividen
el intervalo en tres partes iguales. En abril probé además otro recuento
de palabras significativas (N = 213, frente a las 187 del artículo); sus
archivos están en `TEI/nuevos/`, y el artículo no lo usa.

En octubre de 2026, durante la revisión del artículo, dos scripts de
Python sustituyeron lo que todavía se hacía a mano.
`analisis_fidelidad.py` lee todas las traducciones a la vez, calcula las
estadísticas de la tabla 7 y dibuja las figuras 5–8 con matplotlib y
seaborn; antes, cada estadística había que sacarla archivo por archivo
con la hoja XSLT y copiarla. `generar_tablas.py` construye las tres tablas
de correspondencias y los índices del Anexo 1 a partir de los `@source`,
`@ana` y `<gap>` de los TEI. No todas las correspondencias son explícitas
en el XML (muchos segmentos responden al latín solo por el `@corresp` de
su verso), así que el script conserva, en las celdas que no puede leer,
los valores de las tablas anteriores. En diciembre de 2026 reuní el
código y los datos en este repositorio.


Requisitos
----------

- **Python 3.14** o posterior, y [uv](https://docs.astral.sh/uv/), para
  las estadísticas y las figuras. uv instala las bibliotecas que indica
  `analisis_fidelidad/pyproject.toml` y fija `uv.lock`: lxml (≥ 6.0.2),
  pandas (≥ 3.0.2), matplotlib (≥ 3.10.8) y seaborn (≥ 0.13.2).
  `generar_tablas.py` usa solo la biblioteca estándar.
- **Java** y un procesador XSLT 3.0 para las hojas:
  [Saxon-HE](https://www.saxonica.com/download/java.xml) (gratuito), o
  `xslt3` de npm.
- **Una distribución de LaTeX** (se usó TeX Live 2026) para compilar los
  `.tex` que producen las hojas, con pdfLaTeX o LuaLaTeX. Las fuentes y
  los paquetes son los de `TEI/tex/preamble.tex` (Junicode, Atkinson
  Hyperlegible y DejaVu Sans Mono, entre otros).
- **Un validador de RELAX NG**, si se quiere comprobar los TEI contra el
  esquema: `xmllint` (de libxml2) o Jing.

Funciona en Linux, macOS y Windows. Solo la primera ejecución de uv
necesita internet, para descargar las bibliotecas. El código se escribió
y se ejecutó en Fedora Linux, y los TEI se editaron en Oxygen XML Editor
(`TEI/mac_georg.xpr` es su archivo de proyecto), aunque sirve cualquier
editor de XML.


El corpus
---------

Dos pasajes de *Geórgicas* 4: los vv. 281–316 (la bugonía) y los
vv. 511–515 (el símil de Filomena), en el latín de Virgilio y en ocho
traducciones:

| Sigla | Traductor | Año | Lengua |
|---|---|---|---|
| MAC | Miguel Antonio Caro | 1873/1943 | español |
| NPC | Norberto Pérez del Camino | 1876 | español |
| LLA | Leopoldo López Álvarez | 1936 | español |
| AEP | Aurelio Espinosa Pólit | 1961 | español |
| RBN | Rubén Bonifaz Nuño | 1963 | español |
| JL | Janet Lembke | 2005 | inglés |
| PF | Peter Fallon | 2006 | inglés |
| AB | Alejandro Bekes | 2007 | español |

Cada texto es un archivo TEI en `TEI/`: `V_G04.xml` para el latín y
`SIGLA_G04.xml` para cada traducción. En el latín, cada segmento digno de
análisis es un `<seg>` con su `@xml:id`. En las traducciones, cada `<seg>`
remite a su fuente latina con `@source`, describe el tipo de
correspondencia con `@ana` y califica su calidad con `@cert` (`low`,
`medium` o `high`); el segmento latino que la traducción omite se marca
con `<gap ana="#om">`. Los valores de `@ana` se definen en
`TEI/atributos.xml`:

| `@ana` | Significado |
|---|---|
| `#add` | añadido: término sin correlato en el latín |
| `#met` | sustitución metonímica |
| `#rep` | repetición de un término que el latín trae una sola vez |
| `#sem` | sustitución semántica de extensión comparable |
| `#semd` | sustitución semántica que restringe la extensión |
| `#sema` | sustitución semántica que amplía la extensión |
| `#sint` | cambio morfosintáctico (persona, número, voz, modo, tiempo) |
| `#om` | omisión (en `<gap>`) |

El esquema, una personalización ODD de TEI, está en
`TEI/schema/tei-nv-v.xml`, y compilado a RELAX NG en
`TEI/schema/out/tei-nv-v.rng`. Añade el atributo no estándar `@subana`,
que indica el tipo de sintagma (nominal, verbal...).


Contenido
---------

| Ruta | Qué es |
|---|---|
| `TEI/*_G04.xml` | El corpus: el texto latino y las ocho traducciones |
| `TEI/NVC_G04.xml` | Mi traducción de trabajo de los pasajes (2025), que no forma parte del corpus |
| `TEI/atributos.xml` | Definiciones de los valores de `@ana` |
| `TEI/schema/` | Esquema ODD y su RELAX NG |
| `TEI/xslt/` | Hojas XSLT 3.0: estadísticas de `@cert`, el `@cert` de cada verso y visualizaciones en LaTeX (véase `README_xsl.md`) |
| `TEI/tex/` | Archivos LaTeX producidos por las hojas, con su `preamble.tex` |
| `TEI/análisis/` | Visualizaciones en PDF de `@cert` por verso (`por l`) y por segmento (`por seg`), de 2025 |
| `analisis_fidelidad/` | Script de Python para las estadísticas de `@cert` y las figuras 5–8 del artículo (véase `README_analisis_fidelidad.md`) |
| `generar_tablas_correspondencia/` | Script de Python que genera las tablas de correspondencias y los índices gasparovianos (Anexo 1 del artículo) a partir de los TEI (véase `README_tablas.md`) |
| `TEI/nuevos/` | Una prueba con otro recuento de palabras significativas (N = 213 en lugar de 187), que el artículo no usa |
| `TEI/bak/`, `TEI/org/`, `TEI/otros/` | Versiones anteriores de los archivos y notas de trabajo |
| `TEI/mac_georg.xpr` | Proyecto de Oxygen XML Editor |


Cómo usarlo
-----------

Todos los comandos se ejecutan desde la raíz del repositorio.

### 1. Validar los TEI

```bash
xmllint --noout --xinclude --relaxng TEI/schema/out/tei-nv-v.rng TEI/*_G04.xml
```

Hace falta `--xinclude` porque algunos archivos incluyen
`TEI/atributos.xml`.

### 2. Estadísticas y figuras (`analisis_fidelidad.py`)

```bash
uv run --project analisis_fidelidad python analisis_fidelidad/analisis_fidelidad.py
```

El script lee los XML de `TEI/`, imprime las estadísticas y escribe en
`output/`: `estadisticas.csv` (la tabla 7 del artículo), dos mapas de
calor (`heatmap_bugonia.svg`, `heatmap_filomena.svg`) y dos gráficos de
líneas con la fidelidad verso a verso (`lineas_bugonia.svg`,
`lineas_filomena.svg`). Las copias que se usaron en el artículo,
renombradas con su número de figura, están en
`analisis_fidelidad/output/`. Los pasajes, los colores y la lista de
traducciones se fijan al principio del script.

El script da a `@cert` los valores 1 (`low`), 2 (`medium`) y 3 (`high`).
El artículo usa la escala 0, 5 y 10, que es la misma desplazada y
estirada: una media *m* del script equivale a (*m* − 1) × 5 en el
artículo (MAC: 2,500 → 7,500), y una desviación estándar *s*, a *s* × 5.

### 3. Tablas de correspondencias (`generar_tablas.py`)

```bash
python3 generar_tablas_correspondencia/generar_tablas.py \
    --corpus TEI \
    --prev-bug generar_tablas_correspondencia/bugonia_correspondencias.csv \
    --prev-fil generar_tablas_correspondencia/filomela_correspondencias.csv \
    --prev-idx generar_tablas_correspondencia/bugonia_indices.csv \
    --out tablas
```

Escribe en `tablas/` los archivos `bugonia_correspondencias.csv`,
`bugonia_indices.csv` y `filomela_correspondencias.csv`, e imprime los
índices de cada traducción. Las celdas que el XML no hace explícitas las
toma de las tablas anteriores que se le pasan con `--prev-*`; los
recuentos de palabras significativas de cada traducción (`PSt`, `PAt`,
`Il`) se hacen a mano y se conservan del `bugonia_indices.csv` anterior.
`README_tablas.md` lo explica en detalle. Los CSV de
`generar_tablas_correspondencia/` son las tablas del artículo.

### 4. Hojas XSLT

```bash
# Estadísticas de una traducción
java -jar saxon-he.jar -xsl:TEI/xslt/analysetext.xsl -s:TEI/MAC_G04.xml

# Recalcular el @cert de cada verso y dibujar la grilla de segmentos
java -jar saxon-he.jar -xsl:TEI/xslt/calculate_cert_l.xsl -s:TEI/MAC_G04.xml -o:TEI/MAC_cert.xml
java -jar saxon-he.jar -xsl:TEI/xslt/seg-certainty.xsl -s:TEI/MAC_cert.xml -o:TEI/tex/MAC-seg.tex
```

Los `.tex` cargan `preamble.tex`, así que se compilan dentro de
`TEI/tex/` (`cd TEI/tex && pdflatex MAC-seg.tex`). Las demás hojas, y el
orden en que conviene aplicarlas, se describen en
`TEI/xslt/README_xsl.md`.

### Cambiar la anotación

Para corregir o ampliar el análisis: editar los `@ana`, `@cert`,
`@source` u `@orig` de los segmentos en los TEI; validarlos (paso 1);
recalcular el `@cert` de los versos con `calculate_cert_l.xsl` si se
quieren los gráficos de líneas; y volver a ejecutar los pasos 2 y 3. Si
cambiaron las adiciones o las omisiones, hay que actualizar a mano `PSt`,
`PAt` e `Il` en `bugonia_indices.csv`. Una traducción nueva necesita su
propio archivo TEI y una entrada en `TRADUCCIONES` y en `COLORES`, al
principio de `analisis_fidelidad.py`.


Licencia
--------

El código (los scripts de Python y las hojas XSLT), la codificación TEI y
el esquema se publican bajo la Licencia Pública General de GNU, versión 3
o posterior (GPL-3.0-or-later); véase `LICENSE`.

Los textos de las traducciones citados en el corpus son fragmentos
breves, reproducidos con fines de análisis académico. Sus derechos siguen
siendo de sus autores y editores; la licencia anterior cubre solo el
marcado y la anotación que se les añadieron.


Contacto
--------

Nicolás Vaughan, profesor asociado de Literatura, Facultad de Artes y
Humanidades, Universidad de los Andes, Bogotá, Colombia ·
nicolasvaughan@proton.me ·
ORCID [0000-0002-2877-0539](https://orcid.org/0000-0002-2877-0539)
