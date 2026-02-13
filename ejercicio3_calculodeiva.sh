TASA_IVA=21
TOTAL_NETO=0
TOTAL_IVA=0

while true; do
    read -p "Ingrese monto neto (ENTER para terminar): " MONTO

    [[ -z $MONTO ]] && break

    if ! [[ "$MONTO" =~ ^[0-9]+$ ]]; then
        echo "Dato inválido"
        continue
    fi

    IVA=$(( MONTO * TASA_IVA / 100 ))
    BRUTO=$(( MONTO + IVA ))

    echo "Neto: $MONTO | IVA: $IVA | Bruto: $BRUTO"

    TOTAL_NETO=$(( TOTAL_NETO + MONTO ))
    TOTAL_IVA=$(( TOTAL_IVA + IVA ))
done

echo
echo "Resumen final:"
echo "Total neto:  $TOTAL_NETO"
echo "Total IVA:   $TOTAL_IVA"
echo "Total bruto: $(( TOTAL_NETO + TOTAL_IVA ))"


