#!/usr/bin/env bash
# Revisa la entrega antes de subirla. Uso (desde la raiz del repo):
#   bash scripts/verificar.sh PFC/E1
# Termina con error si encuentra algo que la rubrica penaliza.
set -u
DIR="${1:-PFC/E1}"
FALLOS=0
falla(){ echo "ERROR: $*"; FALLOS=$((FALLOS+1)); }
aviso(){ echo "AVISO: $*"; }

[ -f "$DIR/main.tex" ] || { echo "ERROR: no existe $DIR/main.tex"; exit 1; }

echo "== 1. Cada archivo de secciones/ esta incluido en main.tex"
for f in "$DIR"/secciones/*.tex; do
  [ -e "$f" ] || continue
  n=$(basename "$f" .tex)
  grep -Eq "^[^%]*\\\\(input|include)\{secciones/$n(\.tex)?\}" "$DIR/main.tex" \
    || falla "secciones/$n.tex no esta incluido en main.tex (no apareceria en el PDF)"
done

echo "== 2. Restos de plantilla o marcas sin completar"
PATRON='PENDIENTE|\[Pendiente|\\pendiente|TODO|XXX|\[completar|Sustituir el bloque|Lorem ipsum|Claro, aqu|Como modelo de lenguaje'
if grep -rnIE "$PATRON" README.md "$DIR" --include='*.tex' --include='*.md' --include='*.bib' --include='*.csv' 2>/dev/null; then
  falla "hay marcas de plantilla o texto sin completar (lineas arriba)"
fi

echo "== 3. Datos personales fuera del repositorio"
if [ -d "$DIR/evidencias" ]; then
  find "$DIR/evidencias" -type f ! -name '*.md' ! -name '*.csv' ! -name '.gitkeep' | grep . \
       && aviso "hay archivos (PDF, imagen u otros) en evidencias/: revise que no muestren nombres, firmas, cedulas ni rostros (norma 7)"
fi

echo "== 4. Compilacion"
( cd "$DIR" && latexmk -pdf -interaction=nonstopmode main.tex >/dev/null 2>&1 ) \
  || falla "main.tex no compila; revise $DIR/main.log"
if [ -f "$DIR/main.log" ]; then
  grep -E "Citation .* undefined|Reference .* undefined" "$DIR/main.log" && falla "hay citas o referencias sin resolver (saldrian ?? en el PDF)"
  grep -q "Overfull \\\\hbox" "$DIR/main.log" && aviso "hay desbordes (Overfull hbox) en: $(grep -c 'Overfull \\hbox' "$DIR/main.log") lugares"
fi
if [ -f "$DIR/main.pdf" ] && command -v pdftotext >/dev/null; then
  pdftotext "$DIR/main.pdf" - | grep -nE '\?\?|\[Pendiente' && falla "el PDF contiene ?? o [Pendiente"
  echo "Paginas del PDF: $(pdfinfo "$DIR/main.pdf" 2>/dev/null | awk '/^Pages/{print $2}')"
fi

echo "== 5. Referencias citadas"
for k in $(grep -oE '^@[a-zA-Z]+\{[^,]+' "$DIR/referencias.bib" | sed 's/.*{//'); do
  grep -rqE "\\\\cite[a-z]*\{[^}]*\b$k\b" "$DIR"/secciones "$DIR/main.tex" || aviso "la referencia '$k' no se cita en el texto (citela donde la use o quitela)"
done

echo
if [ "$FALLOS" -eq 0 ]; then echo "OK: sin errores."; else echo "$FALLOS error(es). Corrijalos antes de entregar."; exit 1; fi
