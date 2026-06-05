# Uniandes Physics Thesis LaTeX Template

Este repositorio contiene una plantilla moderna, profesional y modular de LaTeX para la escritura de tesis de posgrado (Doctorado y Maestría) en el Departamento de Física de la **Universidad de los Andes** (Bogotá, Colombia).

La plantilla toma como base el diseño estético de **Dissertate** (de Jordan Suchow), adaptándolo a las normativas del departamento de física e integrando herramientas científicas clave.

---

## Características Principales

*   **Estética Premium:** Tipografía sofisticada (Garamond en XeLaTeX, Palatino en pdfLaTeX), márgenes generosos legibles y cabeceras elegantes de capítulos inspiradas en Dissertate.
*   **Tres Modos de Tesis:**
    1.  *Tradicional:* Formato de monografía continua.
    2.  *Papers (Artículos):* Diseñado para tesis compuestas por artículos publicados o enviados (con título de artículo, coautores, journal, y resumen independiente por capítulo).
    3.  *Híbrido:* Mezcla libre de capítulos regulares y capítulos tipo artículo.
*   **Bibliografía Independiente por Capítulo:** Habilitada mediante `biblatex` y `refsection`, permitiendo que cada artículo incluya su propia lista de referencias al final del capítulo.
*   **Disclaimer de Coautores:** Incluye la página preliminar obligatoria de declaración de contribuciones (`contributions.tex`).
*   **Bilingüe (Español/Inglés):** Soporte completo para portadas dobles, resúmenes y traducción de términos automáticos de LaTeX.
*   **Herramientas para Física Preinstaladas:** Cargado con `amsmath`, `mathtools`, `physics` (derivadas cuánticas, bra-kets) y `siunitx` (formateo riguroso de unidades del SI).
*   **Portadas Oficiales con Logo Vectorial:** Incluye el logotipo de Uniandes en formato PDF vectorial (calidad de impresión infinita).

---

## Estructura del Proyecto

El repositorio está organizado de forma modular para facilitar la escritura:

```
├── main.tex                       # Archivo maestro de compilación
├── uniandes-physics-thesis.cls    # Clase LaTeX personalizada (estilos y fuentes)
├── metadata.tex                   # Configuración de título, autor, director y jurados
├── references.bib                 # Archivo de referencias bibliográficas
├── Makefile                       # Reglas de automatización de compilación
├── figures/                       # Carpeta para figuras y logotipo vectorial
├── frontmatter/                   # Secciones preliminares (abstracts, agradecimientos, etc.)
├── chapters/                      # Capítulos del documento (.tex independientes)
└── appendices/                    # Apéndices o cálculos detallados
```

---

## Requisitos y Compilación

### Compilación Recomendada (XeLaTeX)
Para obtener la máxima calidad tipográfica y cargar las fuentes vectoriales del sistema, se recomienda compilar utilizando el motor **XeLaTeX** (o **LuaLaTeX**). 

La plantilla incluye un `Makefile` para automatizar la compilación y la generación recursiva de referencias por capítulo:

```bash
# Compilar todo el documento y bibliografías automáticamente
make

# Limpiar archivos auxiliares de compilación
make clean
```

### Compilación Manual
Si no posees `latexmk` o el `Makefile`, puedes compilar ejecutando estos comandos secuencialmente en tu terminal:

```bash
xelatex main
bibtex main1-blx
bibtex main2-blx
# ... (repetir bibtex para cada sección generada)
xelatex main
xelatex main
```

---

## Créditos y Licencia

*   Diseño original inspirado en [suchow/Dissertate](https://github.com/suchow/Dissertate).
*   Desarrollado para el Departamento de Física de la Universidad de los Andes.
*   Distribuido bajo la licencia MIT. Siéntete libre de clonarlo, modificarlo y compartirlo.
