# notaR
[![deploy-on-labtrop](https://github.com/lageIBUSP/notaR/actions/workflows/deploy-on-labtrop.yml/badge.svg)](https://github.com/lageIBUSP/notaR/actions/workflows/deploy-on-labtrop.yml)
[![Cypress](https://github.com/lageIBUSP/notaR/actions/workflows/cypress.yml/badge.svg)](https://github.com/lageIBUSP/notaR/actions/workflows/cypress.yml)

Um sistema para notas automatizadas em cursos que utilizam a linguagem R

O notaR é um sistema para correção automática de exercícios em linguagem R, armazenamento e
visualização das notas resultantes. Ele é um software colaborativo, desenvolvido em linguagens de código aberto.

Se você for usar o notaR, cite como:

Chalom, A., Salles, M., Prado, P. I. & Oliveira, A. Adalardo de (2012). notaR - Um sistema para notas automatizadas em cursos que utilizam a linguagem R (Version 2.0), from https://github.com/lageIBUSP/notaR.

## Usando o notaR

O notaR é usado hoje em cursos oferecidos pela Universidade de São Paulo (USP), Universidade Estadual Paulista (UNESP),
Instituto Nacional de Pesquisas da Amazônia (INPA), Universidade Federal do Rio Grande do Norte (UFRN), abaixo o link para o material de duas destas disciplinas:
* [Introdução à Linguagem R](http://ecor.ib.usp.br)
* [Modelagem Estatística para Ecologia e Recursos Naturais](http://cmq.esalq.usp.br/BIE5781/doku.php)

Para acessar a plataforma online usada por estes cursos, clique [aqui](http://notar.ib.usp.br/).
Caso queira utilizar essa plataforma para um curso com os alunos cadastrados e com registros de nota, encaminhe email para <a href= "mailto:aleadalardo@gmail.com?subject=Cadastro notaR">Alexandre Adalardo de Oliveira</a>.

## Documentação

A documentação do sistema notaR está disponível em um sistema wiki. Clique [aqui](https://github.com/lageIBUSP/notaR/wiki).

## Instalando o notaR

O notaR 4.0 é instalado através do [Docker](https://www.docker.com/). O Docker mantém cada parte do notaR isolada em um contêiner, separada do sistema operacional. Isso permite que o notaR funcione exatamente igual em qualquer sistema, mesmo que o sistema não tenha PHP, MySql ou R. Por isso, a única ferramente necessária para instalar o notaR é o próprio Docker. Instale o Docker no seu sistema antes de começar a instalação (instruções [aqui](https://docs.docker.com/get-docker/)).

### Requisitos

- Git.
- Uma versão do Docker Engine com suporte ativo e Docker Compose 2.20 ou superior, utilizando o comando `docker compose`.

Verifique a instalação antes de prosseguir:

```sh
docker version
docker compose version
```

### Instalação

Para instalar uma nova plataforma notaR, siga os seguintes passos (nota: alguns desses comando só funcionam em linux):

1. Clone este repositório no seu servidor
2. Crie o arquivo ```.env``` a partir do ```.env.example```, com as informações do seu servidor. Use ```APP_ENV=local``` para desenvolvimento e ```APP_ENV=production``` para produção.
3. Edite os valores de `WWWUSER` e `WWWGROUP` de acordo com o user id do seu usuário. No Linux, consulte `id -u` e `id -g` com o usuário que fará o deploy.
4. Rode o script ```deploy.sh```
5. Gere uma chave e registre ela no seu ```.env```:

```sh
docker compose exec -T app php artisan key:generate --force
```

6. Crie o novo banco de dados:

```
docker compose exec -T app php artisan migrate
```

7. Crie um usuário admin com login admin@notar.br:

```
docker compose exec -T app php artisan migrate:admin novasenha
```

## Atualizando o CSS e javascript

O CSS do notaR é gerado a partir dos arquivos `.scss` na pasta `resources/sass`. Os scripts javascript estão na pasta `resources/js`.

Instale as dependências JavaScript e compile em modo de desenvolvimento:

```sh
docker compose exec -T -u sail app npm ci
docker compose exec -T -u sail app npm run dev
```

 Após modificar esses arquivos, é preciso compilar o código usando o `npm`. Em ambiente de desenvolvimento, use o script `npm run dev`, e antes de submeter qualquer commit, compile a versão de produção com `npm run prod`.

## Rodando os testes de integração

**ATENÇÃO: ESSES TESTES DESTROEM SEU BANCO DE DADOS LOCAL. NÃO RODE EM PRODUÇÃO**

Os testes foram escritos para ajudar no desenvolvimento da plataforma. Todos os dados do banco de dados são destruídos antes dos testes, para evitar conflitos. Os testes foram desenvolvidos em [Cypress](https://www.cypress.io/) usando o pacote de cypress para laravel [laracasts/cypress](https://github.com/laracasts/cypress). Alguns arquivos foram gerados automaticamente usando o comanto `php artisan cypress:boilerplate`.


O Cypress utiliza um container dedicado, que não é iniciado durante a execução normal do notaR. Não é necessário instalar Node.js ou Cypress no host.

Para testar e desenvolver a plataforma, instale o notaR no seu ambiente local para testes, seguindo o guia acima. 

Para rodar todos os testes:

```sh
docker compose up -d --wait app mysql r
docker compose run --rm cypress
```

Para rodar uma suíte específica:

```sh
docker compose run --rm cypress --spec "tests/cypress/integration/00_guest.cy.js"
```

Para mais detalhes, consulte a [documentação do Cypress](https://docs.cypress.io/).

# Debug e profile

O notaR está configurado com ferramentas de debug e profiling para ajudar no desenvolvimento. Para
habilitar o Xdebug, abra o arquivo docker/php/php.ini, descomente a linha de xdebug.mode e construa
novamente os containers. O debug pode ser feito na sua IDE (no VSCode, é recomendado instalar a
extensão Xdebug) e os arquivos de profiling serão gerados na pasta storage/logs e podem ser lidos
com o KCacheGrind.

# Backup do banco de dados mysql no Docker

Para fazer o dump do banco de dados, primeiro entre no contêiner passando as variáveis de ambiente do .env:
```
docker compose exec mysql sh
```
E em seguida faça o dump usando as variáveis de ambiente:
```
mysqldump -uroot -p${DB_PASSWORD} ${DB_DATABASE} > bak.sql
```
Por fim, copie o arquivo de backup do contêiner para fora do contêiner:
```
docker compose cp mysql:bak.sql .
```

## Licença de uso
O código fonte do notaR está disponível sob licença GPLv3.
