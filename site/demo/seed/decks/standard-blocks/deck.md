---
title: Standard blocks
id: stdblk01
theme: default
reveal:
  transition: slide
  transitionSpeed: default
  controls: true
  progress: true
  slideNumber: false
---

## Standard blocks {layout=title}

::: subtitle
::: {.text align=center}
Callout, card, stat, table and chart, styled from the theme
:::
:::

## Callouts and card {layout=two-columns}

::: left
::: {.plokka-block type="std/callout" version=1}
```json
{"tone":"info","title":"Light","body":"Most houseplants want bright, indirect light."}
```
:::

::: {.plokka-block type="std/callout" version=1}
```json
{"tone":"warning","title":"Water","body":"Overwatering kills more plants than drought."}
```
:::
:::

::: right
::: {.plokka-block type="std/card" version=1}
```json
{"title":"Monstera","body":"Bright, indirect light. Water when the top 2 cm of soil is dry.","badge":"Easy","action":"Care guide","href":"https://en.wikipedia.org/wiki/Monstera_deliciosa"}
```
:::
:::

## Stat and table {layout=two-columns}

::: left
::: {.plokka-block type="std/stat" version=1}
```json
{"label":"Plants alive","value":"42","delta":"+12%","progress":70}
```
:::
:::

::: right
::: {.plokka-block type="std/table" version=1}
```json
{"csv":"Plant,Light,Water\nMonstera,Indirect,Weekly\nCactus,Full sun,Monthly\nFern,Shade,Twice a week","striped":true}
```
:::
:::

## Chart {layout=title-content}

::: body
::: {.plokka-block type="std/chart" version=1}
```json
{"csv":"Month,New plants\nJan,12\nFeb,18\nMar,25\nApr,31\nMay,42","kind":"bar"}
```
:::
:::
