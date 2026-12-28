# ⚠️ ARA 5585 · Planejador · Poluição Hídrica

[![CI](https://github.com/allyxzs/ara5585/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5585/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5585/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5585/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5585/)

## Sobre
Agent local-first e trilíngue para **Poluição Hídrica** no papel de **Planejador**. Planeje tarefas, prazos, orçamento e contagem regressiva.

- ⚠️ Primeiros passos em poluição hídrica
- ⚠️ Rotina de poluição hídrica
- ⚠️ Erros comuns em poluição hídrica
- ⚠️ Revisão de poluição hídrica

## Print
![ARA 5585 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5585 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: orientações gerais, sem substituir órgãos oficiais e profissionais.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5585.cr` with specs in `spec/ara5585_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
