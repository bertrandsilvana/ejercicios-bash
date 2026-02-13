
#!/bin/bash

# ===== 1. Preparación =====

DIR="$HOME/afluencia"
FECHA=$(date +%Y-%m-%d)
ARCHIVO="aforo_$FECHA.txt"

# Crear directorio si no existe
mkdir -p "$DIR"
cd "$DIR" || exit 1

# Inicializar git si no existe
if [[ ! -d .git ]]; then
    git init
fi

# ===== 2. Estado inicial =====

if [[ ! -f "$ARCHIVO" ]]; then
    echo 0 > "$ARCHIVO"
    aforo=0
else
    aforo=$(tail -n 1 "$ARCHIVO")
fi

echo "Aforo inicial: $aforo"

# ===== 3. Ciclo principal =====

while true; do
    read -p "Cantidad de alumnos que ingresan (+) o egresan (-): " cambio

    # Enter vacío  salir
    [[ -z "$cambio" ]] && break

    # Validar número entero
    if ! [[ "$cambio" =~ ^-?[0-9]+$ ]]; then
        echo "Ingrese un número válido"
        continue
    fi

    nuevo=$((aforo + cambio))

    # No permitir aforo negativo
    if (( nuevo < 0 )); then
        echo "No pueden salir más alumnos de los que hay"
        continue
    fi

    aforo=$nuevo

    echo "$cambio" >> "$ARCHIVO"
    echo "$aforo" >> "$ARCHIVO"

    echo "Cantidad de alumnos dentro del instituto: $aforo"
done

# ===== 4. Commit =====

git add "$ARCHIVO"
git commit -m "Archivo de aforo del día $FECHA"

echo "Registro guardado"
