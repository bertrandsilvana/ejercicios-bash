#!/bin/bash
numeros=()
pedir_numeros_usuario() {
	while true; do
		read -p "ingrese el numero entero (enter para terminar)" numero
		[[ -z $numero ]] && break
		if ! [[ "$numero" =~ ^-?[0-9]+$ ]]; then
		
		echo "dato invalido"
		
		fi
		numeros+=($numero)
	done
	echo "numeros ingresados"
}
calcular_promedio() {
	local numeros=("$@")
	local total=0
	if [[ ${#numeros[@]} -eq 0 ]]; then
	echo "0"
	return
	fi
	
	for i in "${numeros[@]}"; do

	total=$(( total + i ))
	done

	local cantidad=${#numeros[@]}
	local promedio=$((total/cantidad))
	echo " el promedio es : $promedio"
} 
calcular_residuo(){
	
	local numeros=("$@")
	
	local total=0
	for i in "${numeros[@]}"; do
	
	total=$(( total +  i ))
	done
	
	local cantidad=${#numeros[@]}
	local residuo=$((total%cantidad))
	echo " el residuo es : $residuo"
}

pedir_numeros_usuario
calcular_promedio "${numeros[@]}"
calcular_residuo  "${numeros[@]}"
	 







