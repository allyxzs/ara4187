# Cuidador Gentil do Luto pela Perda de um Pet · ARA 4187

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara4187/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4187/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Cuidador Gentil do Luto pela Perda de um Pet logo">

**Assistente de cuidado diário de luto pela perda de um pet com checklist, observações e sinais de atenção — no seu ritmo, sem prazo para o luto.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Assistente de cuidado diário de luto pela perda de um pet com checklist, observações e sinais de atenção — no seu ritmo, sem prazo para o luto. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

- Conferências diárias pequenas percebem mudança cedo: apetite, energia, água, caixa de areia ou fezes e tudo que fugir do normal do seu pet.
- Não há prazo para o luto e este organizador gentil não é terapia. Se a dor parecer insuportável ou insegura, procure uma pessoa de confiança ou um profissional de saúde mental.
- Progresso é informação, não pressão: uma semana mais lenta é dado para o plano, nunca falha de cuidado.
- Tudo fica neste aparelho: exporte um backup JSON local sob seu controle; nada sobre seu pet ou você é enviado a lugar nenhum.

![Print da interface](assets/print.png)

## Como rodar

Você precisa do [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:41870> — inglês padrão, PT/ES no seletor (preferência salva).

## Exemplo real (demo determinística)

Entradas (veja `exemplo/entrada.json`):

- **Itens do checklist** = `10.0`
- **Conferido hoje** = `3.0`
- **Conferências por dia** = `1.0`
- **Dias deste ciclo** = `8.0`

Saídas:

- **Itens ainda abertos**: `7.0`
- **Necessário por dia**: `0.88`
- **Projeção de conferidos**: `10.0`
- **Conferido até aqui (%)**: `30.0`

```console
$ ./bin/ara4187 demo
Gentle Caregiver for Grieving a Pet
{"agent": "ara4187", "name": "Gentle Caregiver for Grieving a Pet", "inputs": [10.0, 3.0, 1.0, 8.0], "result": [7.0, 0.88, 10.0, 30.0]}
$ ./bin/ara4187 calculate 10.0 3.0 1.0 8.0 1
```

![Figura principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara4187","port":41870}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib ligado só em `127.0.0.1`. A página trilíngue (inglês padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e em `POST /api/calculate`, e os testes prendem os três aos mesmos números.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Dados do seu pet e seus nunca saem desta máquina; exportar e importar são arquivos JSON locais sob seu controle.

## Limites honestos

Ferramenta educativa e local: não substitui o veterinário e não dá diagnóstico nem tratamento. Decisões de saúde são com o veterinário; numa emergência, procure atendimento veterinário imediatamente. Não há prazo para o luto e este organizador gentil não é terapia. Se a dor parecer insuportável ou insegura, procure uma pessoa de confiança ou um profissional de saúde mental.

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (conta central com caso conferido à mão, fator de ritmo, validação, limites educativos nos três idiomas, export/import local, página trilíngue, exemplo de acessibilidade - link de pular, foco visível, aria-live, movimento reduzido, texto alternativo - READMEs ligados, gráfico determinístico), a demo, um diff do gráfico e um build limpo.

## Licença

MIT © 2026 allyxzs. Parte da família ARA (41xx · Pets, Animais Domésticos & Cuidado Animal).
