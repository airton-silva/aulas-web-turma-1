# Ambiente Node.js + Vite com Docker

Este laboratório cria um ambiente Docker com Node.js e Vite, permitindo que alunos criem e executem projetos Vite diretamente no container, com persistência de arquivos na máquina host e permissões ajustadas para edição sem necessidade de `sudo`.

## 📋 Pré-requisitos

- Docker instalado (versão 20.10+)
- Docker Compose (versão 2.x)
- Git (opcional, para clonar o repositório)


## 🚀 Configuração inicial (executar apenas uma vez)

1. **Clone ou crie a estrutura de arquivos** em uma pasta vazia, por exemplo `lab-node-vite`.

2. **Dê permissão de execução ao script de configuração** (no host):

```bash
chmod +x setup.sh

```

3. **Executar o setup**.

```bash
./setup.sh

```
 
**Esse script irá:**

- Detectar seu UID/GID e salvá-los no arquivo .env

- Criar a pasta ./aulas (será usada para sincronizar os projetos)


4. **Construa e inicie o container:**

- O container será construído e executado em segundo plano.

```bash
docker compose up -d --build

```

5. **Acessando o container**

- Para entrar no shell interativo do container no diretório /workspace (que corresponde à pasta ./aulas no host).

```bash
docker compose exec node-aulas bash

```


## 🚀 Criando um novo projeto Vite

1. **Criar projeto**

- Dentro do container, utilize o comando:

```bash
npm create vite@latest nome-projeto

```
- O  script irá:

 -- Criar a pasta /workspace/nome-do-projeto

 -- Instalar as dependências

 -- Configurar a porta automaticamente (5173, 5174, …)

 -- Ajustar o package.json para usar --host 0.0.0.0


 2. **Executando e expondo o projeto**

 -- Para rodar o projeto com npm

***⚠️ Atenção: Devido a uma limitação na configuração automática, é necessário forçar o Vite a escutar em todas as interfaces de rede. Use o comando:***

```bash
 cd mome-projeto
 npm run dev -- --host 0.0.0.0

```
-- A saída será semelhante a:
```bash
VITE v4.4.9  ready in 256 ms

➜  Local:   http://localhost:5173/
➜  Network: http://172.18.0.2:5173/

```
Acesse no navegador do seu computador: http://localhost:5173

## ✏️ Editando os arquivos do projeto
Os arquivos do projeto ficam na pasta ./aulas/nome-do-projeto no host.

Você pode abrir essa pasta com qualquer editor (VS Code, Sublime, etc.) e editar os arquivos normalmente. As permissões serão do seu próprio usuário (graças ao mapeamento de UID/GID feito pelo entrypoint.sh).

## ⚠️ Problema conhecido – necessidade de recriar o container para editar arquivos
Se você criar um novo projeto dentro do container e tentar editá‑lo imediatamente no host, pode ser que as permissões ainda não esteja corretas, exigindo que você pare e recrie o container.

Solução temporária (após criar um novo projeto):

```bash
    # Saia do container (Ctrl+D ou digite exit)
    exit

    # Pare o container
    docker compose down

    # Recrie o container
    docker compose up -d

    # Acesse novamente e execute o projeto
    docker compose exec node-aulas bash
    cd nome-do-projeto
    npm run dev -- --host 0.0.0.0
```