#!/bin/bash
LOG="/var/log/proyecto/monitoreo.log"
FECHA=$(date '+%Y-%m-%d %H:%M:%S')
echo "=== Reporte de monitoreo: $FECHA ===" >> $LOG
echo "--- Recursos del sistema ---" >> $LOG
free -h >> $LOG
echo "Carga del sistema: $(cat /proc/loadavg)" >> $LOG
echo "--- Espacio en disco ---" >> $LOG
df -h /datos >> $LOG
echo "--- Usuarios activos ---" >> $LOG
who >> $LOG 2>/dev/null || echo "Sin sesiones activas" >> $LOG
echo "--- Top 5 procesos por memoria ---" >> $LOG
ps aux --sort=-%mem | head -6 >> $LOG
echo "--- Uso por usuario en /mnt/disco_extra ---" >> $LOG
du -sh /mnt/disco_extra/*/ 2>/dev/null >> $LOG
logger -p local0.info "Monitoreo ejecutado correctamente"
echo "==========================================" >> $LOG
