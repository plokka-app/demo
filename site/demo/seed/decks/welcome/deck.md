---
title: Welcome to plokka
id: w3lc0me1
theme: default
reveal:
  transition: slide
  transitionSpeed: default
  controls: true
  progress: true
  slideNumber: false
---

# Welcome to plokka {layout=title background-color="#fef3c7"}

::: subtitle
::: {.text align=center}
Drag blocks into layouts, present with reveal.js
:::
:::

::: notes
Speaker notes go here. They are **Markdown**.
:::

# Two columns {layout=two-columns transition=fade}

::: left
::: {.fragment .fade-up}
- Pick a layout per slide
- Drop blocks into its regions
- Mark any block as a fragment
:::
:::

::: right
```js {code-line-numbers=true}
Reveal.initialize({
  hash: true,
});
```
:::

# A vertical stack {layout=section}

## {layout=raw}

```{=html}
<h3>Raw reveal.js</h3>
<p class="fragment">Plain reveal.js markup lives in a raw HTML block.</p>
```
