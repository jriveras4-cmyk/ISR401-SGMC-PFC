# ISR401-SGMC · Sistema de Gestión de Microcréditos

Proyecto Fin de Curso de Ingeniería de Requerimientos (ISR-401), paralelo B, SPA 2026–2027.
Universidad Técnica Estatal de Quevedo · Facultad de Ciencias de la Computación · Carrera de Software.

## Integrantes

| Integrante | Rol | Archivos a su cargo |
| --- | --- | --- |
| RIVERA SUAREZ JONATHAN JAVIER | Líder del equipo, análisis y modelado | `PFC/E1/secciones/01_organizacion.tex`, `02_vision_alcance.tex`, `03_partes_interesadas.tex`, `04_contexto.tex`, `PFC/E1/modelos/`, `PFC/E1/figuras/`, integración del `main.tex` y este README |
| CHAVARRIA CUENCA TAHINY MEL | Elicitación y planificación | `PFC/E1/secciones/05_plan_elicitacion.tex`, `06_gestion_proyecto.tex`, `PFC/E1/instrumentos/` |
| ROCHINA ROCHINA FREDDY DAVID | Ética, evidencias y referencias | `PFC/E1/secciones/07_etica_datos.tex`, `08_declaracion_ia.tex`, `PFC/E1/evidencias/MANIFIESTO.md`, `PFC/E1/referencias.bib` |

## Índice de carpetas

| Ruta | Contenido |
| --- | --- |
| `PFC/E1/main.tex` | Documento principal de la entrega 1. Incluye cada sección con `\input`. |
| `PFC/E1/secciones/` | Un archivo `.tex` por sección del documento. |
| `PFC/E1/referencias.bib` | Referencias en BibTeX, estilo IEEE. |
| `PFC/E1/instrumentos/` | Guion de entrevista, cuestionario y guía de observación. |
| `PFC/E1/modelos/` | Fuentes editables de los modelos (`.puml` o `.drawio`). |
| `PFC/E1/figuras/` | Imágenes exportadas de los modelos. |
| `PFC/E1/evidencias/MANIFIESTO.md` | Registro de las evidencias privadas (nombre, fecha, duración y SHA-256). Los originales están en la carpeta institucional privada compartida con el docente. |
| `PFC/E1/main.pdf` | PDF compilado. |
| `scripts/verificar.sh` | Comprueba la entrega: secciones incluidas, compilación, citas y restos de plantilla. |
| `.github/workflows/compilar.yml` | Compila y verifica el documento en cada commit (pestaña *Actions*). |

## Compilación reproducible

| Elemento | Valor |
| --- | --- |
| Distribución | TeX Live 2023 o posterior (incluye `pdflatex`, `bibtex` y `latexmk`) |
| Paquetes de TeX Live | `texlive-latex-extra`, `texlive-lang-spanish`, `texlive-publishers` (estilo `IEEEtran`), `texlive-fonts-recommended` |
| Archivo principal | `PFC/E1/main.tex` |
| Estilo bibliográfico | `IEEEtran` |

Comandos, desde la raíz del repositorio:

```bash
git clone https://github.com/jriveras4-cmyk/ISR401-SGMC-PFC.git
cd ISR401-SGMC-PFC/PFC/E1
latexmk -pdf main.tex
```

`latexmk` ejecuta en orden `pdflatex`, `bibtex`, `pdflatex` y `pdflatex`. Sin `latexmk`, la secuencia equivalente es:

```bash
pdflatex main.tex
bibtex main
pdflatex main.tex
pdflatex main.tex
```

Para comprobar la entrega completa:

```bash
bash scripts/verificar.sh PFC/E1
```
