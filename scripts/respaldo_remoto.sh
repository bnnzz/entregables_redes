#!/bin/bash
ORIGEN="/datos"
DESTINO_REMOTO="root@192.168.100.20:/respaldos"
LOG="/var/log/proyecto/respaldo_remoto.log"
echo "=== Respaldo remoto: $(date) ===" | tee -a $LOG
ssh root@192.168.100.20 "mkdir -p /respaldos"
rsync -avz --exclude="*.img" --exclude="backups/" $ORIGEN/ $DESTINO_REMOTO/ >> $LOG 2>&1
if [ $? -eq 0 ]; then
    echo "Respaldo remoto exitoso" | tee -a $LOG
    logger -p local0.info "Respaldo remoto completado correctamente"
else
    echo "ERROR en respaldo remoto" | tee -a $LOG
    logger -p local1.error "ERROR: Falló el respaldo remoto"
fi
echo "=== Fin respaldo remoto: $(date) ===" | tee -a $LOG
