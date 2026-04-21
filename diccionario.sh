#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Error: se necesitan al menos 2 parametros"
    exit 1
fi

url=$1
diccionario=$2


if [ ! -f "$diccionario" ]; then
    echo "Error: El archivo $diccionario no existe."
    exit 1
fi

while IFS= read -r palabra; do

    url_buscada="${url}/${palabra}"

    codigo=$(curl -s -o /dev/null -I -w "%{http_code}" "$url_buscada")

    if [ "$codigo" == "200" ]; then
        echo "Encontrado (200): $url_buscada"
    elif [ "$codigo" == "403" ]; then
        echo "Enconttrado(privado) (403): $url_buscada"
    fi

done < "$diccionario"

