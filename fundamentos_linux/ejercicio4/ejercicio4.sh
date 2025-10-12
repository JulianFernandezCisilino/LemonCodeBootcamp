#!/bin/bash

set -e

WORD=$1

if [ $# -ne 1 ]; then
    echo "Debe ingresar una palabra a buscar"
    exit 1
fi

URL="https://www.lipsum.com/"

echo "La palabra a buscar es: $WORD"
echo "Obteniendo texto sobre el cual buscar de la url: $URL"

RESPONSE=$(curl -s $URL)

COUNT=$(echo "$RESPONSE" | grep -o -i "$WORD" | wc -l)

if [ $COUNT -gt 0 ]; then
    echo "La palabra \"$WORD\" aparece $COUNT veces"
    FIRST_LINE=$(echo "$RESPONSE" | grep -n -i "$WORD" | head -n 1 | cut -d: -f1)
    echo "Aparece por primera vez en la linea $FIRST_LINE"
else
    echo "No se ha encontrado la palabra \"$WORD\""
fi