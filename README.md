# Ink Agenda - Guia de Deploy e Configuração

Este projeto é um aplicativo de agendamento para tatuadores que utiliza **Supabase** para o banco de dados e **Evolution API** para notificações via WhatsApp.

## 1. Configuração do Supabase (Obrigatório)

Para que o aplicativo funcione, você precisa configurar o banco de dados:

1. Acesse o [Supabase Dashboard](https://supabase.com/dashboard).
2. Crie um novo projeto ou selecione um existente.
3. No menu lateral, clique em **SQL Editor**.
4. Clique em **New Query**.
5. Abra o arquivo `schema.sql` que está nesta pasta, copie todo o conteúdo e cole no editor do Supabase.
6. Clique em **Run**. Isso criará as tabelas `clients`, `appointments` e `settings`.

## 2. Deploy no Vercel

1. Instale a [Vercel CLI](https://vercel.com/download) ou conecte seu repositório GitHub ao Vercel.
2. Se estiver usando a CLI, basta rodar `vercel` na pasta do projeto.
3. Se estiver usando o GitHub, faça o upload destes arquivos e o Vercel detectará automaticamente como um site estático.

## 3. Resolvendo o problema de "Nada Acontecer"

Se após colocar a URL e a Anon Key o sistema não carregar:

### A. Verifique o CORS no Supabase
1. No Supabase, vá em **Settings** > **API**.
2. Procure por **CORS Allow List**.
3. Adicione a URL do seu site no Vercel (ex: `https://seu-app.vercel.app`) e também `*` (asterisco) para testes iniciais se preferir.

### B. Verifique as Tabelas
Certifique-se de que o passo 1 (SQL Editor) foi executado com sucesso. O app tenta ler a tabela `settings` assim que você conecta. Se ela não existir, ele dará erro.

## 4. Integração WhatsApp (Evolution API)
As configurações da Evolution API podem ser feitas diretamente na aba de **Configurações** dentro do aplicativo após ele estar logado com o Supabase.

---
Desenvolvido para Ink Agenda.
