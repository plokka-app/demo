---
title: "Product name: one-line summary"
id: l4nd1ng0
theme: landing
reveal:
  transition: fade
  transitionSpeed: default
  controls: false
  progress: false
  slideNumber: false
web:
  stylesheets:
    - assets/styles/tokens.css
    - assets/styles/components.css
    - assets/styles/site.css
  head: |
    <meta name="description" content="One or two sentences that describe the product for search results and link previews.">
    <meta name="theme-color" content="#F5F5F7" media="(prefers-color-scheme: light)">
    <meta name="theme-color" content="#2F2F39" media="(prefers-color-scheme: dark)">
    <meta property="og:title" content="Product name: one-line summary">
    <meta property="og:description" content="One or two sentences that describe the product.">
    <meta property="og:type" content="website">
---

## {#top layout=hero}

```{=html}
<a class="skip" href="#how">Skip to content</a>
<a class="site-header__logo" href="./" aria-label="Product name home">
  <span class="logo-mark" aria-hidden="true"></span>
  <span class="logo-name">Product</span>
</a>
<nav class="site-nav" aria-label="Main">
  <a href="#how">How it works</a>
  <a href="#features">Features</a>
  <a href="#details">Details</a>
  <a class="site-nav__cta" href="#start">Get started</a>
</nav>
```

::: text
::: eyebrow
Product category
:::

# A short headline.

::: {.text size=l}
One sentence that says what the product is and who it is for.
:::

Two or three sentences on what the product does. Name the task it performs and the result the reader gets.

```{=html}
<div class="actions">
  <a class="pk-button pk-button--secondary" href="#start">Main action</a>
  <a class="pk-button pk-button--link" href="#how">Second action</a>
</div>
```

::: tag
Short note: price, licence or platform.
:::
:::

::: art
```{=html}
<figure class="window" role="img" aria-label="Placeholder illustration: a product window with a sidebar, three cards and a chart. A badge labelled New is lifted above the third card.">
  <div class="window__bar">
    <span class="window__dots"><span></span><span></span><span></span></span>
    <span class="window__title">Product name</span>
  </div>
  <div class="window__body">
    <div class="window__side">
      <span class="bar"></span><span class="bar bar--short"></span><span class="bar bar--mid"></span><span class="bar bar--short"></span>
    </div>
    <div class="window__main">
      <div class="window__head"><span class="bar bar--title"></span><span class="bar bar--mid"></span></div>
      <div class="window__cards">
        <div class="window__card"><span class="dot"></span><span class="bar"></span><span class="bar bar--short"></span></div>
        <div class="window__card window__card--current"><span class="dot"></span><span class="bar"></span><span class="bar bar--short"></span></div>
        <div class="window__card"><span class="dot"></span><span class="bar"></span><span class="bar bar--short"></span></div>
      </div>
      <div class="window__chart"><span style="height:40%"></span><span style="height:65%"></span><span style="height:50%"></span><span style="height:85%"></span><span style="height:70%"></span></div>
    </div>
  </div>
  <div class="window__badge">
    <span class="pk-block pk-block--dragging">New</span>
    <svg class="spark" viewBox="676 12 122 108" width="34" height="30" fill="none" stroke="currentColor" stroke-width="18" stroke-linecap="round" aria-hidden="true"><path d="M685.6 71.4L685.8 21.2M721.6 80.5L750.7 39.8M741.9 111.6L789.3 95.0"/></svg>
  </div>
</figure>
```
:::

## Three steps to the result. {#how layout=steps}

::: eyebrow
How it works
:::

::: step-1
```{=html}
<div class="card__art" aria-hidden="true">
  <span class="field"></span>
  <span class="field field--button"></span>
</div>
```

::: tag
01
:::

### First step

One or two sentences on what the reader does first, such as signing up or installing.
:::

::: step-2
```{=html}
<div class="card__art art-card" aria-hidden="true">
  <span class="mini-card"><span class="bar"></span><span class="bar bar--short"></span><span class="bar bar--mid"></span></span>
</div>
```

