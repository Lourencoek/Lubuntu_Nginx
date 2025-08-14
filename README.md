# 🖥️ Projeto de Monitoramento NGINX + Webhook Discord + HTML

Este projeto configura uma VM com NGINX, um site HTML e um script Bash que verifica se o servidor está no ar. Caso o site ou o NGINX pare, um alerta é enviado automaticamente via Webhook do Discord.

---

## ✅ 1. Configuração da Máquina Virtual

1. **Baixe a ISO do Lubuntu**:
   - Acesse: https://cdimage.ubuntu.com/lubuntu/releases/
   - Escolha uma versão LTS (ex: 22.04)
   - Baixe o arquivo `.iso`

2. **Crie uma VM no VirtualBox**:
   - Sistema: Linux / Ubuntu (64-bit)
   - RAM: Pelo menos 1024MB
   - Disco: 10GB ou mais
   - Monte a ISO e instale o sistema normalmente

---

## ✅ 2. Instalação do NGINX

Com a VM já iniciada:

```bash
sudo apt update
sudo apt install nginx -y

Verifique se o NGINX está ativo:

sudo systemctl status nginx

Se estiver funcionando, aparecerá algo como active (running).
✅ 3. Subindo um site HTML

    Vá até a pasta padrão do NGINX:

cd /var/www/html

    Crie sua HTML ou altere:

sudo nano index.html

    Salve com CTRL+O, Enter, depois CTRL+X.

    Acesse pelo navegador da sua máquina anfitriã:

http://localhost

💡 Dica: Você pode descobrir o IP da sua VM com:

ip a

Geralmente aparece como enp0s3: → e logo abaixo inet 192.168... (esse é o IP). Use ele no navegador, por exemplo:

http://192.168.0.102

✅ 4. Verificando se o NGINX está ativo

Para verificar manualmente:

sudo systemctl status nginx

Para iniciar:

sudo systemctl start nginx

Para parar:

sudo systemctl stop nginx

✅ 5. Script de Monitoramento com Webhook

O script check_site.sh faz:

    Verificação se o site está online (curl)

    Verificação se o serviço NGINX está ativo

    Envio de alerta para Discord via Webhook se estiver fora do ar

    Reinício automático do NGINX se ele parar

    Registro de logs em /var/log/meu_script.log

Exemplo de uso:

    Crie o arquivo:

nano ~/check_site.sh

    Cole o conteúdo do script Bash.

    Torne executável:

chmod +x ~/check_site.sh

    Teste manualmente:

./check_site.sh

    Verifique os logs:

sudo tail -f /var/log/meu_script.log

✅ 6. Executar o script a cada 1 minuto com cron

    Edite o crontab do root:

sudo crontab -e

    Adicione esta linha no final (ajuste o caminho):

* * * * * /home/seu_usuario/check_site.sh

    Salve e aguarde: o script será executado todo minuto.

💡 Importante: os asteriscos (* * * * *) indicam que o script será executado a cada minuto. Essa é a sintaxe do cron para intervalos de tempo.
O caminho após os asteriscos deve apontar para o script correto, que precisa estar com permissão de execução (chmod +x).
✅ 7. Exemplo de Webhook do Discord

No seu script, use:

WEBHOOK_URL="https://discord.com/api/webhooks/SEU_TOKEN"

Quando o serviço estiver fora do ar, a mensagem será enviada ao seu canal.

📦 Requisitos

Lubuntu (ou outra distro Ubuntu-based)

NGINX

Git

curl

Conta no Discord com um Webhook configurado

Acesso root para usar cron e reiniciar o NGINX

🧪 Testes

✅ Parando o NGINX manualmente: sudo systemctl stop nginx

✅ O script detecta a parada e tenta reiniciar

✅ Mensagem enviada no Discord

✅ Logs registrados em /var/log/meu_script.log

✅ Site HTML acessível pelo navegador

✍️ Autor

Projeto desenvolvido por Paulo Henrique Lourenço para fins de aprendizado, automação e monitoramento básico de servidores web.

