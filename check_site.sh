#!/bin/bash

# Configurações
URL="http://localhost"
WEBHOOK_URL="https://discord.com/api/webhooks/1405118286269517925/8MTZw2py0AmPfD7nS-HFQZmKWGUjZn9C8eLvkSGTpjH0XqsWVsPIVBI_oEEBVYJ8VO5q"
LOG_FILE="/var/log/meu_script.log"
TIMESTAMP=$(/usr/bin/date '+%Y-%m-%d %H:%M:%S')

# Verifica o status do site
HTTP_STATUS=$(/usr/bin/curl -s -o /dev/null -w "%{http_code}" "$URL")
NGINX_STATUS=$(/bin/systemctl is-active nginx)

# Se o Nginx não estiver ativo
if [ "$NGINX_STATUS" != "active" ]; then
    MESSAGE="🚨 [$TIMESTAMP] NGINX está PARADO! Reiniciando serviço..."

    echo "$MESSAGE" >> "$LOG_FILE"
    echo "Tentando reiniciar o Nginx..." >> "$LOG_FILE"

    # Tenta reiniciar o nginx e salva saída no log
     /bin/systemctl restart nginx >> "$LOG_FILE" 2>&1

    echo "Reinício do Nginx executado." >> "$LOG_FILE"

    # Envia alerta para o Discord após reiniciar
    /usr/bin/curl -H "Content-Type: application/json" \
     -X POST \
     -d "{\"content\": \"$MESSAGE\"}" \
     "$WEBHOOK_URL" >> "$LOG_FILE" 2>&1

    exit 0
fi

# Se o status HTTP for diferente de 200
if [ "$HTTP_STATUS" -ne 200 ]; then
    MESSAGE="⚠️ [$TIMESTAMP] O site $URL está fora do ar! Status HTTP: $HTTP_STATUS"

    echo "$MESSAGE" >> "$LOG_FILE"

    /usr/bin/curl -H "Content-Type: application/json" \
         -X POST \
         -d "{\"content\": \"$MESSAGE\"}" \
         "$WEBHOOK_URL" >> "$LOG_FILE" 2>&1
else
    echo "[$TIMESTAMP] OK - Site $URL está no ar. Status: $HTTP_STATUS" >> "$LOG_FILE"
fi