::: tag
02
:::

### Second step

One or two sentences on the main task the product performs.
:::

::: step-3
```{=html}
<div class="card__art" aria-hidden="true">
  <span class="row row--done"><span class="bar"></span></span>
  <span class="row row--done"><span class="bar"></span></span>
  <span class="row"><span class="bar"></span></span>
</div>
```

::: tag
03
:::

### Third step

One or two sentences on the result and where the reader finds it.
:::

## Feature section title {#features layout=features}

::: eyebrow
Features
:::

::: feature-1
```{=html}
<svg class="icon" viewBox="0 0 24 24" width="48" height="48" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="3" y="4" width="8" height="6" rx="2"/><rect x="3" y="14" width="8" height="6" rx="2"/><path d="M15 7h6M18 4v6M15 17h6"/></svg>
```

### Feature one

One or two sentences that state what the feature does.
:::

::: feature-2
```{=html}
<svg class="icon" viewBox="0 0 24 24" width="48" height="48" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="3" y="4" width="18" height="16" rx="2"/><path d="M12 4v16M12 12h9"/></svg>
```

### Feature two

One or two sentences that state what the feature does.
:::

::: feature-3
```{=html}
<svg class="icon" viewBox="0 0 24 24" width="48" height="48" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="8"/><path d="M12 4v16M4 12h8"/></svg>
```

### Feature three

One or two sentences that state what the feature does.
:::

::: feature-4
```{=html}
<svg class="icon" viewBox="0 0 24 24" width="48" height="48" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M4 20V10M10 20V4M16 20v-7M22 20H2"/></svg>
```

### Feature four

One or two sentences that state what the feature does.
:::

::: feature-5
```{=html}
<svg class="icon" viewBox="0 0 24 24" width="48" height="48" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 3v12M7 10l5 5 5-5M4 21h16"/></svg>
```

### Feature five

One or two sentences that state what the feature does.
:::

::: feature-6
```{=html}
<svg class="icon" viewBox="0 0 24 24" width="48" height="48" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="3" y="4" width="18" height="12" rx="2"/><path d="M10 8l4 2-4 2zM8 20h8M12 16v4"/></svg>
```

### Feature six

One or two sentences that state what the feature does.
:::

## Detail section title {#details layout=split}

::: eyebrow
Details
:::

A paragraph that describes one part of the product in more depth, such as its file format, its API or its configuration.

A second paragraph with a limit, a requirement or a related detail. The example on the right shows the part in use.

::: example
::: tag
config/example.json
:::

```json
{
  "name": "example",
  "version": 1,
  "options": {
    "output": "dist/",
    "watch": true
  }
}
```
:::

## Credits section title {#credits layout=credits}

::: eyebrow
Credits
:::

::: credit-1
### Project one

One or two sentences on a project, library or partner the product uses, and what it provides.

```{=html}
<a class="pk-button pk-button--link" href="https://example.com">Visit example.com</a>
```
:::

::: credit-2
### Project two

One or two sentences on a project, library or partner the product uses, and what it provides.

```{=html}
<a class="pk-button pk-button--link" href="https://example.org">Visit example.org</a>
```
:::

## Get started section title {#start layout=start}

::: {.text size=l}
One sentence on how to start: install, sign up or download.
:::

```{=html}
<a class="pk-button pk-button--primary" href="https://example.com">Main action</a>
```

::: code
```sh
# Requirements, such as a runtime version
npm install product-name
npx product-name init
npx product-name start
```
:::

::: footer
```{=html}
<a class="site-footer__logo" href="./" aria-label="Product name home">
  <span class="logo-mark" aria-hidden="true"></span>
  <span class="logo-name">Product</span>
</a>
<p class="muted">Short line with the licence or company name. &copy; 2026 Company name.</p>
<nav aria-label="Footer">
  <a href="https://example.com">Link one</a>
  <a href="https://example.com">Link two</a>
</nav>
```
:::
