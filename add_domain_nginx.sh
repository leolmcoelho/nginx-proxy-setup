#!/bin/bash
set -e

command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Função para pedir entrada obrigatória com default
read_required() {
    local PROMPT="$1"
    local DEFAULT="$2"
    local VAR
    while true; do
        if [ -n "$DEFAULT" ]; then
            read -p "$PROMPT [$DEFAULT]: " VAR
            VAR="${VAR:-$DEFAULT}"
        else
            read -p "$PROMPT: " VAR
        fi
        if [ -n "$VAR" ]; then
            echo "$VAR"
            return
        else
            echo "❌ Valor não pode ser vazio. Tente novamente."
        fi
    done
}

# Função para ler IP válido
read_ip() {
    local DEFAULT="$1"
    local VAR
    while true; do
        read -p "Digite o IP do backend [$DEFAULT]: " VAR
        VAR="${VAR:-$DEFAULT}"
        if [[ "$VAR" =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
            echo "$VAR"
            return
        else
            echo "❌ IP inválido. Tente novamente."
        fi
    done
}

# Função para ler porta válida
read_port() {
    local DEFAULT="$1"
    local VAR
    while true; do
        read -p "Digite a porta do backend [$DEFAULT]: " VAR
        VAR="${VAR:-$DEFAULT}"
        if [[ "$VAR" =~ ^[0-9]+$ ]] && [ "$VAR" -ge 1 ] && [ "$VAR" -le 65535 ]; then
            echo "$VAR"
            return
        else
            echo "❌ Porta inválida. Tente novamente."
        fi
    done
}

# Verificações iniciais
if ! command_exists nginx; then
    echo "Nginx não está instalado. Abortando."
    exit 1
fi

if ! command_exists certbot; then
    echo "Certbot não encontrado. Instalando..."
    sudo apt update
    sudo apt install -y certbot python3-certbot-nginx
fi

# Perguntas ao usuário
DOMAIN=$(read_required "Digite o domínio (ex: exemplo.com)")
NGINX_PORT=$(read_required "Digite a porta que o Nginx deve escutar" "80")
BACKEND_IP=$(read_ip "127.0.0.1")
BACKEND_PORT=$(read_port "5000")
BACKEND="http://$BACKEND_IP:$BACKEND_PORT"

# Caminho do arquivo de configuração
CONF_FILE="/etc/nginx/sites-available/$DOMAIN"

# Cria arquivo de configuração
sudo tee "$CONF_FILE" > /dev/null <<EOL
server {
    listen $NGINX_PORT;
    server_name $DOMAIN www.$DOMAIN;

    location / {
        proxy_pass $BACKEND;
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;
    }
}
EOL

# Ativa o site
sudo ln -sf "$CONF_FILE" "/etc/nginx/sites-enabled/$DOMAIN"

# Testa e recarrega Nginx
sudo nginx -t && sudo systemctl reload nginx
echo "✅ Proxy reverso para $DOMAIN configurado na porta $NGINX_PORT apontando para $BACKEND"

# Configura SSL com Certbot
echo "Configurando SSL via Certbot..."
sudo certbot --nginx -d $DOMAIN -d www.$DOMAIN --redirect --non-interactive --agree-tos -m seu-email@dominio.com
echo "✅ SSL configurado para $DOMAIN com redirecionamento HTTP->HTTPS"

echo "Pronto!"
