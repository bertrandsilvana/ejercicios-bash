#!/bin/bash
alumnos=()
#funciones
limpiar_archivos(){
	rm -f alumnos.txt notas_*.txt
	echo "Archivos eliminados"
}
agregar_alumnos(){
	read -p "ingrese el nombre del alumno (enter para terminar):" nombre
	[[ -z "$nombre" ]] && return 
	alumnos+=("$nombre")
	echo $nombre >>alumnos.txt
	echo "alumno agregado"
}
ingreso_de_notas(){
	if [[ ${#alumnos[@]} -eq 0 ]]; then
	echo " No hay alumnos cargados"
	return
	fi
	for i in "${!alumnos[@]}"; do
		    alum="${alumnos[$i]}"
		    archivo=notas_$((i+1)).txt
		    echo "cargando notas para $alum"
		    :>"$archivo"
		    while true; do
			    read -p "ingrese las notas del alumno (enter para terminar) " nota
			    [[ -z "$nota" ]] && break
			    echo "$nota">>"$archivo"
	    	    done
         done

} 
calculo_promedio(){
	 if [[ ${#alumnos[@]} -eq 0 ]]; then
		  echo " No hay alumnos cargados"
		  return
	 fi
	   for i in "${!alumnos[@]}"; do
		alum="${alumnos[$i]}
	       	archivo="notas_$((i+1)).txt
		total=0
		contador=0
		while read -r nota; do
			total=$((total + nota))
		        contador=$((contador + 1))
	                done < "$archivo"

		        echo "Alumno: $alum"

			 if (( contador == 0 )); then									               echo "Sin notas cargadas"
																               else
														                   echo "Total de notas: $total"
	 													               echo "Promedio: $(( total / contador ))"
														               fi

														               echo "------------------------"
														           done
}

limpiar_archivos
agregar_alumnos
ingreso_de_notas
calculo_promedio


