# 📱 Lembretes WhatsApp — Evolution API
## Guia completo para o Ink Agenda

---

## O que é a Evolution API?

A Evolution API é um projeto open source brasileiro que permite enviar e receber mensagens no WhatsApp via API REST, usando seu próprio número — sem precisar pagar por planos de negócio oficiais.

---

## 1. Instalação (via Docker — recomendado)

### Pré-requisitos
- Um servidor VPS (DigitalOcean, Hostinger, Contabo, etc.) com Ubuntu 22.04
- Docker e Docker Compose instalados
- Seu número de WhatsApp disponível para escanear QR Code

### Passo a passo

```bash
# 1. Clone o repositório
git clone https://github.com/EvolutionAPI/evolution-api.git
cd evolution-api

# 2. Copie e edite o arquivo de configuração
cp .env.example .env
nano .env
```

### Variáveis importantes no .env

```env
# Porta da API
SERVER_PORT=8080

# Chave de autenticação (crie uma chave forte)
AUTHENTICATION_API_KEY=sua-chave-secreta-aqui

# Habilitar webhook global (opcional)
WEBHOOK_GLOBAL_ENABLED=true
WEBHOOK_GLOBAL_URL=https://seu-dominio.com/webhook
```

```bash
# 3. Suba o container
docker-compose up -d

# 4. Verifique se está rodando
docker-compose logs -f
```

---

## 2. Criar uma instância e conectar WhatsApp

### Via Swagger (interface visual)
Acesse: `http://seu-servidor:8080/docs`

### Via cURL

```bash
# Criar instância
curl -X POST http://seu-servidor:8080/instance/create \
  -H "apikey: sua-chave-secreta-aqui" \
  -H "Content-Type: application/json" \
  -d '{
    "instanceName": "ink-agenda",
    "qrcode": true
  }'

# Pegar QR Code para escanear
curl http://seu-servidor:8080/instance/connect/ink-agenda \
  -H "apikey: sua-chave-secreta-aqui"
```

Escaneie o QR Code com o WhatsApp do seu número de tatuador.

---

## 3. Enviar mensagem de teste

```bash
curl -X POST http://seu-servidor:8080/message/sendText/ink-agenda \
  -H "apikey: sua-chave-secreta-aqui" \
  -H "Content-Type: application/json" \
  -d '{
    "number": "5511999990000",
    "textMessage": {
      "text": "Olá! Teste do Ink Agenda funcionando ✅"
    }
  }'
```

> **Formato do número:** sempre com código do país + DDD, sem espaços ou traços.
> Ex: `5511987654321`

---

## 4. Configurar lembretes automáticos no Ink Agenda

No app, vá em **Configurações** e preencha:

| Campo | Valor |
|-------|-------|
| URL da Evolution API | `http://seu-servidor:8080` |
| API Key | `sua-chave-secreta-aqui` |
| Nome da instância | `ink-agenda` |

O app vai enviar automaticamente uma mensagem para o cliente **24 horas antes** do agendamento.

---

## 5. Modelo da mensagem enviada

```
Olá, *{nome_cliente}*! 👋

Lembrando que você tem uma sessão de tatuagem amanhã:

📅 *Data:* {data}
⏰ *Horário:* {horario}
🎨 *Estilo:* {estilo}
📍 *Local:* {estudio}

Qualquer dúvida, me chama aqui!
— {nome_tatuador}
```

---

## 6. Como funciona o envio automático

O Ink Agenda verifica diariamente (ao abrir o app) se existe algum agendamento para o dia seguinte que ainda não recebeu lembrete (`reminder_sent = false`).

Se encontrar, envia a mensagem via Evolution API e marca `reminder_sent = true` no Supabase, para não enviar duplicado.

### Fluxo

```
Abre o app
    ↓
Busca agendamentos de amanhã com reminder_sent = false
    ↓
Para cada um: envia WhatsApp via Evolution API
    ↓
Atualiza reminder_sent = true no Supabase
```

---

## 7. Alternativas mais simples (sem servidor)

Se não quiser configurar um servidor, você pode usar:

| Serviço | Custo | Facilidade |
|---------|-------|------------|
| **Twilio WhatsApp** | ~$0,005/msg | ⭐⭐⭐⭐⭐ |
| **Z-API** | R$ 49/mês | ⭐⭐⭐⭐ |
| **WPPConnect Cloud** | Gratuito limitado | ⭐⭐⭐ |

---

## 8. Dicas de segurança

- ✅ Use HTTPS no seu servidor (instale Nginx + Certbot)
- ✅ Não exponha sua `apikey` no código frontend em produção
- ✅ Use variáveis de ambiente ou Supabase Vault para guardar segredos
- ✅ Prefira um número de WhatsApp exclusivo para o estúdio (não o pessoal)
- ⚠️ Números que enviam muitas mensagens em massa podem ser banidos — lembretes 1:1 são seguros

---

## Suporte

- Documentação oficial: https://doc.evolution-api.com
- Comunidade no Discord: https://discord.gg/evolution-api
- GitHub: https://github.com/EvolutionAPI/evolution-api
