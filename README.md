# ISR401-SGMC · Sistema de Gestión de Microcréditos

Proyecto Fin de Curso de Ingeniería de Requerimientos (ISR-401), paralelo B, SPA 2026–2027.
Universidad Técnica Estatal de Quevedo · Facultad de Ciencias de la Computación · Carrera de Software.

## Integrantes

| Integrante | Rol | Archivos a su cargo |
| --- | --- | --- |
| RIVERA SUAREZ JONATHAN JAVIER | Líder del equipo, análisis y modelado | `PFC/E1/secciones/01`–`04`, `TA-PFC-02/secciones/12_requisitos_funcionales.tex`, diagrama de casos de uso en `15_casos_uso.tex`, `modelos/`, `figuras/`, integración de los `main.tex` y este README |
| CHAVARRIA CUENCA TAHINY MEL | Elicitación, priorización y casos de uso | `PFC/E1/secciones/05`–`06`, `PFC/E1/instrumentos/`, `TA-PFC-02/secciones/11_ejecucion_elicitacion.tex`, `14_priorizacion_moscow.tex`, casos de uso detallados en `15_casos_uso.tex` |
| ROCHINA ROCHINA FREDDY DAVID | Ética, evidencias, análisis y referencias | `PFC/E1/secciones/07`–`08`, `TA-PFC-02/secciones/10_registro_correcciones.tex`, `13_analisis_requisitos.tex`, `16_declaracion_ia.tex`, `evidencias/MANIFIESTO.md`, `referencias.bib` |

## Índice de carpetas

| Ruta | Contenido |
| --- | --- |
| `TA-PFC-02/main.tex` | **Documento de la entrega 2.** Incluye las secciones de la entrega 1 corregidas (desde `PFC/E1/secciones/`) y las nuevas (desde `TA-PFC-02/secciones/`). |
| `TA-PFC-02/secciones/` | Secciones nuevas de la entrega 2: correcciones, ejecución de la elicitación, requisitos, análisis, MoSCoW, casos de uso y declaración de IA. |
| `TA-PFC-02/evidencias/` | Manifiesto de las evidencias de la entrega 2, cada una trazada a al menos un requisito. |
| `TA-PFC-02/main.pdf` | PDF compilado de la entrega 2. |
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
| Archivo principal | `TA-PFC-02/main.tex` (entrega 2) · `PFC/E1/main.tex` (entrega 1) |
| Estilo bibliográfico | `IEEEtran` |

Comandos, desde la raíz del repositorio:

```bash
git clone https://github.com/jriveras4-cmyk/ISR401-SGMC-PFC.git
cd ISR401-SGMC-PFC/TA-PFC-02
latexmk -pdf main.tex
```

El documento de la entrega 2 lee las secciones de la entrega 1 desde `../PFC/E1/`, por eso se compila dentro del repositorio clonado completo. Para la entrega 1, el mismo comando se ejecuta en `PFC/E1/`.

`latexmk` ejecuta en orden `pdflatex`, `bibtex`, `pdflatex` y `pdflatex`. Sin `latexmk`, la secuencia equivalente es:

```bash
pdflatex main.tex
bibtex main
pdflatex main.tex
pdflatex main.tex
```

Para comprobar la entrega completa:

```bash
bash scripts/verificar.sh TA-PFC-02
bash scripts/verificar.sh PFC/E1
```
