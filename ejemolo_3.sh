#/bin/bash 
empleados=()

limpiar_archivos() {
	rm -f empleados.txt horas_*.txt
	echo "archivos eliminados"
	}
agregar_empleados() {
	while true; do
	read -p "Ingresar el nombre del empleado (enter para terminar)" nombre
	[[ -z "$nombre" ]] && break 
	empleados+=("$nombre")
	echo "$nombre" >> empleados.txt 
	done
        echo "empleado agregado" 
	}
ingreso_de_horas_trabajadas() {
	if [[ ${#empleados[@]} -eq 0 ]]; then
	echo "no hay empleados cargados "
	return
	fi

	for i in "${!empleados[@]}"; do
	emp="${empleados[$i]}"
	archivo="horas_$(($i+1)).txt"
	echo " Cargando horas para $emp"
	:> "$archivo"

		while true; do
		read -p "Ingresar las horas del empleado (enter para terminar)" horas
		[[ -z "$horas" ]] && break
		echo "$horas" >> "$archivo"
		done
        done
}
calcular_totales() {
	if [[ ${#empleados[@]} -eq 0 ]]; then
	echo "no hay empleados cargados "
	return
	fi

	for i in "${!empleados[@]}"; do
	emp="${empleados[$i]}"
	archivo="horas_$(($i+1)).txt"
	total=0
	minimo=1000

		while read -r hora; do
		total=$((total + hora))
		((hora < minimo)) && minimo="$hora"
		done < "$archivo"
	echo "empleado $emp: total=$total (minimo=$minimo)"

	done
}

limpiar_archivos
agregar_empleados
ingreso_de_horas_trabajadas
calcular_totales

