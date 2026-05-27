# Plano Tecnico de Refactor

Data: 23 de marco de 2026

## Objetivo

Sair do modo corretivo e entrar em uma linha de reestruturacao controlada, com foco em:

- estabilidade do web
- clareza do painel administrativo
- manutencao mais simples
- menor dependencia de comportamentos frageis do Firebase Storage no navegador

## Principais problemas observados

### 1. Web instavel

- refresh em rotas internas depende de servidor com fallback de SPA
- imagens remotas trazem CORS, 402, 403 e comportamento inconsistente
- tentativas de contorno com estrategias especificas de imagem no web geraram efeitos colaterais de layout

### 2. Admin nao e um admin de verdade

- o painel administrativo reaproveita estrutura da home publica
- o fluxo de edicao ficou misturado com componentes feitos para leitura
- a experiencia operacional esta fraca para manutencao de conteudo

### 3. Base muito acoplada

- widgets grandes demais
- excesso de responsabilidade em poucas telas
- comportamento visual e logico misturados

## O que eu mudaria primeiro

### Etapa A. Criar um admin novo e simples

Objetivo: parar de reaproveitar a home para editar conteudo.

Escopo:

- tela de login admin separada e clara
- dashboard admin simples
- lista de posts com busca
- editor de post em formulario limpo
- preview opcional, mas separado da edicao

Resultado esperado:

- menos bugs de layout
- manutencao mais previsivel
- menor custo de evolucao

### Etapa B. Simplificar o web

Objetivo: estabilizar a navegacao e reduzir falhas visuais.

Escopo:

- manter servidor ou hospedagem com fallback para SPA
- evitar depender de tecnicas frageis de renderizacao de imagem no navegador
- usar placeholders honestos quando a imagem remota falhar
- reduzir animacoes e composicoes que pioram o comportamento no web

### Etapa C. Tratar a camada de midia

Objetivo: parar de depender de um bucket instavel para experiencia critica.

Opcoes:

1. Manter Firebase e corrigir Storage/billing/CORS
2. Manter Firebase para Auth e Firestore, e mover imagens para outro storage
3. Migrar tudo para outra stack

Minha recomendacao hoje:

- nao migrar tudo de imediato
- primeiro separar responsabilidades
- depois avaliar se o maior gargalo e mesmo o Firebase ou a forma como o app esta estruturado

## Avaliacao sobre sair do Firebase

### Quando faz sentido manter

- se a cliente quiser menor impacto no curto prazo
- se o time quiser preservar Auth e Firestore
- se o maior problema estiver concentrado em Storage e organizacao do front

### Quando faz sentido migrar parcialmente

- se o Storage continuar sendo ponto de falha recorrente
- se o conteudo do app depender muito de midia publica
- se a equipe quiser mais controle sobre custo e entrega de assets

### Quando faz sentido migrar tudo

- se houver decisao de produto para reestruturacao ampla
- se houver tempo real para refazer autenticacao, banco, regras, deploy e operacao
- se a cliente aceitar impacto maior de prazo

## Recomendacao tecnica objetiva

### Curto prazo

- refazer admin web
- estabilizar navegacao web
- padronizar placeholders de midia
- limpar telas mais sensiveis

### Medio prazo

- modularizar home
- revisar componentes gigantes
- reorganizar consultas e dependencias

### Decisao de backend

- manter Firebase por enquanto
- reavaliar armazenamento de imagens como prioridade
- propor migracao parcial antes de uma migracao total

## Entregavel sugerido da proxima rodada

1. Novo admin web limpo e independente da home publica
2. Lista de conteudos para editar
3. Editor de post responsivo e estavel
4. Fluxo de preview separado
5. Documento final de decisao sobre Firebase vs alternativa
