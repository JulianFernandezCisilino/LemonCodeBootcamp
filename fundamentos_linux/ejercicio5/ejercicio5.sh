#!/bin/bash

set -e

URL=$1
WORD=$2

if [ $# -eq 0 ]; then
    echo "Debe ingresar los parametros: 'url' y 'palabra a buscar'"
    exit 1
elif [ $# -gt 2 ]; then
    echo "Se necesitan unicamente dos parametros para ejecutar este script"
    exit 1
fi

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