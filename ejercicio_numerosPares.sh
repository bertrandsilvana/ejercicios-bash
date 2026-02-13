#!/bin/bash
archivo="pares.txt"
> "$archivo"

pedir_numero() {
while true; do	
	read -p "Ingrese un numero (enter para terminar)" numero
	[[ -z $numero ]] && break
	if ! [[ "$numero" =~ ^-?[0-9]+$ ]]; then
	echo "dato invalido"
	continue
	fi
	procesar_numero "$numero"
done
}
procesar_numero () {
	local numero=$1
	if (( numero % 2 == 0 )); then
	echo "$numero es par"
	echo "$numero" >> "$archivo"
	else
	echo "el numero no es par"
	fi
}
mostrar_archivo() {
	echo "numeros pares ingresados"
	cat "$archivo"
}

pedir_numero
procesar_numero
mostrar_archivo


