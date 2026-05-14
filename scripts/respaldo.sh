#!/bin/bash
FECHA=$(date +%Y%m%d_%H%M%S)
ORIGEN="/datos"
DESTINO="/datos/backups"
ARCHIVO="respaldo_$FECHA.tar.gz"
LOG="/var/log/proyecto/respaldo.log"
echo "=== Inicio de respaldo: $(date) ===" | tee -a $LOG
logger -p local0.info "Iniciando respaldo del sistema"
tar -czf $DESTINO/$ARCHIVO --exclude=$DESTINO --exclude=/datos/disco_extra.img $ORIGEN 2>>$LOG
if [ $? -eq 0 ]; then
    TAMAÑO=$(du -sh $DESTINO/$ARCHIVO | cut -f1)
    echo "Respaldo exitoso: $ARCHIVO ($TAMAÑO)" | tee -a $LOG
    logger -p local0.info "Respaldo completado: $ARCHIVO"
else
    echo "ERROR: Falló el respaldo" | tee -a $LOG
    logger -p local1.error "ERROR: Falló el respaldo del sistema"
fi
find $DESTINO -name "respaldo_*.tar.gz" -mtime +7 -delete
echo "=== Fin de respaldo: $(date) ===" | tee -a $LOG
