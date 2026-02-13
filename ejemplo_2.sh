#!/bin/bash
productos=()
limpiar_archivos() {
	rm -f productos.txt ventas_*.txt
	echo "archivos eliminados"
	}
ingresar_productos() {
	while true; do
	read -p "Ingrese el nombre del producto (enter para terminar) " nombre
	[[ -z "$nombre" ]] && break 
	productos+=("$nombre")
	echo "$nombre ">> productos.txt
        done
 }
ingresar_ventas_productos() {
	if [[ ${#productos[@]} -eq 0 ]]; then
        echo " no hay productos cargados" 
        return
	fi
	for i in "${!productos[@]}"; do
		prod="${productos[$i]}"
		archivo="ventas_$((i+1)).txt"
		echo "cargando ventas para $prod"
		:> "$archivo"
		while true; do
		read -p "Ingrese una venta ( enter para terminar)" vta
		[[ -z "$vta" ]] && break
		echo "$vta" >>"$archivo"
		done
		echo "ventas guardadas en el archivo"
	done		
}
calcular_total_con_iva() {
	if [[ ${#productos[@]} -eq 0 ]]; then
		echo "no hay productos cargados"
		return 
	fi
	echo "productos disponibles"
	for i in "${!productos[@]}"; do
		echo "$((i+1)).${productos[$i]}"
	done
	read -p "Seleccione el numero de producto" num
	indice=$((num-1))
	
	prod="${productos[$indice]}"
        archivo=ventas_$((indice+1)).txt
	total_bruto=0
	while read -r vta; do
		total_bruto=$((total_bruto+vta))
	done < "$archivo"	
	iva=$((total_bruto*21/100))
	total_final=$((total_bruto+iva))
        echo "producto: $prod"	 
	 echo "total_bruto: $total_bruto"
	 echo "iva(21%): $iva"
         echo "Total final: $total_final"
}
limpiar_archivos
ingresar_productos
ingresar_ventas_productos
calcular_total_con_iva			
