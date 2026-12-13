---
title: Gerenciamento de Arquivos
---

O menu lateral esquerdo (ícone de Menu) oferece opções de arquivo e área de
transferência:

## 1. Opções de Arquivo

-   **Novo**: Limpa a cena atual para começar em uma tela em branco.

-   **Abrir**: Carrega um desenho de **Recentes** (incluindo **Enviar
    arquivo** e **Carregar da área de transferência**), **Dados Locais** ou
    **Google Drive**.

-   **Salvar / Salvar como**: Salva o desenho localmente, na área de
    transferência, por download ou no Google Drive.

## 2. Área de Transferência

-   **Copiar para a área de transferência**: Copia a cena como texto JSON ou
    como URL compartilhável com os dados JSON codificados.

-   **Colar da área de transferência**: Carrega um JSON ou URL compartilhável
    da área de transferência.

## 3. Compartilhar Diagramas e Links para Sala de Aula {#sharing-links}

Professores e alunos podem compartilhar diagramas diretamente em planos de
ensino, plataformas (LMS) ou e-mails sem instalar nada:

-   **URLs compartilháveis autônomas (Recomendado para sala de aula)**: Após
    montar um diagrama, escolha **Menu -> Arquivo -> Salvar -> Copiar URL**
    (ou **Salvar como -> Copiar URL**). Isso copia um link direto no formato
    `https://spacetime.gchouse.org/#/scene?json=...` com todo o diagrama
    embutido na URL. Qualquer pessoa pode abrir imediatamente sem fazer login
    ou precisar de permissões do Google Drive.

-   **Compartilhar via Google Drive**: Salve um arquivo `.spacetime` no Google
    Drive e compartilhe com os alunos (*Qualquer pessoa com o link pode
    ver*). Os alunos devem abrir o arquivo no [Google
    Drive](https://drive.google.com) com **Abrir com -> Spacetime Drawing
    Tool** para conceder permissão de leitura ao aplicativo.

-   **Tutoriais integrados**: Para aulas guiadas (simultaneidade, dilatação do
    tempo, contração do comprimento e paradoxo dos gêmeos), indique **Menu ->
    Tutoriais**.

## 4. Enviar / Baixar

-   **Enviar**: Via **Arquivo -> Abrir -> Recentes -> Enviar arquivo**.

-   **Baixar**: Via **Arquivo -> Salvar como -> Recentes**.

## 5. Google Drive e Arquivos Antigos {#google-drive-setup}

A Versão 6 usa a permissão limitada por arquivo (`drive.file`). O Spacetime só
acessa arquivos criados nesta versão ou abertos explicitamente via **Google
Drive -> Abrir com -> Spacetime Drawing Tool**.

### Solução de Problemas de Autorização (antes da 6.4) {#troubleshooting}

Se houver erro de autorização, desconecte o app em **Google Drive ->
Configurações -> Gerenciar aplicativos**, conecte novamente **Spacetime
Drawing Tool** e entre de novo. Se aparecerem dois ícones, use o de fundo roxo
e texto verde.

### Arquivos Antigos (Versão 5 e anteriores) {#version-5-files}

Arquivos da Versão 5 são convertidos automaticamente ao carregar. Se os
objetos parecerem pequenos, abra o menu direito, escolha **Visualizar** e
clique em **Ajustar cena**.
