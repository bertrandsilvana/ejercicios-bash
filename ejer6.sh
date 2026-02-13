#!bin/bash
IVA_PORC=21
# 1) Pedir directorio
read -p "Ingrese el nombre del directorio para las listas: " DIR

while [[ -z "$DIR" ]]; do
    echo "El nombre no puede estar vacío."
    read -p "Ingrese el nombre del directorio para las listas: " DIR
done

# 2) Si no existe, crearlo e inicializar git
if [[ ! -d "$DIR" ]]; then
    mkdir "$DIR"
    cd "$DIR" || exit 1

    git init > /dev/null 2>&1

    echo "@TODO" > README.md
    git add README.md
    git commit -m "Primer commit" > /dev/null 2>&1
else
    cd "$DIR" || exit 1
fi

# 3) Bucle de listas
while true; do
    read -p "Nombre de la lista (ENTER para terminar): " LISTA

    [[ -z "$LISTA" ]] && break

    ARCHIVO="${LISTA}.txt"
    > "$ARCHIVO"

    hay_productos=false

    # 3b) Bucle de productos
    while true; do
        read -p "Producto (ENTER para finalizar lista): " PRODUCTO
        [[ -z "$PRODUCTO" ]] && break

        # Pedir precio
        while true; do
            read -p "Precio de $PRODUCTO: " PRECIO
            if [[ "$PRECIO" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
                break
            else
                echo "Precio inválido."
            fi
        done

        IVA=$(echo "scale=2; $PRECIO * $IVA_PORC / 100" | bc)

        echo "* [$PRODUCTO] \$ $PRECIO (IVA \$ $IVA)" >> "$ARCHIVO"
        hay_productos=true
    done

    # 3d) Commit solo si no está vacía
    if $hay_productos; then
        git add "$ARCHIVO"
        git commit -m "Lista de compras: $LISTA" > /dev/null 2>&1
        echo "Lista '$LISTA' guardada y versionada."
    else
        rm "$ARCHIVO"
        echo "Lista vacía, no se guardó."
    fi
done

echo "Programa finalizado."
