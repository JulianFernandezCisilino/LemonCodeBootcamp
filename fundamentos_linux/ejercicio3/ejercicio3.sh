#!/bin/bash

set -e

file_text=${1:-Me encanta la bash!!!}

dummy_dir="foo/dummy"
empty_dir="foo/empty"

echo "Validando existencia de directorios: $dummy_dir y $empty_dir"

if [[ -d "$dummy_dir" && -d "$empty_dir" ]]; then
    echo "  - Los directorios indicados ya existen."
else
    echo "  - Los directorios no existen, creando.."
    mkdir -p "$dummy_dir" "$empty_dir"
fi

echo "Creando file1.txt con el contenido indicado.."
echo "$file_text" > "$dummy_dir/file1.txt"

echo "Creando file2.txt"
touch "$dummy_dir/file2.txt"

echo "Volcando contenido de file1 a file2"
cat "$dummy_dir/file1.txt" > "$dummy_dir/file2.txt"

echo "Moviendo file2 al directorio $empty_dir"
mv "$dummy_dir/file2.txt" "$empty_dir/file2.txt"