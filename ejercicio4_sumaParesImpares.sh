#!/bin/bash

read -p "Ingrese un número entero positivo: " NUM

if ! [[ "$NUM" =~ ^[0-9]+$ ]]; then
    echo "Error: debe ingresar un número entero positivo"
    exit 1
fi

SUMA_PARES=0
SUMA_IMPARES=0

while (( NUM > 0 )); do
    DIGITO=$(( NUM % 10 ))

    if (( DIGITO % 2 == 0 )); then
        SUMA_PARES=$(( SUMA_PARES + DIGITO ))
    else
        SUMA_IMPARES=$(( SUMA_IMPARES + DIGITO ))
    fi

    NUM=$(( NUM / 10 ))
done

echo "Suma de dígitos pares:   $SUMA_PARES"
echo "Suma de dígitos impares: $SUMA_IMPARES"
