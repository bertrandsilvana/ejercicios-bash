#!/bin/bash

read -p "Ingrese un número entero positivo mayor que 1: " NUM

# Validación
if ! [[ "$NUM" =~ ^[0-9]+$ ]] || (( NUM <= 1 )); then
    echo "Entrada inválida. Debe ser un entero mayor que 1."
    exit 1
fi

# Archivo para factores
ARCHIVO="factores_primos.txt"
> "$ARCHIVO"   # lo vaciamos

DIVISOR=2
COPIA_NUM=$NUM
CANT_FACTORES=0

while (( NUM > 1 )); do
    if (( NUM % DIVISOR == 0 )); then
        echo "$DIVISOR" >> "$ARCHIVO"
        NUM=$(( NUM / DIVISOR ))
        CANT_FACTORES=$(( CANT_FACTORES + 1 ))
    else
        DIVISOR=$(( DIVISOR + 1 ))
    fi
done

if (( CANT_FACTORES == 1 )); then
    echo "El número $COPIA_NUM es primo."
else
    echo "El número $COPIA_NUM no es primo."
    echo "Factores primos:"
    cat "$ARCHIVO"
fi
