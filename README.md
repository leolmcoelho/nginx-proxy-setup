# 🌐 Nginx Domain Configuration Script

[![Shell Script](https://img.shields.io/badge/Shell-Script-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white)](https://www.gnu.org/software/bash/)
[![Nginx](https://img.shields.io/badge/nginx-%23009639.svg?style=for-the-badge&logo=nginx&logoColor=white)](https://nginx.org/)
[![Let's Encrypt](https://img.shields.io/badge/Let's%20Encrypt-003A70?style=for-the-badge&logo=letsencrypt&logoColor=white)](https://letsencrypt.org/)

Um script automatizado para configurar proxy reverso no Nginx com SSL automático via Let's Encrypt.

*An automated script to configure Nginx reverse proxy with automatic SSL via Let's Encrypt.*

---

## 🇧🇷 Português

### 📋 Descrição

Este script automatiza completamente a configuração de um novo domínio no Nginx, incluindo:

- ✅ Configuração de proxy reverso
- ✅ Configuração automática de SSL via Certbot/Let's Encrypt
- ✅ Redirecionamento automático HTTP → HTTPS
- ✅ Validação de entrada de dados
- ✅ Verificação de dependências

### 🚀 Funcionalidades

- **Configuração Interativa**: Interface amigável com valores padrão
- **Validação de Dados**: Verificação de IP e porta válidos
- **SSL Automático**: Configuração automática de certificados SSL
- **Proxy Reverso**: Redirecionamento para aplicação backend
- **Headers de Proxy**: Configuração adequada de headers HTTP

### 📦 Pré-requisitos

- **Sistema Operacional**: Linux (Ubuntu/Debian recomendado)
- **Privilégios**: Acesso sudo
- **Software**: Nginx instalado
- **DNS**: Domínio apontando para o servidor

### 🛠️ Instalação

1. **Clone ou baixe o script:**

   ```bash
   wget https://raw.githubusercontent.com/leolmcoelho/nginx-proxy-setup/main/add_domain_nginx.sh
   # ou
   curl -O https://raw.githubusercontent.com/leolmcoelho/nginx-proxy-setup/main/add_domain_nginx.sh
   ```

2. **Torne o script executável:**

   ```bash
   chmod +x add_domain_nginx.sh
   ```

### 🎯 Uso

Execute o script com privilégios de administrador:

```bash
sudo ./add_domain_nginx.sh
```

O script solicitará as seguintes informações:

| Campo | Descrição | Padrão | Exemplo |
|-------|-----------|---------|---------|
| **Domínio** | Nome do domínio a configurar | - | `meusite.com` |
| **Porta Nginx** | Porta que o Nginx escutará | `80` | `80`, `8080` |
| **IP Backend** | IP da aplicação backend | `127.0.0.1` | `192.168.1.100` |
| **Porta Backend** | Porta da aplicação backend | `5000` | `3000`, `8000` |

### 📁 Estrutura de Arquivos Criados

```text
/etc/nginx/
├── sites-available/
│   └── meudominio.com          # Configuração do site
└── sites-enabled/
    └── meudominio.com          # Link simbólico (site ativo)
```

### 🔧 Exemplo de Configuração Gerada

```nginx
server {
    listen 80;
    server_name meusite.com www.meusite.com;

    location / {
        proxy_pass http://127.0.0.1:5000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
```

### 🔒 Configuração SSL

O script configura automaticamente:

- Certificados SSL via Let's Encrypt
- Redirecionamento HTTP → HTTPS
- Renovação automática de certificados

### ⚠️ Observações Importantes

1. **Email para SSL**: Edite o script e substitua `seu-email@dominio.com` pelo seu email real
2. **Firewall**: Certifique-se de que as portas 80 e 443 estão abertas
3. **DNS**: O domínio deve estar apontando para o IP do servidor antes da execução

### 🐛 Solução de Problemas

#### Erro: "Nginx não está instalado"

```bash
sudo apt update && sudo apt install nginx
```

#### Erro de certificado SSL

- Verifique se o domínio está acessível externamente
- Confirme que as portas 80 e 443 estão abertas

#### Erro de permissão

- Execute o script com `sudo`

### 📝 Arquivos de Log

- **Nginx**: `/var/log/nginx/access.log` e `/var/log/nginx/error.log`
- **Certbot**: `/var/log/letsencrypt/letsencrypt.log`

---

## 🇺🇸 English

### 📋 Description

This script completely automates the configuration of a new domain in Nginx, including:

- ✅ Reverse proxy configuration
- ✅ Automatic SSL configuration via Certbot/Let's Encrypt
- ✅ Automatic HTTP → HTTPS redirection
- ✅ Input data validation
- ✅ Dependency checking

### 🚀 Features

- **Interactive Configuration**: User-friendly interface with default values
- **Data Validation**: Valid IP and port verification
- **Automatic SSL**: Automatic SSL certificate configuration
- **Reverse Proxy**: Redirection to backend application
- **Proxy Headers**: Proper HTTP headers configuration

### 📦 Prerequisites

- **Operating System**: Linux (Ubuntu/Debian recommended)
- **Privileges**: Sudo access
- **Software**: Nginx installed
- **DNS**: Domain pointing to the server

### 🛠️ Installation

1. **Clone or download the script:**

   ```bash
   wget https://raw.githubusercontent.com/leolmcoelho/nginx-proxy-setup/main/add_domain_nginx.sh
   # or
   curl -O https://raw.githubusercontent.com/leolmcoelho/nginx-proxy-setup/main/add_domain_nginx.sh
   ```

2. **Make the script executable:**

   ```bash
   chmod +x add_domain_nginx.sh
   ```

### 🎯 Usage

Run the script with administrator privileges:

```bash
sudo ./add_domain_nginx.sh
```

The script will request the following information:

| Field | Description | Default | Example |
|-------|-------------|---------|---------|
| **Domain** | Domain name to configure | - | `mysite.com` |
| **Nginx Port** | Port that Nginx will listen on | `80` | `80`, `8080` |
| **Backend IP** | Backend application IP | `127.0.0.1` | `192.168.1.100` |
| **Backend Port** | Backend application port | `5000` | `3000`, `8000` |

### 📁 Created File Structure

```text
/etc/nginx/
├── sites-available/
│   └── mydomain.com           # Site configuration
└── sites-enabled/
    └── mydomain.com           # Symbolic link (active site)
```

### 🔧 Generated Configuration Example

```nginx
server {
    listen 80;
    server_name mysite.com www.mysite.com;

    location / {
        proxy_pass http://127.0.0.1:5000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
```

### 🔒 SSL Configuration

The script automatically configures:

- SSL certificates via Let's Encrypt
- HTTP → HTTPS redirection
- Automatic certificate renewal

### ⚠️ Important Notes

1. **SSL Email**: Edit the script and replace `your-email@domain.com` with your real email
2. **Firewall**: Make sure ports 80 and 443 are open
3. **DNS**: The domain must be pointing to the server IP before execution

### 🐛 Troubleshooting

#### Error: "Nginx is not installed"

```bash
sudo apt update && sudo apt install nginx
```

#### SSL certificate error

- Check if the domain is accessible externally
- Confirm that ports 80 and 443 are open

#### Permission error

- Run the script with `sudo`

### 📝 Log Files

- **Nginx**: `/var/log/nginx/access.log` and `/var/log/nginx/error.log`
- **Certbot**: `/var/log/letsencrypt/letsencrypt.log`

---

## 🤝 Contribuição / Contributing

Contribuições são bem-vindas! Por favor, abra uma issue ou envie um pull request.

*Contributions are welcome! Please open an issue or submit a pull request.*

## 📄 Licença / License

Este projeto está sob a licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.

*This project is under the MIT License. See the [LICENSE](LICENSE) file for more details.*

---

**⭐ Se este script foi útil, considere dar uma estrela ao repositório!**

**⭐ If this script was helpful, consider giving a star to the repository!**

