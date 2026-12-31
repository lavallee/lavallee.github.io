---
description: A running log of open-source releases, newest first.
---

# Marc Lavallee

::: html #site-style
<style>
  /* A2 Admiralty (day) + A3 Night Watch (dark) — unified with all 10 Tier 1 OSS sites.
     Hide Artoo article chrome replaced by the Admiralty header & Night Watch footer. */
  .article-masthead, .article-kicker, .article-byline, .article-dek, .toc, .article-colophon, .article-header { display: none; }

  :root {
    --navy: #0f2a4a;
    --night: #0b1e36;
    --watch: #13294a;
    --white: #f4f7f8;
    --paper-hi: #ffffff;
    --shallows: #cfe4ee;
    --sounding: #6f8fb2;
    --mist: #a9bdd4;
    --ink-2: #3d5674;
    --rule-l: #c9d6e0;
    --rule-d: #2a4568;
    --magenta: #c2266f;
    --magenta-strong: #a61e5d;
    --magenta-d: #f06aa8;
    --magenta-d-strong: #f58cbb;

    --bg: var(--white);
    --surface: var(--paper-hi);
    --text: var(--navy);
    --text-2: var(--ink-2);
    --muted: var(--ink-2);
    --border: var(--rule-l);
    --border-strong: #9eb4c7;
    --code-bg: var(--night);
    --code-fg: var(--white);
    --accent: var(--magenta);
    --accent-strong: var(--magenta-strong);

    --display: "Instrument Serif", "Iowan Old Style", Palatino, Georgia, serif;
    --font-ui: "Source Sans 3", ui-sans-serif, system-ui, -apple-system, "Segoe UI", sans-serif;
    --font-numeric: "Fragment Mono", ui-monospace, "SF Mono", "Cascadia Code", Menlo, Consolas, monospace;
    color-scheme: light;
  }

  [data-theme="dark"] {
    --bg: var(--night);
    --surface: var(--watch);
    --text: var(--white);
    --text-2: var(--mist);
    --muted: var(--mist);
    --border: var(--rule-d);
    --border-strong: var(--sounding);
    --code-bg: #071425;
    --code-fg: var(--white);
    --accent: var(--magenta-d);
    --accent-strong: var(--magenta-d-strong);
    color-scheme: dark;
  }

  html, body { background: var(--bg); color: var(--text); margin: 0; padding: 0; }

  /* Full-bleed Admiralty Chart Navy hero band breaking out of main.article */
  .adm-hub-hero {
    background: var(--navy);
    color: var(--white);
    border-bottom: 1px solid var(--rule-d);
    width: 100vw;
    margin-left: calc(50% - 50vw);
    margin-bottom: 2.25rem;
  }
  .adm-hub-inner {
    max-width: calc(var(--lf-max) + 2 * var(--lf-pad));
    margin: 0 auto;
    padding: 0 var(--lf-pad);
  }
  .adm-hub-body {
    padding: 2rem 0 2.5rem;
  }
  .adm-hub-body h1 {
    font: 400 clamp(2.2rem, 4.6vw, 3.35rem)/1.06 var(--display);
    letter-spacing: -0.01em;
    color: var(--white);
    margin: 0 0 1.5rem;
    max-width: 22ch;
  }

  /* Interactive Visual Showcase inside Admiralty Hero Band */
  .adm-showcase {
    background: var(--night);
    border: 1px solid var(--rule-d);
    border-radius: 4px;
    overflow: hidden;
  }
  .adm-showcase-bar {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 0.75rem;
    padding: 0.6rem 0.85rem;
    background: var(--watch);
    border-bottom: 1px solid var(--rule-d);
    flex-wrap: wrap;
  }
  .adm-showcase-tabs {
    display: flex;
    gap: 0.35rem;
    flex-wrap: wrap;
  }
  .adm-showcase-tab {
    background: transparent;
    color: var(--mist);
    border: 1px solid transparent;
    border-radius: 4px;
    padding: 0.32rem 0.65rem;
    font: 500 0.78rem/1.2 var(--font-numeric);
    cursor: pointer;
  }
  .adm-showcase-tab:hover { color: var(--white); }
  .adm-showcase-tab[aria-selected="true"] {
    background: var(--night);
    color: var(--white);
    border-color: var(--magenta-d);
  }
  .adm-showcase-cta {
    display: inline-flex;
    align-items: center;
    gap: 0.35rem;
    background: var(--magenta-d);
    color: var(--night) !important;
    border-radius: 4px;
    padding: 0.36rem 0.75rem;
    font: 600 0.78rem/1.2 var(--font-ui);
    text-decoration: none !important;
    white-space: nowrap;
  }
  .adm-showcase-cta:hover { background: var(--magenta-d-strong); }
  .adm-showcase-stage {
    padding: 1rem;
    background: var(--night);
  }
  .adm-showcase-pane { display: none; }
  .adm-showcase-pane.is-active { display: block; }
  .adm-showcase-media {
    width: 100%;
    height: auto;
    display: block;
    border-radius: 3px;
    border: 1px solid var(--rule-d);
    background: var(--night);
  }
  .adm-showcase-media--svg {
    background: var(--white);
    padding: 0.5rem;
  }
  .adm-showcase-caption {
    display: flex;
    align-items: baseline;
    justify-content: space-between;
    gap: 1rem;
    flex-wrap: wrap;
    margin-top: 0.75rem;
    font: 400 0.85rem/1.45 var(--font-ui);
    color: var(--mist);
  }
  .adm-showcase-caption code {
    font: 500 0.78rem/1.3 var(--font-numeric);
    color: var(--white);
    background: var(--watch);
    padding: 0.15rem 0.45rem;
    border-radius: 3px;
    border: 1px solid var(--rule-d);
  }
  .adm-demo-strip {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 0.4rem 1rem;
    margin-top: 1rem;
    font: 500 0.78rem/1.5 var(--font-numeric);
    color: var(--sounding);
  }
  .adm-demo-strip a {
    color: var(--mist) !important;
    text-decoration: none !important;
  }
  .adm-demo-strip a:hover {
    color: var(--white) !important;
    text-decoration: underline !important;
  }
  .adm-hub-lede {
    font: 400 1.1rem/1.5 var(--font-ui);
    color: var(--mist);
    max-width: 54ch;
    margin: 0;
  }
  .adm-hub-lede a {
    color: var(--white) !important;
    text-decoration: underline;
    text-decoration-color: var(--sounding);
    text-underline-offset: 3px;
  }
  .adm-hub-lede a:hover { text-decoration-color: var(--magenta-d); }
  .adm-hub-lede a.adm-hub-log {
    color: var(--magenta-d) !important;
    text-decoration: none;
    font-family: var(--font-numeric);
    font-size: 0.9rem;
    margin-left: 0.35rem;
    white-space: nowrap;
  }
  .adm-hub-lede a.adm-hub-log:hover { text-decoration: underline; }

  /* Hide the duplicate markdown intro paragraph visually? No — keep it editable in Copycat!
     Style it cleanly as a compact hairline sub-strip if present. */
  main.article { display: block; max-width: calc(var(--lf-max) + 2 * var(--lf-pad)); margin: 0 auto; padding: 0 var(--lf-pad);
                 font: 400 1rem/1.65 var(--font-ui); color: var(--text);
                 background: var(--bg); }

  /* Section labels: month headers in the release log. */
  main.article h2 { font: 500 0.82rem/1.2 var(--font-numeric); letter-spacing: 0.08em;
                   text-transform: uppercase; color: var(--muted); margin: 2.75rem 0 0.85rem; }

  /* Project catalog: 5 value-proposition groups in a 2-column ruled ledger grid. */
  .catalog-group { margin: 2.5rem 0 0; }
  .catalog-group:first-child { margin-top: 0.75rem; }
  .catalog-group-head { padding-bottom: 0.65rem; margin-bottom: 1.15rem;
                        border-bottom: 1px solid var(--border); }
  .catalog-group-head h3 { font: 400 1.65rem/1.15 var(--display); letter-spacing: -0.005em;
                           color: var(--text); margin: 0 0 0.25rem; }
  .catalog-group-head p { font: 400 0.94rem/1.45 var(--font-ui); color: var(--muted); margin: 0; }

  main.article > p { max-width: 75ch; }
  .catalog-grid { display: grid; grid-template-columns: repeat(3, minmax(0, 1fr));
                  gap: 1.25rem 2.25rem; }
  @media (max-width: 1000px) { .catalog-grid { grid-template-columns: repeat(2, minmax(0, 1fr)); } }
  @media (max-width: 640px) { .catalog-grid { grid-template-columns: 1fr; gap: 1rem; } }

  .tool-item { min-width: 0; }
  .tool-name { display: inline-block; font: 600 1rem/1.35 var(--font-ui);
               color: var(--accent) !important; text-decoration: none; margin-bottom: 0.15rem; }
  .tool-name:hover { color: var(--accent-strong) !important; text-decoration: underline; }
  .tool-desc { font: 400 0.9rem/1.5 var(--font-ui); color: var(--text-2, var(--text)); margin: 0; }
  .tool-inline-link { font: 500 0.8rem/1 var(--font-numeric); color: var(--muted) !important;
                      text-decoration: underline; text-decoration-color: var(--border-strong);
                      white-space: nowrap; }
  .tool-inline-link:hover { color: var(--accent) !important; text-decoration-color: var(--accent); }
  .tool-ext { font: 400 0.78rem/1.45 var(--font-numeric); color: var(--muted); margin: 0.3rem 0 0; }
  .tool-ext a { color: var(--muted) !important; text-decoration: underline; text-decoration-color: var(--border-strong); }
  .tool-ext a:hover { color: var(--accent) !important; text-decoration-color: var(--accent); }

  /* Marketplace install block: flat uniform border, Night Watch stacked command bars. */
  .marketplace-box { margin: 2.5rem 0 2.25rem; padding: 1.25rem 1.35rem;
                     background: var(--surface); border: 1px solid var(--border);
                     border-radius: 4px; }
  .marketplace-box-title { font: 400 1.45rem/1.2 var(--display); color: var(--text); margin: 0 0 0.35rem; }
  .marketplace-box p { font: 400 0.9rem/1.5 var(--font-ui); color: var(--text-2, var(--text)); margin: 0 0 0.95rem; }
  .marketplace-cmds { display: flex; flex-direction: column; gap: 0.7rem; }
  .marketplace-cmd-row { min-width: 0; }
  .marketplace-cmd-label { display: block; font: 500 0.72rem/1.2 var(--font-numeric);
                           text-transform: uppercase; letter-spacing: 0.06em;
                           color: var(--muted); margin-bottom: 0.25rem; }
  .marketplace-cmd-bar { display: flex; align-items: center; gap: 0.5rem;
                         background: var(--code-bg); border: 1px solid var(--rule-d);
                         border-radius: 4px; padding: 0.5rem 0.55rem 0.5rem 0.8rem; }
  .marketplace-cmd-bar code { flex: 1 1 auto; min-width: 0; font: 0.82rem/1.45 var(--font-numeric);
                              background: transparent !important; padding: 0 !important; border-radius: 0;
                              overflow-x: auto; white-space: nowrap; color: var(--code-fg) !important; }
  .copy-btn { flex: 0 0 auto; display: inline-flex; align-items: center; justify-content: center;
              width: 1.85rem; height: 1.85rem; padding: 0; border: 1px solid var(--rule-d);
              border-radius: 4px; background: var(--watch); color: var(--mist); cursor: pointer; }
  .copy-btn:hover { color: var(--white); border-color: var(--magenta-d); }
  .copy-btn[data-copied="true"] { color: var(--magenta-d); border-color: var(--magenta-d); }
  .copy-btn svg { width: 14px; height: 14px; display: block; }

  /* Log entries: ruled rows with a mono lead line. */
  main.article p:has(> strong:first-child) {
    border-top: 1px solid var(--border); padding: 1.05rem 0 1.25rem; margin: 0 0 0.25rem;
  }
  main.article p:has(> strong:first-child) > strong:first-child {
    display: block; font: 500 0.875rem/1.4 var(--font-numeric); margin-bottom: 0.35rem; color: var(--text);
  }
  main.article p { margin: 0 0 1rem; }
  main.article a { color: var(--accent); text-decoration-thickness: 1px; text-underline-offset: 2px; }
  main.article a:hover { color: var(--accent-strong); }
  main.article code { font: 0.85em var(--font-numeric); background: var(--shallows); color: var(--navy);
                       border-radius: 3px; padding: 0.12em 0.35em; }
  [data-theme="dark"] main.article code { background: var(--watch); color: var(--white); }

  /* Full-bleed Night Watch shared sibling footer */

  /* Shared shell inside the article: full-bleed bands, and the article's link and heading styles stay out. */
  main.article { padding-top: 0 !important; padding-bottom: 0 !important; }
  main.article .lf-bar, main.article .lf-foot { width: 100vw; margin: 0 calc(50% - 50vw); }
  main.article .lf-foot { margin-top: 3rem; }
  main.article .lf-foot a, main.article .lf-bar a { color: #f4f7f8; }
  main.article .lf-family h2 { font: 400 14px/1.4 var(--lf-sans); letter-spacing: 0; text-transform: none; color: #a9bdd4; margin: 0 0 8px; }
  main.article .adm-hub-inner { max-width: calc(var(--lf-max) + 2 * var(--lf-pad)); padding: 0 var(--lf-pad); }
  main.article .adm-hub-body h1 { font-size: clamp(44px, 6vw, 80px); line-height: 1.02; max-width: 24ch; text-wrap: balance; }
  main.article .adm-showcase-caption code { background: var(--watch); color: var(--white); }
  .adm-demo-strip { color: var(--mist); }
</style>
<link rel="stylesheet" href="lf/lyra-shell.css">
<header class="lf-bar">
  <div class="lf-wrap">
    <nav class="lf-nav" aria-label="Primary">
      <div class="lf-id"><a class="lf-brand" href="https://lavallee.github.io/"><img src="lf/mark.svg" alt="" width="25" height="34"><span class="lf-name">Marc Lavallee</span></a></div>
      <div class="lf-links">
        <a href="#project-catalog">Tools</a>
        <a href="#december-2026">Releases</a>
        <a href="https://lyra-forge.com/">Lyra Forge</a>
        <a href="https://www.lyra-tk.com">Lyra TK</a>
        <a href="https://github.com/lavallee">GitHub</a>
      </div>
      <button type="button" class="lf-theme" id="adm-theme-toggle" aria-label="Switch between light and dark">Dark</button>
    </nav>
  </div>
</header>
<div class="adm-hub-hero">
  <div class="adm-hub-inner">
    <div class="adm-hub-body">
      <h1>Open-source tools for research, decisions, and work with AI.</h1>
      <div class="adm-showcase" aria-label="Interactive tool demonstrations">
        <div class="adm-showcase-bar">
          <div class="adm-showcase-tabs" role="tablist" aria-label="Featured tool previews">
            <button type="button" class="adm-showcase-tab" role="tab" aria-selected="true" data-pane="vizier" data-cta-label="Try it on your table →" data-cta-href="https://lavallee.github.io/vizier/playground.html">vizier · a graphics desk</button>
            <button type="button" class="adm-showcase-tab" role="tab" aria-selected="false" data-pane="milton" data-cta-label="Open .jsonl Analyzer →" data-cta-href="https://lavallee.github.io/milton/analyzer.html">milton · agent accounting</button>
            <button type="button" class="adm-showcase-tab" role="tab" aria-selected="false" data-pane="somm" data-cta-label="Open Routing Simulator →" data-cta-href="https://lavallee.github.io/somm/simulator.html">somm · LLM routing</button>
            <button type="button" class="adm-showcase-tab" role="tab" aria-selected="false" data-pane="artoo" data-cta-label="See Provenance Drawer →" data-cta-href="https://lavallee.github.io/artoo/">artoo · offline artifacts</button>
          </div>
          <a class="adm-showcase-cta" id="adm-showcase-cta" href="https://lavallee.github.io/vizier/playground.html">Try it on your table →</a>
        </div>
        <div class="adm-showcase-stage">
          <div class="adm-showcase-pane is-active" data-pane="vizier">
            <img class="adm-showcase-media adm-showcase-media--svg" src="media/vizier-hero.svg" alt="vizier takes a table and a claim, ranks the ways to show it, draws the best form from the real rows with honesty notes, and explores the table before there is a claim" loading="eager">
            <div class="adm-showcase-caption">
              <span>A table and a claim in; ranked options, the best form drawn from your rows, and its honesty notes out — plus a contact sheet of the table before there is a claim.</span>
              <code>uvx --from datavizier vizier show data.csv --for "your claim"</code>
            </div>
          </div>
          <div class="adm-showcase-pane" data-pane="milton">
            <img class="adm-showcase-media" src="media/milton.gif" alt="Milton CLI demo running report --sample and efficiency --sample" loading="lazy">
            <div class="adm-showcase-caption">
              <span>Conservative SQLite accounting across Claude Code, Codex, and Pi traces — zero cloud telemetry, zero invented prices.</span>
              <code>uvx --from milton-ai milton report --sample</code>
            </div>
          </div>
          <div class="adm-showcase-pane" data-pane="somm">
            <img class="adm-showcase-media" src="media/somm.gif" alt="Somm CLI demo running offline 3-call replay with 429 fallback into SQLite" loading="lazy">
            <div class="adm-showcase-caption">
              <span>Single-call Python LLM router with automatic 429 fallback, budget caps, and an inspectable local SQLite ledger.</span>
              <code>uvx somm demo</code>
            </div>
          </div>
          <div class="adm-showcase-pane" data-pane="artoo">
            <img class="adm-showcase-media" src="media/artoo.gif" alt="Artoo CLI demo scaffolding, building, and verifying an offline HTML artifact" loading="lazy">
            <div class="adm-showcase-caption">
              <span>Self-contained HTML explainers that open from file:// with a deny-by-default publish firewall and zero-JS Provenance Drawer.</span>
              <code>uv tool install artoo-artifacts</code>
            </div>
          </div>
        </div>
      </div>
      <div class="adm-demo-strip" aria-label="More live browser demos">
        <span>More live demos:</span>
        <a href="https://lavallee.github.io/toucan/explorer.html">toucan co-edit canvas</a>
        <a href="https://lavallee.github.io/spindle/explorer.html">spindle skill router</a>
        <a href="https://lavallee.github.io/flip/demo.html">flip evidence explorer</a>
        <a href="https://lavallee.github.io/leyline/">leyline SSE inspector</a>
        <a href="https://lavallee.github.io/daymark/">daymark handoff stepper</a>
        <a href="https://lavallee.github.io/chip/#use-cases">chip &amp; chipsocket use cases</a>
      </div>
    </div>
  </div>
</div>
<script>
  (function () {
    var root = document.documentElement;
    var btn = document.getElementById("adm-theme-toggle");
    var saved = null;
    try { saved = localStorage.getItem("adm-theme"); } catch (e) {}
    var initial = saved || (window.matchMedia && window.matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light");
    function apply(mode) {
      root.setAttribute("data-theme", mode);
      if (btn) btn.textContent = mode === "dark" ? "Light" : "Dark";
    }
    apply(initial);
    if (btn) {
      btn.addEventListener("click", function () {
        var next = root.getAttribute("data-theme") === "dark" ? "light" : "dark";
        apply(next);
        try { localStorage.setItem("adm-theme", next); } catch (e) {}
      });
    }
    var tabs = document.querySelectorAll(".adm-showcase-tab");
    var panes = document.querySelectorAll(".adm-showcase-pane");
    var cta = document.getElementById("adm-showcase-cta");
    tabs.forEach(function (tab) {
      tab.addEventListener("click", function () {
        var id = tab.getAttribute("data-pane");
        tabs.forEach(function (t) { t.setAttribute("aria-selected", t === tab ? "true" : "false"); });
        panes.forEach(function (p) { p.classList.toggle("is-active", p.getAttribute("data-pane") === id); });
        if (cta) {
          cta.textContent = tab.getAttribute("data-cta-label") || "";
          cta.setAttribute("href", tab.getAttribute("data-cta-href") || "#");
        }
      });
    });
  })();
</script>
:::

I build open-source tools for research, decision-making, journalism, and creative work with AI. Find me on [GitHub](https://github.com/lavallee), [X](https://x.com/lavallee), and [LinkedIn](https://www.linkedin.com/in/marclavallee); the studio lives at [Lyra Forge](https://www.lyra-forge.com) and [Lyra-TK](https://www.lyra-tk.com). [Release log ↓](#december-2026)

::: html #project-catalog
<!-- lf:catalog -->
<div class="catalog-group">
  <div class="catalog-group-head">
    <h3>Collaborate with agents</h3>
    <p>Shared canvases, artifacts, and visualizations you and your agents edit together.</p>
  </div>
  <div class="catalog-grid">
    <div class="tool-item">
      <a class="tool-name" href="https://lavallee.github.io/toucan/">toucan</a>
      <p class="tool-desc">An infinite canvas in the browser that you edit by hand while your agents edit it beside you. <a class="tool-inline-link" href="https://lavallee.github.io/toucan/">Site</a> · <a class="tool-inline-link" href="https://lavallee.github.io/toucan/explorer.html">Demo</a> · <a class="tool-inline-link" href="https://github.com/lavallee/toucan">Source</a></p>
      <p class="tool-ext">with <a href="https://github.com/lavallee/toucan-source-daymark">toucan-source-daymark</a></p>
    </div>
    <div class="tool-item">
      <a class="tool-name" href="https://lavallee.github.io/leyline/">leyline</a>
      <p class="tool-desc">The working parts for tools where people and coding agents share a document: chat, providers, conversations, proposals, activity. <a class="tool-inline-link" href="https://lavallee.github.io/leyline/">Site</a> · <a class="tool-inline-link" href="https://github.com/lavallee/leyline">Source</a></p>
    </div>
    <div class="tool-item">
      <a class="tool-name" href="https://lavallee.github.io/artoo/">artoo</a>
      <p class="tool-desc">Self-contained HTML mini-sites that pair a presentation with the research behind it. <a class="tool-inline-link" href="https://lavallee.github.io/artoo/">Site</a> · <a class="tool-inline-link" href="https://github.com/lavallee/artoo">Source</a></p>
      <p class="tool-ext">with <a href="https://github.com/lavallee/artoo-mermaid">artoo-mermaid</a></p>
    </div>
    <div class="tool-item">
      <a class="tool-name" href="https://lavallee.github.io/vizier/">vizier</a>
      <p class="tool-desc">A graphics desk for you and your coding agent: explore a table, show a finding in the right chart, and critique the result. <a class="tool-inline-link" href="https://lavallee.github.io/vizier/">Site</a> · <a class="tool-inline-link" href="https://lavallee.github.io/vizier/playground.html">Demo</a> · <a class="tool-inline-link" href="https://github.com/lavallee/vizier">Source</a></p>
    </div>
    <div class="tool-item">
      <a class="tool-name" href="https://lavallee.github.io/des/">des</a>
      <p class="tool-desc">An audience-aware design practice for operator tools, public data, editorial and marketing sites. <a class="tool-inline-link" href="https://lavallee.github.io/des/">Site</a> · <a class="tool-inline-link" href="https://github.com/lavallee/des">Source</a></p>
    </div>
    <div class="tool-item">
      <a class="tool-name" href="https://lavallee.github.io/copycat/">copycat</a>
      <p class="tool-desc">Edit a web page where you read it, and save the change to its Markdown, HTML or TSX source. <a class="tool-inline-link" href="https://lavallee.github.io/copycat/">Site</a> · <a class="tool-inline-link" href="https://github.com/lavallee/copycat">Source</a></p>
    </div>
  </div>
</div>
<div class="catalog-group">
  <div class="catalog-group-head">
    <h3>Do better research &amp; work with data</h3>
    <p>Gather verifiable evidence, navigate dataset pitfalls, and ship hash-pinned tables.</p>
  </div>
  <div class="catalog-grid">
    <div class="tool-item">
      <a class="tool-name" href="https://lavallee.github.io/flip/">flip</a>
      <p class="tool-desc">Plain-file research notebooks that people and agents keep together, with every claim tied to its captured source. <a class="tool-inline-link" href="https://lavallee.github.io/flip/">Site</a> · <a class="tool-inline-link" href="https://lavallee.github.io/flip/demo.html">Demo</a> · <a class="tool-inline-link" href="https://github.com/lavallee/flip">Source</a></p>
      <p class="tool-ext">with <a href="https://lavallee.github.io/flip-examples/">flip-examples</a></p>
    </div>
    <div class="tool-item">
      <a class="tool-name" href="https://lavallee.github.io/stringer/">stringer</a>
      <p class="tool-desc">A reporter&#x27;s workbench for investigating one question at a time, over flip notebooks. <a class="tool-inline-link" href="https://lavallee.github.io/stringer/">Site</a> · <a class="tool-inline-link" href="https://github.com/lavallee/stringer">Source</a></p>
    </div>
    <div class="tool-item">
      <a class="tool-name" href="https://lavallee.github.io/flip-genealogy/">flip-genealogy</a>
      <p class="tool-desc">Family history in plain files: every parent link graded by its evidence, with a browsable tree, GEDCOM and a book. <a class="tool-inline-link" href="https://lavallee.github.io/flip-genealogy/">Site</a> · <a class="tool-inline-link" href="https://lavallee.github.io/flip-genealogy/demo-tree.html">Demo</a> · <a class="tool-inline-link" href="https://github.com/lavallee/flip-genealogy">Source</a></p>
    </div>
    <div class="tool-item">
      <a class="tool-name" href="https://lavallee.github.io/aldus/">aldus</a>
      <p class="tool-desc">Set a researched family history as a printed book, with its records and its sources. <a class="tool-inline-link" href="https://lavallee.github.io/aldus/">Site</a> · <a class="tool-inline-link" href="https://github.com/lavallee/aldus">Source</a></p>
    </div>
    <div class="tool-item">
      <a class="tool-name" href="https://lavallee.github.io/tycho/">tycho</a>
      <p class="tool-desc">Print-quality maps for family history, from a short YAML file. <a class="tool-inline-link" href="https://lavallee.github.io/tycho/">Site</a> · <a class="tool-inline-link" href="https://github.com/lavallee/tycho">Source</a></p>
    </div>
    <div class="tool-item">
      <a class="tool-name" href="https://kickstand.fyi/">kickstand</a>
      <p class="tool-desc">A shared reference for what people and agents have learned about public datasets. <a class="tool-inline-link" href="https://kickstand.fyi/">Site</a> · <a class="tool-inline-link" href="https://github.com/lavallee/kickstand">Source</a></p>
      <p class="tool-ext">with <a href="https://kickstand.fyi/directory/">kickstand-directory</a></p>
    </div>
  </div>
</div>
<div class="catalog-group">
  <div class="catalog-group-head">
    <h3>Track work &amp; internal knowledge</h3>
    <p>Keep your agents aligned with your commitments, plans, and vault.</p>
  </div>
  <div class="catalog-grid">
    <div class="tool-item">
      <a class="tool-name" href="https://lavallee.github.io/daymark/">daymark</a>
      <p class="tool-desc">Tasks, plans, recurrence, and durable reminders for people and their agents, in one local file. <a class="tool-inline-link" href="https://lavallee.github.io/daymark/">Site</a> · <a class="tool-inline-link" href="https://github.com/lavallee/daymark">Source</a></p>
    </div>
    <div class="tool-item">
      <a class="tool-name" href="https://lavallee.github.io/eno/">eno</a>
      <p class="tool-desc">Structural intelligence and gardening for your Obsidian vault, over CLI, MCP and HTTP. <a class="tool-inline-link" href="https://lavallee.github.io/eno/">Site</a> · <a class="tool-inline-link" href="https://github.com/lavallee/eno">Source</a></p>
    </div>
  </div>
</div>
<div class="catalog-group">
  <div class="catalog-group-head">
    <h3>Manage &amp; transfer agent skills</h3>
    <p>Choose, evaluate, and hand over skills, and borrow what transfers.</p>
  </div>
  <div class="catalog-grid">
    <div class="tool-item">
      <a class="tool-name" href="https://lavallee.github.io/spindle/">spindle</a>
      <p class="tool-desc">Choose, hand over, evaluate, and track the skills coding agents use. <a class="tool-inline-link" href="https://lavallee.github.io/spindle/">Site</a> · <a class="tool-inline-link" href="https://lavallee.github.io/spindle/explorer.html">Demo</a> · <a class="tool-inline-link" href="https://github.com/lavallee/spindle">Source</a></p>
    </div>
    <div class="tool-item">
      <a class="tool-name" href="https://lavallee.github.io/yoinker/">yoinker</a>
      <p class="tool-desc">Understand how an outside tool or idea works, then borrow, try, track or reject what transfers. <a class="tool-inline-link" href="https://lavallee.github.io/yoinker/">Site</a> · <a class="tool-inline-link" href="https://github.com/lavallee/yoinker">Source</a></p>
    </div>
  </div>
</div>
<div class="catalog-group">
  <div class="catalog-group-head">
    <h3>Run AI infrastructure &amp; operations</h3>
    <p>Route models, track spend and quotas, run GPUs, and audit what agents actually did.</p>
  </div>
  <div class="catalog-grid">
    <div class="tool-item">
      <a class="tool-name" href="https://lavallee.github.io/somm/">somm</a>
      <p class="tool-desc">A local meter and memory for your model calls: telemetry, routing, quotas, and which model fits which job. <a class="tool-inline-link" href="https://lavallee.github.io/somm/">Site</a> · <a class="tool-inline-link" href="https://lavallee.github.io/somm/simulator.html">Demo</a> · <a class="tool-inline-link" href="https://github.com/lavallee/somm">Source</a></p>
    </div>
    <div class="tool-item">
      <a class="tool-name" href="https://lavallee.github.io/gipper/">gipper</a>
      <p class="tool-desc">Run GPU jobs across cloud markets from one file: whole-job estimates, collected results, verified teardown. <a class="tool-inline-link" href="https://lavallee.github.io/gipper/">Site</a> · <a class="tool-inline-link" href="https://github.com/lavallee/gipper">Source</a></p>
    </div>
    <div class="tool-item">
      <a class="tool-name" href="https://lavallee.github.io/milton/">milton</a>
      <p class="tool-desc">Understand what your coding agents actually did: graded findings from transcripts, receipts, ledgers and git. <a class="tool-inline-link" href="https://lavallee.github.io/milton/">Site</a> · <a class="tool-inline-link" href="https://lavallee.github.io/milton/analyzer.html">Demo</a> · <a class="tool-inline-link" href="https://github.com/lavallee/milton">Source</a></p>
    </div>
    <div class="tool-item">
      <a class="tool-name" href="https://lavallee.github.io/chip/">chip</a>
      <p class="tool-desc">Find where code should decide and where a model should, on production evidence, with a receipt for every call. <a class="tool-inline-link" href="https://lavallee.github.io/chip/">Site</a> · <a class="tool-inline-link" href="https://github.com/lavallee/chip">Source</a></p>
      <p class="tool-ext">with <a href="https://lavallee.github.io/chip/#socket">chipsocket</a></p>
    </div>
  </div>
</div>
<div class="catalog-group">
  <div class="catalog-group-head">
    <h3>Smaller tools</h3>
  </div>
  <div class="catalog-grid">
    <div class="tool-item">
      <a class="tool-name" href="https://github.com/lavallee/pallet">pallet</a>
      <p class="tool-desc">Local-first dataset acquisition: capture the bytes, shape a documented table, publish hash-pinned releases.</p>
    </div>
    <div class="tool-item">
      <a class="tool-name" href="https://github.com/lavallee/datasette-dossier">datasette-dossier</a>
      <p class="tool-desc">Readable, themeable profile pages for the people, places and things in a Datasette database.</p>
    </div>
    <div class="tool-item">
      <a class="tool-name" href="https://github.com/lavallee/llm-bingo">llm-bingo</a>
      <p class="tool-desc">Bingo for LLM-isms, scored against your own Claude transcripts.</p>
    </div>
  </div>
</div>
<!-- /lf:catalog -->

<div class="marketplace-box">
  <p class="marketplace-box-title">Install in Claude Code or Codex</p>
  <p>Add the <a href="https://github.com/lyra-forge/marketplace">Lyra Forge plugin marketplace</a> once, then install whichever tools you want inside your harness.</p>
  <div class="marketplace-cmds">
    <div class="marketplace-cmd-row">
      <span class="marketplace-cmd-label">Claude Code</span>
      <div class="marketplace-cmd-bar">
        <code>/plugin marketplace add lyra-forge/marketplace</code>
        <button class="copy-btn" type="button" aria-label="Copy Claude Code command" data-copy="/plugin marketplace add lyra-forge/marketplace">
          <svg viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="5.5" y="5.5" width="8" height="8" rx="1.5"/><path d="M10.5 5.5V3.5a1 1 0 0 0-1-1h-6a1 1 0 0 0-1 1v6a1 1 0 0 0 1 1h2"/></svg>
        </button>
      </div>
    </div>
    <div class="marketplace-cmd-row">
      <span class="marketplace-cmd-label">Codex</span>
      <div class="marketplace-cmd-bar">
        <code>codex plugin marketplace add lyra-forge/marketplace</code>
        <button class="copy-btn" type="button" aria-label="Copy Codex command" data-copy="codex plugin marketplace add lyra-forge/marketplace">
          <svg viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="5.5" y="5.5" width="8" height="8" rx="1.5"/><path d="M10.5 5.5V3.5a1 1 0 0 0-1-1h-6a1 1 0 0 0-1 1v6a1 1 0 0 0 1 1h2"/></svg>
        </button>
      </div>
    </div>
  </div>
</div>

<script>
  (function () {
    var copyIcon = '<svg viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="5.5" y="5.5" width="8" height="8" rx="1.5"/><path d="M10.5 5.5V3.5a1 1 0 0 0-1-1h-6a1 1 0 0 0-1 1v6a1 1 0 0 0 1 1h2"/></svg>';
    var checkIcon = '<svg viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M3.5 8.5l3 3 6-6.5"/></svg>';
    document.querySelectorAll('.copy-btn[data-copy]').forEach(function (btn) {
      btn.addEventListener('click', function () {
        var text = btn.getAttribute('data-copy');
        if (!text || !navigator.clipboard) return;
        navigator.clipboard.writeText(text).then(function () {
          btn.setAttribute('data-copied', 'true');
          btn.innerHTML = checkIcon;
          setTimeout(function () {
            btn.removeAttribute('data-copied');
            btn.innerHTML = copyIcon;
          }, 1600);
        });
      });
    });
  })();
</script>
:::

## December 2026

**Dec 31 — [flip-genealogy v0.8.0](https://github.com/lavallee/flip-genealogy/releases/tag/v0.8.0).** One birth in a family tree cites two pages of the same register. Both citations stay in the original file when you import the tree. The [GEDCOM preview](https://lavallee.github.io/flip-genealogy/#preview) now points to each one. After upgrading, run `flipgen import-gedcom FILE --diff --json` again before approving an import. [Code](https://github.com/lavallee/flip-genealogy) · [Docs](https://lavallee.github.io/flip-genealogy/)

**Dec 27 — [flip-genealogy v0.7.0](https://github.com/lavallee/flip-genealogy/releases/tag/v0.7.0).** You have the index entry. Did you ever see the original? `flipgen rel lack` records what’s missing and where to look. `flipgen evidence` shows which parent links to check first and how many ancestors depend on each one. [Code](https://github.com/lavallee/flip-genealogy) · [Docs](https://lavallee.github.io/flip-genealogy/)

**Dec 27 — [flip-genealogy v0.6.0](https://github.com/lavallee/flip-genealogy/releases/tag/v0.6.0).** The [archive guide](https://lavallee.github.io/flip-genealogy/archives/) covers 265 sources in 79 countries and nations. It shows how to test a search and where records can slip through. If you imported a GEDCOM file with an earlier version, check people with no dates before sharing a tree. They may be living. [Code](https://github.com/lavallee/flip-genealogy) · [Docs](https://lavallee.github.io/flip-genealogy/)

**Dec 24: [daymark v0.16.0](https://github.com/lavallee/daymark/releases/tag/v0.16.0).** `daymark find TEXT --project ID` searches one project's tasks, and a mistyped command now names the one to run instead of listing all of them. Both come from counting what agents got wrong over four days of sessions. No schema change. [Code](https://github.com/lavallee/daymark) · [Docs](https://lavallee.github.io/daymark/)

**Dec 24: [flip-genealogy v0.5.0](https://github.com/lavallee/flip-genealogy/releases/tag/v0.5.0).** `flipgen status PERSON` and `flipgen frontier PERSON` follow one person's ancestors: how far back the line goes, how much of it is documented without a break, and what would strengthen it. [Code](https://github.com/lavallee/flip-genealogy) · [Docs](https://lavallee.github.io/flip-genealogy/)

**Dec 24: [flip-genealogy v0.4.0](https://github.com/lavallee/flip-genealogy/releases/tag/v0.4.0).** Fixes a privacy bug, so upgrade before sharing a file: someone added without being marked as living was exported to GEDCOM as dead, with their birth date. `flipgen check` and every export now warn about people who may be living. New commands list the records a person's own dates say should exist (`flipgen gaps`) and the witnesses who recur beside a family (`flipgen associates`). [Code](https://github.com/lavallee/flip-genealogy) · [Docs](https://lavallee.github.io/flip-genealogy/)

**Dec 24: [yoinker v0.6.0](https://github.com/lavallee/yoinker/releases/tag/v0.6.0).** Adds a guide to crediting the sources a project borrowed from: how to tell a debt from a comparison, where to look for ones nobody wrote down, and how to state them in a README. `credits.py` lists sources a repository names as an influence but does not credit. It is a first pass and misses debts worded in other ways. READMEs across these projects now have Credits sections. [Code](https://github.com/lavallee/yoinker) · [Docs](https://lavallee.github.io/yoinker/)

**Dec 24: [somm v0.35.1](https://github.com/lavallee/somm/releases/tag/v0.35.1).** Counts ChatGPT's newer usage-limit error as a quota event, refreshes the bundled price list, and ships LiteLLM's MIT license beside the price data derived from it. [Code](https://github.com/lavallee/somm) · [Docs](https://lavallee.github.io/somm/)

**Dec 22: [flip-genealogy v0.3.0](https://github.com/lavallee/flip-genealogy/releases/tag/v0.3.0).** Adds many people, sources, events and links from one checked file (`flipgen apply`), drafts events from dates left in notes, exports GEDCOM 5.5.1 for services that do not read 7.0, and builds a family site and a book. [Code](https://github.com/lavallee/flip-genealogy) · [Docs](https://lavallee.github.io/flip-genealogy/)

**Dec 17: [Spindle v0.12.2](https://github.com/lavallee/spindle/releases/tag/v0.12.2).** Houses can set a bounded deadline for optional query expansion. The default is unchanged, and ordinary search still works if expansion times out. [Code](https://github.com/lavallee/spindle) · [Docs](https://lavallee.github.io/spindle/)

**Dec 16 — [chip v0.4.1](https://github.com/lavallee/chip/releases/tag/v0.4.1) &amp; [chipsocket v0.3.0](https://github.com/lavallee/chipsocket/releases/tag/v0.3.0).** Hardened package-root confinement, receipt immutability, thread-safe sinks, `--socket` CLI filtering, and `chipsocket by-band`. Refreshed [lavallee.github.io/chip](https://lavallee.github.io/chip/) onto the Admiralty design system with an interactive 5-use-case explorer (same-event dedup, support ticket triage, PR risk gate, Phase 0 invoice screening, and regulatory/CVE watchdog), a side-by-side [comparison vs. routers &amp; DSPy](https://lavallee.github.io/chip/vs-routers.html), and a runnable offline `examples/support_triage.py` loop that learns score cuts from receipts. [chip](https://github.com/lavallee/chip) · [chipsocket](https://github.com/lavallee/chipsocket) · [Use Cases](https://lavallee.github.io/chip/#use-cases)

**Dec 15 — [vizier v0.5.1](https://github.com/lavallee/vizier/releases/tag/v0.5.1) and a new playground.** The [playground](https://lavallee.github.io/vizier/playground.html) now runs the real vizier package in your browser: paste a table, say what you want to show, and get the verdict, the ranked charts drawn from your rows and their honesty notes; explore a table; or drop a chart to critique. 0.5.1 fixes a sentence that could splice two series' numbers together, answers "which district…?" questions on the dimension asked, and checks compound claims ("rose through 2022 and fell in 2023") part by part. [Code](https://github.com/lavallee/vizier) · [Playground](https://lavallee.github.io/vizier/playground.html)

**Dec 15 — [vizier v0.5.0](https://github.com/lavallee/vizier/releases/tag/v0.5.0).** Back to the job: explore a table, show a finding, judge the result. `vizier show --for "your claim"` now checks the claim against the rows and says plainly when they don't bear it out, then draws what the claim needs — the claimed series highlighted, growth as percent change, a gap as a difference. `vizier analyze` becomes an honesty critic with 38 checks (truncated baselines, dual axes, inverted axes, binning, labelling), and `review-spec` gives agents JSON-Patch fixes for the Vega-Lite charts they make. On a new 35-case benchmark the headline score goes from 0.46 to 0.97. [Code](https://github.com/lavallee/vizier) · [Docs](https://lavallee.github.io/vizier/)

**Dec 13 — Interactive browser demos & unified Admiralty brochure sites.** All ten flagship tool sites now share the Admiralty day / Night Watch dark visual system, dedicated architectural comparison pages (`vs-*.html` / `methodology.html`), and zero-login browser demos: `vizier`'s local SVG dropzone critic, `milton`'s local `.jsonl` exhaust analyzer, `somm`'s Routing & Budget Simulator, `spindle`'s Skill-Routing & Token-Budget Explorer, `toucan`'s zero-key Simulate Agent Co-Edit canvas, and `flip`'s Claim→Source Evidence Explorer.

**Dec 12 — [somm v0.34.0–v0.34.2](https://github.com/lavallee/somm/releases/tag/v0.34.2).** Adds `somm demo` (zero-API-key 3-call replay with simulated 429 fallback into an inspectable SQLite ledger), distills the README into modular `docs/`, adds `llms.txt`, and ships `simulator.html` and `vs-litellm.html`. [Code](https://github.com/lavallee/somm) · [Docs](https://lavallee.github.io/somm/) · [Simulator](https://lavallee.github.io/somm/simulator.html)

**Dec 12 — [milton v0.2.2–v0.2.3](https://github.com/lavallee/milton/releases/tag/v0.2.3).** Adds zero-config `--sample` mode (`uvx --from milton-ai milton report --sample`) with bundled synthetic Claude Code, Codex, and Pi exhaust, `py.typed`, `llms.txt`, a client-side `.jsonl` browser analyzer, and `vs-ccusage.html`. [Code](https://github.com/lavallee/milton) · [Docs](https://lavallee.github.io/milton/) · [Analyzer](https://lavallee.github.io/milton/analyzer.html)

**Dec 12 — [vizier v0.4.1](https://github.com/lavallee/vizier/releases/tag/v0.4.1).** Adds `vizier --version`, syncs all 19 live MCP tools, ships a deterministic Before/After Critique & Repair + Machado-2009 CVD SVG proof, a client-side SVG dropzone playground, `methodology.html`, and `llms.txt`. [Code](https://github.com/lavallee/vizier) · [Docs](https://lavallee.github.io/vizier/) · [Playground](https://lavallee.github.io/vizier/playground.html)

**Dec 12 — [artoo v0.12.1](https://github.com/lavallee/artoo/releases/tag/v0.12.1).** Adds a zero-JS Self-Verifying Provenance Drawer (`--no-provenance-drawer` opt-out) to generated HTML articles and collections, a 3-artifact examples gallery (`minimal-report`, `evidence-brief`, `architecture-guide`), and `vs-quarto.html`. [Code](https://github.com/lavallee/artoo) · [Docs](https://lavallee.github.io/artoo/)

**Dec 12 — [daymark v0.11.1–v0.11.2](https://github.com/lavallee/daymark/releases/tag/v0.11.2).** Adds a 1-command seeded SQLite 2-agent + human unlock handoff demo (`examples/agent-handoff.sh`), refreshed `llms.txt`, an interactive 3-step handoff stepper, `vs-beads-and-linear.html`, and an OIDC PyPI publish workflow. [Code](https://github.com/lavallee/daymark) · [Docs](https://lavallee.github.io/daymark/)

**Dec 12 — [leyline v0.10.0](https://github.com/lavallee/leyline/releases/tag/v0.10.0).** First GitHub Release. Adds zero-dependency `EventStreamInspector` React drawer + live browser SSE simulator, zero-key MCP tool-approval and provider-swap examples, `docs/wire-protocol.md`, `vs-vercel-ai-sdk.html`, and `llms.txt`. [Code](https://github.com/lavallee/leyline) · [Docs](https://lavallee.github.io/leyline/)

**Dec 8 — [daymark v0.11.0](https://github.com/lavallee/daymark/releases/tag/v0.11.0).** Adds a `product` management preset with parked `triage`, `backlog`, and `icebox` stages so incoming features, bugs, pitches, and research stay out of `ready` and `Today`, alongside active stages (`shaping`, `ready`, `building`, `review`, `shipped`, `dropped`) and `horizon`, `appetite`, `impact`, `area`, and `source` fields. New verbs cover the loop: `daymark intake` captures straight into `triage`, `daymark triage` disposes items in one step, and `daymark roadmap PROJECT` (also via MCP `daymark_view`) renders the triage queue, Now/Next/Later/Icebox/Shipped lanes, initiatives, releases, and health counts. [Code](https://github.com/lavallee/daymark) · [Docs](https://lavallee.github.io/daymark/)

**Dec 7 — [yoinker v0.5.0](https://github.com/lavallee/yoinker/releases/tag/v0.5.0).** Adds an optional `transfers` array to the `yoinker.assessment/v1` record header and `record.py transfers PATH... [--write]` to track concrete transfers alongside an assessment. [Code](https://github.com/lavallee/yoinker) · [Site](https://lavallee.github.io/yoinker/)

**Dec 7 — [daymark v0.10.0](https://github.com/lavallee/daymark/releases/tag/v0.10.0).** Personal planning overlays (`daymark overlay set|list|clear`) keep per-actor private `planned`, `focus`, and `note` state separate from shared tasks. Projects gain optional per-project roles (`owner`, `editor`, `viewer`) via `daymark project share|unshare|members`, and `daymark sync pull --since CURSOR` / `push` add conflict-aware incremental multi-machine sync that surfaces per-entity version conflicts instead of silently overwriting diverged edits. Ready `answer` commitments in workspace `rev` now surface in `inbox --for PERSON`. No schema change (stays on schema 7). [Code](https://github.com/lavallee/daymark) · [Docs](https://lavallee.github.io/daymark/)

**Dec 7 — [spindle v0.11.0](https://github.com/lavallee/spindle/releases/tag/v0.11.0).** Adds a reusable isolated-worktree ablation runner (`spindle eval matrix run-case`). [Code](https://github.com/lavallee/spindle) · [Docs](https://lavallee.github.io/spindle/)

**Dec 7 — [daymark v0.9.0](https://github.com/lavallee/daymark/releases/tag/v0.9.0).** One-way schema upgrade (schema 6 → 7; back up with `daymark backup` before opening). Adds an actor directory (`daymark actor add|list`) with separate accountable assignee vs. delegate (`--delegate`), derived `whose_move`, and alias-aware resolution; core work fields for actual duration, `parked` status, structured waiting/nudge tracking, and daily capacity records (`daymark day`); typed asks, revocable standing grants (`daymark grant`, `answer --make-standing`), propose-only policies, and backward-dated preparation proposals (`daymark prepare`); opening/close/maintenance rituals; and `daymark inbox --all-workspaces`. [Code](https://github.com/lavallee/daymark) · [Docs](https://lavallee.github.io/daymark/)

**Dec 7 — [daymark v0.8.3](https://github.com/lavallee/daymark/releases/tag/v0.8.3).** Surfaces ready person-move tasks for their assignee or project lead in the inbox and digest with stable `t:WORKSPACE:TASK` keys, and adds a messaging-only authenticated HTTP listener, participant inbox/sent views, durable conversation receipts, and the `message` CLI without a schema migration. Also constrains the optional HTTP service's OpenTelemetry API version for compatibility with FastAPI. [Code](https://github.com/lavallee/daymark) · [Docs](https://lavallee.github.io/daymark/)

**Dec 7 — [spindle v0.10.0](https://github.com/lavallee/spindle/releases/tag/v0.10.0).** Adds `opencode` and `antigravity` as rules-only `spindle house` targets. [Code](https://github.com/lavallee/spindle) · [Docs](https://lavallee.github.io/spindle/)

**Dec 6 — [somm v0.31.1](https://github.com/lavallee/somm/releases/tag/v0.31.1).** Pruned `somm-skill`'s `SKILL.md` by 59% (23.3 KB to 9.5 KB) while keeping 1.000 train and held-out scores, added a Ruff `TID251` (`banned-api`) snippet so downstream repos can ban raw provider SDKs in CI, removed a stale candidate snapshot, and upgraded `filelock` to `4.3.3` to clear `pip-audit` CVEs. [Code](https://github.com/lavallee/somm) · [Docs](https://lavallee.github.io/somm/)

**Dec 6 — [spindle v0.9.0](https://github.com/lavallee/spindle/releases/tag/v0.9.0).** Adds distillation and audit tooling: `spindle eval distill inventory` for repo-wide unstructured prose inventories, `blind-diff` for deterministic blinded diff/artifact sanitization, and `audit-reads` for transcript file-read and leak audits (plus `opened_files` aggregation in minimalism receipts). The distillation gate now clusters standard errors by case (CR1) when 5+ cases are present. [Code](https://github.com/lavallee/spindle) · [Docs](https://lavallee.github.io/spindle/)

**Dec 5 — [somm v0.31.0](https://github.com/lavallee/somm/releases/tag/v0.31.0).** Live quota windows: `somm plans --refresh-codex` reads the active Codex login's quota with seat attestation, while Claude Code subscription windows and Fab Claude receipts bind to the active seat via account-scoped keys. Ollama gains per-model residency (`ollama_keep_alive_by_model`), native phase timings in `routing_json`, and per-request embedding timeouts (`SommInputTooLong` on context-length rejections). OpenRouter moves reasoning settings into its native `reasoning` object, and `somm_core.config.load(..., allow_unbound_registry=False)` restricts workspace writers to existing bindings. Schema moves to 31. [Code](https://github.com/lavallee/somm) · [Docs](https://lavallee.github.io/somm/)

**Dec 5 — [spindle v0.8.1–v0.8.3](https://github.com/lavallee/spindle/releases).** Evaluation statistics and freshness fixes. [v0.8.1](https://github.com/lavallee/spindle/releases/tag/v0.8.1) fixes `spindle lab freshness --max-age-days 0` so it flags every evaluated crutch instead of falling back to defaults. [v0.8.2](https://github.com/lavallee/spindle/releases/tag/v0.8.2) adds `repeats` to eval manifests, paired statistics (`paired_mean_delta`, SE, one-sided 95% bounds), and opt-in `decision = "lower-bound"` promotion and regression gates. [v0.8.3](https://github.com/lavallee/spindle/releases/tag/v0.8.3) clusters split standard errors by case (CR1) when a split has 5+ cases so correlated repeats do not produce optimistic bounds. [Code](https://github.com/lavallee/spindle) · [Docs](https://lavallee.github.io/spindle/)

**Dec 4 — [spindle v0.8.0](https://github.com/lavallee/spindle/releases/tag/v0.8.0).** Automated blend promotion (`spindle lab promote`): runs the candidate's paired held-out evaluation, promotes on pass via `borrow` or `adopt`, runs a post-promotion regression check, and rolls back automatically on failure — while holding any candidate that touches a `boundary` house rule for its named owner. Adds model profiles (`spindle.model-profile/v1`), retest triggers (`spindle lab models check` and `retest run`), and `spindle lab freshness`. [Code](https://github.com/lavallee/spindle) · [Docs](https://lavallee.github.io/spindle/)

**Dec 4 — [spindle v0.7.0](https://github.com/lavallee/spindle/releases/tag/v0.7.0).** Adds `spindle receipts` (`spindle-lab receipts`): a read-only join across job runner records, per-host `spindle house status` (locally or over SSH), and `usage.jsonl` outcomes. Reports coverage per host and harness, success/failure rates, verdicts, cost, and observation gaps under `spindle.receipts/v1`. [Code](https://github.com/lavallee/spindle) · [Docs](https://lavallee.github.io/spindle/)

**Dec 4 — [spindle v0.6.0](https://github.com/lavallee/spindle/releases/tag/v0.6.0).** Splits the selector, control plane, and lab into separately runnable CLIs (`spindle-select`, `spindle-ctl`, `spindle-lab`), publishes JSON Schemas for Spindle records (`spindle schema`), adds `spindle house init` and `spindle blend`, and makes `spindle report` idempotent. Breaking: turns the judge into a contract (`spindle-judge-<name>` or built-in `somm`, defaulting to lexical) and removes the old hosted judge. [Code](https://github.com/lavallee/spindle) · [Docs](https://lavallee.github.io/spindle/)

**Dec 4 — [spindle v0.5.0](https://github.com/lavallee/spindle/releases/tag/v0.5.0).** Adds Pi and oh-my-pi as rules-only `spindle house setup` targets, extends `spindle house status --json` to track hand-written text around the house block, and rewrites the documentation around the house, catalog, and per-task selection. Breaking: archives the old `broker`, `gate`, `ingest`, `scout`, `fleet`, and `acquisitions` subcommands out of the open core. [Code](https://github.com/lavallee/spindle) · [Docs](https://lavallee.github.io/spindle/)

**Dec 4 — [yoinker v0.4.0](https://github.com/lavallee/yoinker/releases/tag/v0.4.0).** Adds machine-readable record headers, JSON Schemas for leads and assessments, and `record.py` commands (`validate`, `migrate`, `set`, `link-lead`, `reopen`). The paired held-out evaluation has not been run for this release. [Code](https://github.com/lavallee/yoinker) · [Site](https://lavallee.github.io/yoinker/)

**Dec 3 — [somm v0.30.1](https://github.com/lavallee/somm/releases/tag/v0.30.1).** Codex workspace jobs now reject nonboolean network permissions before launch. Omitting the permission keeps network access off. This patch also refreshes bundled model prices. [Code](https://github.com/lavallee/somm) · [Docs](https://lavallee.github.io/somm/)

**Dec 2 — [toucan v0.26.0](https://github.com/lavallee/toucan/releases/tag/v0.26.0).** Press **C** on selected shapes to start a comment, or change the shortcut in Appearance. Keep typing and working in your own view while an agent edits. **Show changes** jumps to the latest edit when you ask. Threads show whether the agent is working, needs your input, or has finished. **Bulk close** clears finished or inactive threads. [Code](https://github.com/lavallee/toucan) · [Docs](https://lavallee.github.io/toucan/tour.html#start-parallel-comment-threads)

**Dec 2 — [Flip v0.28.0](https://github.com/lavallee/flip/releases/tag/v0.28.0).** New notebooks use Open Knowledge Format v0.3. Existing notebooks can keep their version, and `flip migrate --dry-run` previews an optional upgrade. The updated Flip site leads with installation, sample findings, and an upgrade guide. [Code](https://github.com/lavallee/flip) · [Docs](https://github.com/lavallee/flip/blob/v0.28.0/docs/okf-v03.md)

**Dec 01 — [toucan v0.24.0–v0.25.1](https://github.com/lavallee/toucan/releases).** Diagrams and figures that look like they belong on a page. In 0.24.0, a diagram engine such as [open-diagram](https://github.com/lukendeasy/open-diagram) can lay a spec out and toucan draws it, then turns a person's drags, renames and new arrows back into edits to the spec. Kit shapes draw richer pieces from a JSON template, and you can design one by drawing it from ordinary boxes and baking it. In 0.25.0, the Admiralty palette draws a canvas the way an Admiralty chart is drawn: one navy ink, area tints for categories, a single magenta hot spot per figure, and solid and dotted lines for the person and the agent. It brings its own type (Source Sans 3, Instrument Serif, Fragment Mono), which SVG exports carry. Four kits come with it for title blocks, parts of a system, callouts and figures, and you can set a canvas's palette for everyone from its card on the index. 0.25.1 keeps the palette's type in exports of ordinary shapes, and tells an agent drawing on an Admiralty canvas how to colour there. [Code](https://github.com/lavallee/toucan) · [Docs](https://github.com/lavallee/toucan/blob/v0.25.1/docs/admiralty.md)

## November 2026

**Nov 26 — [toucan v0.23.0](https://github.com/lavallee/toucan/releases/tag/v0.23.0).** A tab left open across an upgrade used to keep running the old page, so new helpers failed in it with errors that didn't say why. Now each tab learns the server's build when it connects. After an upgrade it shows **toucan was updated · Reload**, and an agent's failed run in that tab names the cause. `toucan reload --all` reloads every open tab at once, headless pages included, and nothing is lost because the canvas is already saved. [Code](https://github.com/lavallee/toucan) · [Docs](https://lavallee.github.io/toucan/agents.html)

**Nov 26 — [toucan v0.22.1](https://github.com/lavallee/toucan/releases/tag/v0.22.1).** The canvas in the chat. `toucan mcp` is now an MCP App: in a host that shows them, such as Claude, an agent that opens or draws a canvas puts a live view of it in the conversation. When you rename a box in toucan, the picture in the chat updates within a couple of seconds, and the agent hears what you changed with its next call. The view has no network access of its own. It gets pictures through the host, so it works with the local stdio server and never sees the server's token. Also in this release: renditions, which are named, published pictures of part of a canvas that a document can include, and the Letterpress and Admiralty palettes. (0.22.0 was tagged but not published.) [Code](https://github.com/lavallee/toucan) · [Docs](https://lavallee.github.io/toucan/quickstart.html#the-canvas-in-the-chat)

**Nov 25 — [daymark v0.8.2](https://github.com/lavallee/daymark/releases/tag/v0.8.2).** Guarded question answers: pass the inbox question key to `daymark answer --if-question KEY` (or `question_key` in MCP) so an answer from an earlier inbox read conflicts if a replacement question is now open, while retrying an identical answer with the same operation ID returns its original receipt. No schema change. [Code](https://github.com/lavallee/daymark) · [Docs](https://lavallee.github.io/daymark/)

**Nov 25 — [somm v0.30.0](https://github.com/lavallee/somm/releases/tag/v0.30.0).** Ollama now resumes conversations after tool calls in the standard Somm history format and preserves function names on parallel out-of-order tool results. Adds a lightweight plan-window projection for routing and improves harness token accounting, streaming input estimates, and evaluation evidence handling. All six Somm distributions share version 0.30.0. [Code](https://github.com/lavallee/somm) · [Docs](https://lavallee.github.io/somm/)

**Nov 24 — [flip v0.27.0](https://github.com/lavallee/flip/releases/tag/v0.27.0).** Passage pins on any held source. `flip source passage pin` records the exact words a claim rests on — a quote or a line range, with the SHA-256 of the pinned words and of the copy they were read from, and which copy that was: the raw bytes or the extraction that produced them. A quote that is not in the held copy names its nearest match; `unpin` is refused while a claim cites the pin; a label whose words moved in a re-extraction can be re-anchored. Claims cite pins as `--source A3§label`, and doctor's excerpt checks now cover every source with held text. A recorded `--basis` on claim verification names the written rule a record was made under. [Code](https://github.com/lavallee/flip) · [Docs](https://lavallee.github.io/flip/)

**Nov 23 — [yoinker v0.3.0](https://github.com/lavallee/yoinker/releases/tag/v0.3.0).** Decision records. An assessment worth finding again is kept with the project it concerns (`docs/yoinker/` by default) or in a per-user store, and stays out of public repositories unless the user asks. A dependency-free helper finds an earlier record, opens a new one with a stable name, and pins a forge repository to its default-branch commit without cloning it. An append-only outcome log keeps a borrow that landed, a test result, an expiry or a reversal attached to the decision. The change retired a private service that had been the only place assessments lived; its 63 assessments moved into the projects they concern. [Code](https://github.com/lavallee/yoinker) · [Site](https://lavallee.github.io/yoinker/)

**Nov 23 — [vizier v0.4.0](https://github.com/lavallee/vizier/releases/tag/v0.4.0).** Look first, then show. A request to see data is now a good request: vizier ranks the ways to show it, draws the best ones, states the trade-offs, and when a sentence, a stat tile or a table would serve the reader better, says so and provides it beside any chart it can draw — it no longer answers with a refusal. `vizier explore` answers "what is in this table?" before there is a claim: a contact sheet of small static views with each field's oddities (round-number spikes, long tails, dominant values, likely missing-value codes) and missingness by field and group. Derisive wording softened where it was tone rather than substance. [Code](https://github.com/lavallee/vizier) · [Docs](https://lavallee.github.io/vizier/)

**Nov 23 — [toucan v0.21.0](https://github.com/lavallee/toucan/releases/tag/v0.21.0).** One Export menu for every way out of a canvas: a picture as SVG or PNG, the animated build, a file another tool reads, or what the diagram says in words. An exported SVG carries its title and that description inside it, and `toucan describe` prints the words, so an agent can check a diagram against what was asked without a picture. `toucan export OUT` writes any of them by the file's ending. Also fixes the first command on a canvas just made from a template seeing it empty. The description follows [open-diagram](https://github.com/lukendeasy/open-diagram) by Luke Deasy. [Code](https://github.com/lavallee/toucan) · [Docs](https://lavallee.github.io/toucan/agents.html)

**Nov 23 — [toucan v0.20.0](https://github.com/lavallee/toucan/releases/tag/v0.20.0).** Toucan draws systems maps: panels of tiles in columns, so twenty named parts fit where a flow chart held six. Any part can carry a state (live, being built, in trial, planned, retiring), shown by colour and by word, and the key lists only the states the picture uses. A long arrow travels round the outside instead of through a panel, and the diagram check now says what to run or change for each thing it finds. The form follows [open-diagram](https://github.com/lukendeasy/open-diagram) by Luke Deasy. [Code](https://github.com/lavallee/toucan) · [Gallery](https://lavallee.github.io/toucan/gallery.html)

**Nov 23 — [artoo v0.12.0](https://github.com/lavallee/artoo/releases/tag/v0.12.0).** A diagram has to say what it shows. `artoo verify` warns about a Mermaid diagram with no `accDescr:`, the description a screen reader says and an agent can check against the request. Code maps now write their own, from the same nodes and edges as the picture. Follows [open-diagram](https://github.com/lukendeasy/open-diagram) by Luke Deasy, where every picture carries a description built from its own data. [Code](https://github.com/lavallee/artoo) · [Docs](https://lavallee.github.io/artoo/)

**Nov 23 — [yoinker v0.2.0](https://github.com/lavallee/yoinker/releases/tag/v0.2.0).** Yoinker now covers the request that authorizes implementation: it assesses first, adopts only what the assessment supports, repeats the comparison after the change, and credits what it took. Assessing an artifact now means running its example inputs through your own system and comparing the results, since a local check that passes a worse result is the finding. The held-out comparison of the skill has still not been run. [Code](https://github.com/lavallee/yoinker) · [Site](https://lavallee.github.io/yoinker/)

**Nov 23 — [milton v0.2.0 and v0.2.1](https://github.com/lavallee/milton/releases).** Milton follows spend across machines. `milton fleet collect` scans each host on that host and copies back only the normalized store, a merged store joins cost to outcomes across hosts, and `milton serve --fleet` is a read-only dashboard and JSON API. Unpriced usage, such as subscription coding-agent sessions, can be valued at public list prices as labeled notional estimates. 0.2.0 was tagged but never reached PyPI; [v0.2.1](https://github.com/lavallee/milton/releases/tag/v0.2.1) is the same code, published. [Code](https://github.com/lavallee/milton)

**Nov 23 — [daymark v0.8.1](https://github.com/lavallee/daymark/releases/tag/v0.8.1).** Every `inbox` item carries a `key` that names the one thing to act on and stays the same while it waits, so a consumer that records handled keys, such as a message gateway, delivers each item once. Questions and answers also carry the question text and options. [Code](https://github.com/lavallee/daymark)

**Nov 22 — [flip v0.26.0](https://github.com/lavallee/flip/releases/tag/v0.26.0).** A failed fetch is no longer reported as a source that has gone. `flip source recheck` records `result: failed` with the error and leaves `last_checked` and any drift flag alone; tools that matched `gone` should match `failed`. Nothing already recorded is rewritten. [Code](https://github.com/lavallee/flip)

**Nov 22 — [flip v0.25.0](https://github.com/lavallee/flip/releases/tag/v0.25.0).** Answers and manuscripts keep their history. `flip question revise` saves a new version of an answer with the rulings then in force, `flip draft save` writes the next draft with a changelog and never overwrites an earlier one, and both refuse a save made against something that has since changed. `flip question assign` plans a piece of reporting on a question, and `flip question report` records what actually happened. [Code](https://github.com/lavallee/flip)

**Nov 21 — [daymark v0.8.0](https://github.com/lavallee/daymark/releases/tag/v0.8.0).** What needs you, and what can wait. `daymark inbox --for NAME` lists what is addressed to one actor: questions to answer, answers nobody has acted on, ready follow-ups and mentions. `daymark digest --for PERSON` shows what waits on a person and what others changed since their mark, and `followup --for WHO` addresses a follow-up to someone else. No schema change. [Code](https://github.com/lavallee/daymark) · [Docs](https://github.com/lavallee/daymark/blob/main/docs/agents.md#what-needs-you-and-what-can-wait)

**Nov 21 — [toucan v0.19.0](https://github.com/lavallee/toucan/releases/tag/v0.19.0).** The agent guide is split by topic. `AGENTS.md` is now a short guide to everyday canvas work, and the rest lives in five topic guides an agent reads when it needs them: CLI, editing, collaboration, plans and extensions. `toucan guide TOPIC` prints one, and the MCP server takes the topic too. [Code](https://github.com/lavallee/toucan) · [Agent guide](https://github.com/lavallee/toucan/blob/main/AGENTS.md)

**Nov 21 — [toucan v0.18.0](https://github.com/lavallee/toucan/releases/tag/v0.18.0).** A canvas now runs both ways at once. While an agent works, people can keep editing, selecting and commenting, and the agent hears what they did between its steps and builds on it rather than over it. A message sent mid-turn carries what's selected at that moment, and terminal and MCP agents get the same news with their next command. Agents hear each other's edits too, but not their own. Thanks to [Daniel Bachhuber](https://github.com/danielbachhuber), who asked for toucan to work full duplex. [Code](https://github.com/lavallee/toucan) · [Docs](https://lavallee.github.io/toucan/agents.html#what-people-do-while-you-work)

**Nov 20 — [toucan v0.17.0](https://github.com/lavallee/toucan/releases/tag/v0.17.0).** Publish screenshot revisions to a canvas, pin feedback to the exact image, and compare it with a revision linked in the producer’s reply. Producers can pull their pending notes through a CLI or a versioned API. Inspired by [Rounds by Kris Puckett](https://github.com/krispuckett/rounds). [Code](https://github.com/lavallee/toucan) · [Use cases and docs](https://lavallee.github.io/toucan/use-cases.html)

**Nov 19 — [artoo v0.11.0](https://github.com/lavallee/artoo/releases/tag/v0.11.0).** Artoo can now say where each rendered block came from: a source map marks every block with the file and lines that produced it (with each file's hash at build time), and `artoo edit` opens an artifact's pages for in-place editing. `[research] publish = false` keeps a private flip projection out of the page while its sources still travel with each block, and collection labels name pages in navigation and breadcrumbs. [Code](https://github.com/lavallee/artoo) · [Docs](https://lavallee.github.io/artoo/)

**Nov 19 — [artoo v0.10.4](https://github.com/lavallee/artoo/releases/tag/v0.10.4).** Small correctness patch: `&` is now escaped once, not twice — fixing headings like `News & Observer` in the on-this-page contents and link URLs with query strings.

**Nov 19 — [gipper v0.6.0](https://github.com/lavallee/gipper/releases/tag/v0.6.0).** Gipper can now run Runpod Serverless queue jobs alongside its existing Pod/SSH runner: deploy one reusable endpoint for successive jobs, or a temporary endpoint with verified cleanup, all through a provider-neutral lifecycle with append-only receipts. Non-idempotent creates and submissions are never retried automatically. Still stdlib-only; 116 tests across Python 3.12–3.14 plus live CUDA validation. [Code](https://github.com/lavallee/gipper) · [Docs](https://lavallee.github.io/gipper/)

**Nov 19 — [toucan v0.16.0](https://github.com/lavallee/toucan/releases/tag/v0.16.0).** Canvases get reflexes: things a canvas fixes by itself the moment they happen — a box whose text outgrew it, a frame that cuts off what it holds, an arrow through a box — each fix one undo step, and nothing runs while a person is dragging or typing. What no reflex can settle becomes an ask, and an agent can answer by teaching the canvas a new reflex. [Code](https://github.com/lavallee/toucan) · [Docs](https://lavallee.github.io/toucan/)

**Nov 19 — [daymark v0.7.0](https://github.com/lavallee/daymark/releases/tag/v0.7.0).** New verbs carry work between people and agents: `ask` puts a question with up to six options on a task, `answer` records the reply, `watch` blocks until another actor changes it, and `followup` leaves an agent task that becomes ready on a timer. `explore` now reports conditions whose advancing work finished after they were last assessed. No schema change. [Code](https://github.com/lavallee/daymark)

**Nov 18 — [daymark v0.6.0](https://github.com/lavallee/daymark/releases/tag/v0.6.0).** Daymark reviews agreed deadlines and outstanding replies on the person's local calendar day, recovers a previous agent's handoff with compact startup and a portable activity checkpoint, and generates workspace-specific launch configuration for Claude Code or Codex. [Code](https://github.com/lavallee/daymark)

**Nov 18 — [toucan-source-daymark v0.1.2](https://github.com/lavallee/toucan-source-daymark/releases/tag/v0.1.2).** Tracks Daymark 0.6.0 with the existing schema 6 and the toucan plan protocol. No wire-format change.

**Nov 17 — [somm v0.29.0](https://github.com/lavallee/somm/releases/tag/v0.29.0).** Adds Vast.ai balance reads, free `/v1/models` access checks for TypeSafe (Jev) and SubQ — the vendors with no balance API — and `credit_refusals` in `somm plans --json`: calls refused for lack of credit per provider over 30 days, which for those vendors is the only signal that credit ran out. [Code](https://github.com/lavallee/somm) · [Docs](https://lavallee.github.io/somm/)

**Nov 17 — [somm v0.28.0](https://github.com/lavallee/somm/releases/tag/v0.28.0).** `somm plans --json` gains prepaid balances for pay-as-you-go accounts: deepseek, openrouter, and runpod, each read with that account's own key from the environment. A missing key reads as nothing; a failed read is reported with its error.

**Nov 17 — [cub v0.29.3](https://github.com/lavallee/cub/releases/tag/v0.29.3).** Plan-execution hardening: hook shims call the installed cub-hooks entry point, an activity-based circuit breaker catches stuck subprocesses, runs stop on budget exhaustion and interrupts, and streaming harness hangs are prevented.

**Nov 16 — [gipper v0.5.0](https://github.com/lavallee/gipper/releases/tag/v0.5.0).** Runpod retired REST v1 on 2026-11-16, so every Runpod call from 0.4.3 and earlier fails. This release moves gipper's adapter to v2: prices and stock, pods, network volumes, and billing all read from the new routes, with per-page pod listing. Read paths were run against the live v2 API; pod create is checked against the v2 schema only. [Code](https://github.com/lavallee/gipper) · [Docs](https://lavallee.github.io/gipper/)

**Nov 16 — [flip v0.24.0](https://github.com/lavallee/flip/releases/tag/v0.24.0).** Follow and steer a notebook from outside the session that is working it — everything is a file plus a read command, no service. Every write appends to `log/events.jsonl` (`flip events`), `flip snapshot` returns the whole notebook as one JSON document, leads from `flip find` are kept in a file you can list and dismiss, and directives print first in `flip next`. Also fixes two concurrent writers being granted the same id. [Code](https://github.com/lavallee/flip) · [Docs](https://lavallee.github.io/flip/)

**Nov 15 — [daymark v0.5.0](https://github.com/lavallee/daymark/releases/tag/v0.5.0).** Daymark is rebuilt in layers: a kernel that stores what is true, and nine named strategies above it that return advice, never a write, each labelled with how well its idea is supported. Profiles (`plain`, `assistant`, `gentle`, `dense`) choose what to offer; conditions record what must be true for a goal. The schema upgrade to 6 is one-way — back up before installing.

**Nov 15 — [toucan-source-daymark v0.1.1](https://github.com/lavallee/toucan-source-daymark/releases/tag/v0.1.1).** Requires `daymark-core` 0.5.0 and reads and writes databases at its schema. No wire-format change.

**Nov 15 — [somm v0.27.0](https://github.com/lavallee/somm/releases/tag/v0.27.0).** `somm plans --json` gains `vendor`: what the vendor itself reports for each plan window, next to what somm metered. On release day MiniMax reported 90% of the week used against 46% metered — the two views are both true. Also locks `opentelemetry-api` for CVE-2026-126360.

**Nov 13 — [toucan v0.15.1](https://github.com/lavallee/toucan/releases/tag/v0.15.1).** Fixes a 0.15.0 plugin-trust bug: a server running sandboxed (a systemd user unit with `PrivateTmp`, a rootless container) saw root's folders as belonging to "nobody" and refused every plugin, including profile sources 0.14 had found.

**Nov 13 — [toucan v0.15.0](https://github.com/lavallee/toucan/releases/tag/v0.15.0).** A canvas can bind to a project kept somewhere else and show it as views that stay in step both ways: a kanban board, a gantt with a real date axis, a timeline, a dependency graph, and a table. Upstream changes redraw the views; a person's edits are written back as field changes, with a conflict notice when upstream refuses. Only shapes carrying `meta.plan` are ever touched — what people draw around a view is left alone.

**Nov 13 — [daymark v0.4.0](https://github.com/lavallee/daymark/releases/tag/v0.4.0).** Projects, as plain or as structured as the work needs: stages kept consistent with status both ways, manual ordering, item types with hierarchy and roll-ups, milestones, goals, typed custom fields, five presets, and `daymark plan` for a whole project in one read. The stored schema moves to 5 and the upgrade is one-way — back up first.

**Nov 13 — [toucan-source-daymark v0.1.0](https://github.com/lavallee/toucan-source-daymark/releases/tag/v0.1.0).** First release: a Daymark project as a toucan plan source. Boards, gantts, timelines, dependency graphs, and tables that write back; works with Daymark 0.4.0 and toucan 0.15.0 or newer. It never creates or upgrades a database.

**Nov 12 — [toucan v0.14.0](https://github.com/lavallee/toucan/releases/tag/v0.14.0).** Animate records a GIF of the diagram building up — box by box in the order the arrows go, a fork's branches arriving together, the whole diagram held at the end. Arrows now go round boxes instead of through them, on both engines, with elbow midpoints readable and writable.

**Nov 11 — [toucan v0.13.0](https://github.com/lavallee/toucan/releases/tag/v0.13.0).** Every routine now says what it's for and when to use it, grouped in the Routines menu and searchable. `toucan routine suggest` finds code agents keep writing by hand and offers to bank it as a routine; the work log behind it records every agent run that changes a canvas. Templates became addable blocks — eleven new ones — rather than whole canvases you start from.

**Nov 10 — [artoo v0.10.3](https://github.com/lavallee/artoo/releases/tag/v0.10.3).** `artoo deploy` in branch mode no longer refuses its own second deploy: once GitHub Pages serves the publishing branch, detection no longer mistakes the site for docs mode.

**Nov 10 — [daymark v0.3.0](https://github.com/lavallee/daymark/releases/tag/v0.3.0).** Adds `focus` — the person's own ordered short list, leading `ready` — plus scope filters within a workspace, and `daymark workspaces` / `daymark prime`. The schema upgrades in place on first open; back up first.

**Nov 10 — [somm v0.26.1 and v0.26.2](https://github.com/lavallee/somm/releases).** Two patch releases: `somm-mcp` installs again (the 2.x MCP SDK renamed `FastMCP`; the dependency is now `mcp>=1.30.0,<2`), `OllamaProvider._client()` returns as the one seam every request goes through, `exact_max_tokens` sends the token cap as given, and the free OpenRouter roster drops a model that left the catalog.

**Nov 10 — [somm v0.19.4–v0.26.0](https://github.com/lavallee/somm/releases).** Eleven releases over three days. `somm/auto` routes a workload adaptively across subscriptions. A data boundary says where a workload's data may go (`local`, `zdr`, `subscribed`, `unvetted`), and OpenRouter models are admitted to a tier from evidence, not declaration. The ledger records how a call really ended, streams share `generate`'s call path, and `generate_structured` makes one JSON call with catchable failures. `decide_many` asks several questions about one input in a single request. 0.20.2 carries eight fixes from an audit of the hot path. [Code](https://github.com/lavallee/somm) · [Docs](https://lavallee.github.io/somm/)

**Nov 10 — [daymark v0.1.0 and v0.2.0](https://github.com/lavallee/daymark/releases).** First releases. 0.1.0 is an embeddable SQLite engine for tasks, plans, recurring work and durable reminder state, with no cloud service, language model or notification provider. 0.2.0 makes it usable directly by agents handling a person's projects: plain verbs on the command line and as `daymark.Tasks`, such as `add`, `propose`, `ready`, `agenda`, `claim`, `done`, `wait` and `defer`. [Code](https://github.com/lavallee/daymark)

**Nov 07 — [artoo v0.10.1 and v0.10.2](https://github.com/lavallee/artoo/releases).** The docs site gains a grouped features list — everything artoo does, with how you reach each feature and the release it arrived in, generated from a JSON file other tools can read. `work/verification/` ignores its own output so screenshots stop churning in Git, and multi-option toggles no longer run off a phone screen.

**Nov 07 — [flip v0.23.0](https://github.com/lavallee/flip/releases/tag/v0.23.0).** Adds a built-in `repeatable-gain` workflow for turning recurring notebook problems into checked improvements, reusable extensions, or evidenced lessons, plus active-work guidance across the authoring skills. Fixes workflow continuation to choose the latest session by its recorded opening time rather than filename order, and names a config that doesn't parse instead of misreporting it.

**Nov 07 — [toucan v0.9.0–v0.12.2](https://github.com/lavallee/toucan/releases).** Six releases in two days. Every open tab shows which agent is at work on a canvas and what it is about to do. A References panel reads a canvas's files, the project's and web pages beside the diagram. `TOUCAN_PUBLIC_URL` puts the server at a name of your own, and profiles bind a canvas to a named agent, so its chat and threads become that agent. The docs gain a full feature list, and the one-line install works with npm 12. [Code](https://github.com/lavallee/toucan) · [Docs](https://lavallee.github.io/toucan/)

**Nov 07 — [artoo v0.9.0–v0.10.0](https://github.com/lavallee/artoo/releases).** Six releases in a day. Markdown content takes video figures that play as silent loops. Four patches, each found by `artoo verify --browser` on a real page, stop wide tables, long inline code, long words and bare URLs from widening a page on a phone. 0.10.0 bakes in what agent-written HTML has converged on: a constrained intermediate compiled to vetted markup, a declared escape hatch, and checks the tool runs instead of rules the author must remember. [Code](https://github.com/lavallee/artoo) · [Docs](https://lavallee.github.io/artoo/)

**Nov 05 — [gipper v0.4.1–v0.4.3](https://github.com/lavallee/gipper/releases).** Custody hardening: names that merely describe a secret (`*_PROFILE`, `*_URL`, `*_PATH`…) no longer block uploads, secret detection inside custody files matches only value names that look secret (KEY, TOKEN, SECRET, PASSWORD, AUTH), entries can name the exact keys, and a missing file is reported instead of stopping every upload. 0.4.1 is a documentation and version-consistency patch.

**Nov 05 — [gipper v0.3.0 and v0.4.0](https://github.com/lavallee/gipper/releases).** First public release, then a custody trail. 0.3.0 runs shell-driven GPU jobs across cloud markets from a TOML file: estimate the whole job, rent and check a host, run, collect results and verify teardown. 0.4.0 keeps a forensic record of what reached each rented machine, so when a provider reports an incident `gipper custody report` says what to rotate, what to review and what the trail can't vouch for. [Code](https://github.com/lavallee/gipper) · [Docs](https://lavallee.github.io/gipper/)

**Nov 04 — [toucan v0.2.0–v0.8.0](https://github.com/lavallee/toucan/releases).** The first week of public releases, seven in four days. Agents can work with no tab open. Every canvas keeps a history to step back through. Comments become threads on a shape or a region, worked by agents and people. Each canvas has a folder for what agents write for it. 0.7.0 adds 22 templates, canvas formats, and a check that says whether a diagram is any good. 0.8.0 adds a one-line install of a prebuilt release. [Code](https://github.com/lavallee/toucan) · [Docs](https://lavallee.github.io/toucan/)

## October 2026

**Oct 29 — [somm v0.19.2 and v0.19.3](https://github.com/lavallee/somm/releases).** Image prompts work on every provider, translated to each wire format. An unpinned stream now falls back to the next provider when the current one fails before any text has reached the caller. [Code](https://github.com/lavallee/somm) · [Docs](https://lavallee.github.io/somm/)

**Oct 28 — [eno v0.5.0](https://github.com/lavallee/eno/releases/tag/v0.5.0).** Note-proposal review inside Obsidian: an agent queues a proposed rewrite with `scripts/propose_note.py`, and a new plugin command shows both complete versions side by side, applying the proposal only if the note still matches the source the agent read. A shared-notes guide covers the person-and-agent workflow, and tiling-threshold labels calibrate the duplicate-detection bands against reviewed pairs.

**Oct 27 — [artoo v0.7.0 and v0.8.0](https://github.com/lavallee/artoo/releases).** Diagrams, offline. 0.7.0 adds `artoo-diagrams`: write Mermaid, and a vendored, hash-pinned copy of Pele renders it in the page's own type and colors, switching theme without being redrawn. 0.8.0 adds images in Markdown content, where a paragraph that is only an image becomes a figure with its caption. [Code](https://github.com/lavallee/artoo) · [Docs](https://lavallee.github.io/artoo/)

**Oct 18 — [somm v0.18.0–v0.19.1](https://github.com/lavallee/somm/releases).** The Codex harness fails closed: its scope comes only from typed request fields, and a missing workspace raises instead of running in the home directory. 0.19.0 lets a Codex agent use the network inside its sandbox without a permission bypass. 0.19.1 attributes short Claude CLI answers to the right model. [Code](https://github.com/lavallee/somm) · [Docs](https://lavallee.github.io/somm/)

**Oct 17 — [spindle v0.4.2](https://github.com/lavallee/spindle/releases/tag/v0.4.2).** Catalog refs use the skill's directory name when its frontmatter `name` is a display name, so every ref can be passed to `spindle use`; quoted frontmatter values are unescaped.

**Oct 13 — [spindle v0.4.1](https://github.com/lavallee/spindle/releases/tag/v0.4.1).** `spindle brief --json` returns `read_roots` — the directories holding every catalog skill — for runtimes that restrict what an agent may read, and `spindle house setup --here` reports vendored skills the repository's ignore rules exclude.

**Oct 13 — [spindle v0.4.0](https://github.com/lavallee/spindle/releases/tag/v0.4.0).** The house and the catalog: one versioned directory holds the rules every harness loads, a small kernel of always-installed skills, and named project patterns — installed per machine for Claude Code, Codex, and Hermes. `spindle catalog` indexes skills from commit-pinned sources without installing or running anything, and reports what a newer upstream commit would change before the pin moves. `spindle find` / `use` / `report` rank skills per task, hand them over, and record outcomes that feed back into ranking.

**Oct 12 — [chipsocket v0.2.0–v0.2.2](https://github.com/lavallee/chipsocket/releases).** The socket runner for chip goes public: `learn.cuts` finds the widest band at each end of a member's score where a constant answer meets a precision bar, `banded()` confines a member to a score band, and `recorded()` seats an answer produced elsewhere as a member. Receipts land one file per UTC day. Fast follow-ups made cuts judge each score bucket on its own (with a `thin: true` marker when a cut was withheld for too few inputs) and pool thin buckets instead of stepping over them.

**Oct 12 — [chip v0.4.0](https://github.com/lavallee/chip/releases/tag/v0.4.0).** Leads with the ladder: `chip.placement` turns daily evidence into a closed-vocabulary verdict — `observer`, `mint`, `parser`, or one of four honest refusals — using six rules that survived a hand-run over 1.1M production calls. `docs/socket.md` documents one contract with several live implementations, and the chip-socket skill ships as the eighth agent skill in the Lyra Forge marketplace.

**Oct 12 — [spindle v0.3.0](https://github.com/lavallee/spindle/releases/tag/v0.3.0).** Conjunctive outcome gates for paired evaluations — one missing, malformed, or false gate blocks promotion regardless of mean score, with the exact failed case reported. Evaluation manifests reject unknown keys, and job-scoped leases let external dispatchers hold an explicit skill set per dispatched job, reconciled on startup when a job dies without releasing.

**Oct 12 — [somm v0.17.0–v0.17.2](https://github.com/lavallee/somm/releases).** The intelligence loop (model intel, shadow grading, recommendations) becomes a command, `somm loop run | install | status`, with no web service or resident process. Two patches follow, the second from triaging 49 open recommendations and finding that 40 were one rule misreading one column. [Code](https://github.com/lavallee/somm) · [Docs](https://lavallee.github.io/somm/)

**Oct 03 — [oura-cli v0.2.0](https://github.com/lavallee/oura-cli/releases/tag/v0.2.0).** Adds `oura summary` — compact dated JSON for activity and recovery, with distinct missing, incomplete, and conflicting data states — and fixes morning reports, empty-day caching, and heart-rate datetime bounds. The SQLite cache is permission-protected, and new logins add OAuth state and PKCE checks.

## September 2026

**Sep 05 — [flip-documents v0.1.0–v0.2.0](https://github.com/lavallee/flip-documents/releases).** Original document capture with optional MarkItDown conversion, plus structured XLSX cell extraction through openpyxl — coordinates, string identifiers, types, formula text, and separate caches. Markdown stays a lossy reading derivative, not the record.

**Sep 05 — [flip-papers v0.1.0–v0.1.1](https://github.com/lavallee/flip-papers/releases).** Exact Crossref DOI and arXiv evidence capture with retained response bytes and explicit metadata/full-text status; 0.1.1 rejects incomplete declared bodies, invalid lengths, and unsupported encodings. A live arXiv full-text capture was confirmed against its first-page text; Unpaywall full text still needs a real operator email for live validation.

**Sep 05 — [flip-reddit v0.1.0–v0.2.1](https://github.com/lavallee/flip-reddit/releases).** Partial Reddit Atom captures with original-bytes custody and explicit coverage, plus an optional PRAW backend with explicit request and expansion limits, parentage, and unresolved placeholders. Authenticated live acquisition remains unverified without usable application credentials.

**Sep 05 — [flip-youtube v0.1.0–v0.2.0](https://github.com/lavallee/flip-youtube/releases).** Timestamped caption and local-ASR evidence using an optional youtube-transcript-api backend; 0.2.0 adds deterministic bundle archives, so Flip detects transcript changes with identical retained ASR audio, plus explicit yt-dlp acquisition. Live API access was rate-limited in testing, so no live accuracy is claimed.

**Sep 05 — [flip-publication v0.1.0](https://github.com/lavallee/flip-publication/releases/tag/v0.1.0).** Definition-only editorial handoff workflow, skill, and templates for Flip notebooks, reusing Flip audit/export with Pandoc or Quarto rendering. A preview is not publication; CSL exports get reviewed before sharing.

**Sep 03 — [flip-github v0.3.0](https://github.com/lavallee/flip-github/releases/tag/v0.3.0).** First public release of the complete GitHub evidence adapter: paginated issue and pull-request comments, merge and review state, Discussions with replies and chosen answers, lifecycle events, deterministic normalized evidence, and separate raw API custody.

## August 2026

**Aug 30 — [yoinker v0.1.0](https://github.com/lavallee/yoinker/releases/tag/v0.1.0).** First release: an agent skill and dual-harness plugin that explains unfamiliar tools and ideas, checks what transfers to local context, and returns borrow, try, track, or reject decisions with evidence and uncertainty intact.

**Aug 30 — [eno v0.4.0](https://github.com/lavallee/eno/releases/tag/v0.4.0).** Bounded, source-attributed search across repo-local flip notebooks: consumes Flip registry JSONL, ignores worktree copies, reports shadowed lineages, and adds FTS body search — all without loading the whole vault into a prompt. Also re-establishes the 0.x release boundary after an accidental major version briefly went out.

**Aug 30 — [flip v0.22.0](https://github.com/lavallee/flip/releases/tag/v0.22.0).** The work loop is public and extensible: one core `flip next` lifecycle (orient → select → open → work → check → close), a TOML workflow registry, local plugin, extension, hook, and filter registries, and three packaged authoring skills. Executable handlers require explicit scope enablement and capabilities.

**Aug 30 — [artoo v0.4.0–v0.6.0](https://github.com/lavallee/artoo/releases).** Presentations become a first-class kind with a real deck library. 0.5.0 separates what an artifact is from the form it takes (article, explorer, collection, deck). 0.6.0 adds evidence-bearing code maps: a versioned, renderer-neutral graph of a codebase with source coordinates, truth classes and confidence. [Code](https://github.com/lavallee/artoo) · [Docs](https://lavallee.github.io/artoo/)

**Aug 29 — [flip v0.21.1](https://github.com/lavallee/flip/releases/tag/v0.21.1).** Makes the installation and first-run path match the product: layered onboarding, a network-free quickstart, installed-wheel smoke tests on Linux, macOS, and Windows, and mechanical validation for version lockstep, plugin manifests, and documentation links. Codex is detected and attributed before a notebook seeds its first question.

**Aug 27 — [llm-bingo v0.2.0 and v0.2.1](https://github.com/lavallee/llm-bingo/releases).** Codex support via plugin manifest and catalog, one launcher for every install path, and a readable failure on old Pythons instead of `ModuleNotFoundError`. 0.2.1 fixes `score` counting the tool's own output — a rendered board self-matches 15 of its own 24 squares.

**Aug 19 — [somm v0.15.0 and v0.16.0](https://github.com/lavallee/somm/releases).** A native async client (`agenerate`, `astream`, `aembed` and the structured calls) on the same routing, fallback and telemetry path. 0.16.0 is breaking on purpose: a pinned provider and model is no longer silently substituted when it fails. [Code](https://github.com/lavallee/somm) · [Docs](https://lavallee.github.io/somm/)

**Aug 18 — [flip v0.21.0](https://github.com/lavallee/flip/releases/tag/v0.21.0).** A citation is a reference, and only a reference: `--source` and `--about` now refuse an id from another series — a question id is not a source — before the id is allocated, with messages that name the series and the right verb. Previously a reassuring message papered over a wrong-world citation, and five claims in one notebook carried it before anyone noticed.

**Aug 18 — [flip v0.17.0–v0.20.0](https://github.com/lavallee/flip/releases).** Six releases that came out of using flip for real research. A notebook can hold a position on a claim and record how it was tested. Custody is taken at the moment of the fetch. A question page tells its whole journey. 0.19.0 hardens the format against a measured audit of a 682-source corpus, and 0.20.0 lets a beat tell a scheduled pass where to start. [Code](https://github.com/lavallee/flip) · [Docs](https://lavallee.github.io/flip/)

**Aug 11 — [vizier v0.2.0–v0.3.1](https://github.com/lavallee/vizier/releases).** Four releases in one day. 0.2.0 ships vizier as a Claude Code plugin, with the corpus finally in the wheel (installed copies had been silently answering with nothing). 0.2.1 fixes the 0.1.0 upgrade path, which left upgraded installs reading an empty corpus. 0.3.0 renames the `weaver` source to `principles` — it was named for a private tool nobody outside could see — and names artoo as the companion project. 0.3.1 makes reads refresh the cached corpus index across upgrades, so an upgraded install stops answering with the previous version's rows.

## July 2026

**Jul 31 — [flip v0.15.0–v0.16.2](https://github.com/lavallee/flip/releases).** `flip source recheck` re-fetches a source and records whether the world still matches what was captured. 0.16.0 fixes what a field report from one long research day found, and 0.16.2 records how a capture's bytes were obtained, from a fixed vocabulary of methods. [Code](https://github.com/lavallee/flip) · [Docs](https://lavallee.github.io/flip/)

**Jul 28 — [eno v0.3.0](https://github.com/lavallee/eno/releases/tag/v0.3.0).** A generic OKF v0.2 consumer: standard Markdown links become first-class graph edges (resolved by path arithmetic only — unresolved links stay visible, nothing is guessed), and the portable trust fields ride the rebuildable index into every bounded read as one advisory line. New `eno trust` surfaces advisory candidates: past-stale notes, load-bearing concepts without provenance, generated-after-verified. Echoes, never verdicts.

**Jul 26 — [flip v0.10.0–v0.14.0](https://github.com/lavallee/flip/releases).** Nine releases in three days. An agent's pursuit of a question becomes expressible and renderable. Notebooks become native OKF v0.2 bundles, a breaking change on disk with `flip migrate`. flip installs as a Claude Code plugin. Notebooks gain outcome kinds named in your own words, forecasts that accrue credibility as they resolve, and declared disciplines that say what a notebook is held to. [Code](https://github.com/lavallee/flip) · [Docs](https://lavallee.github.io/flip/)

**Jul 25 — [artoo v0.1.0–v0.3.0](https://github.com/lavallee/artoo/releases).** First public releases. artoo generates and manages artifacts: self-contained HTML mini-sites that pair a presentation with the research behind it. 0.2.0 reads an attached flip notebook back out as provenance, and 0.3.0 closes the loop by generating from a notebook and routing feedback into it. [Code](https://github.com/lavallee/artoo) · [Docs](https://lavallee.github.io/artoo/)

**Jul 22 — [llm-bingo v0.1.0](https://github.com/lavallee/llm-bingo/releases/tag/v0.1.0).** First release: bingo for LLM-isms, scored against your own Claude transcripts.

**Jul 18 — [milton v0.1.0](https://github.com/lavallee/milton/releases/tag/v0.1.0).** First release: a dependency-free, local-first evidence accounting foundation for AI work — twelve read-only source adapters across agents, gateways, runners, work registries, and Git; reported-vs-computed cost with explicit precedence; and selected-spend traces through directed work relations, with conservation checks.

**Jul 17 — [chip v0.1.0–v0.2.0](https://github.com/lavallee/chip/releases).** The chip contract goes public: `chip.spec/v0alpha1` with fail-closed validation, a host conformance kit (quiet and duplicate runs produce no effects, invalid judgment fails closed), and example chips proven end-to-end on the reference host. 0.2.0 adds the delegation profile, prunable manifest hints, environment profiles, partitioned state for map-class chips, and lifecycle telemetry.

**Jul 17 — [eno v0.2.0](https://github.com/lavallee/eno/releases/tag/v0.2.0).** flip-bundle awareness without any dependency on flip: bundle detection from frontmatter, the workspace handle table read at index time, and scoped wikilink resolution — unknown handle or unknown id stays unresolved, never a guess. The garden classifies unresolved id-shaped references as flip refs with actionable hints, not concept candidates.

**Jul 17 — [flip v0.7.0–v0.9.0](https://github.com/lavallee/flip/releases).** The fetcher seam becomes three integration roles bound only in local config, never in the package. A bundled zero-dependency web fetcher means a first `add-source` needs no setup. Workspaces let many notebooks share one vault or repository. [Code](https://github.com/lavallee/flip) · [Docs](https://lavallee.github.io/flip/)

**Jul 14 — [eno v0.1.1](https://github.com/lavallee/eno/releases/tag/v0.1.1).** Documentation and onboarding: a synthetic demo vault exercising every eno feature — orphans, stubs, drift, frontier — so a two-minute hello-world shows real signal, plus a "how eno works" page with CVD-safe charts chosen with vizier.

**Jul 14 — [somm v0.12.0–v0.14.0](https://github.com/lavallee/somm/releases).** 0.12.0 replaces a mistakenly published 1.0.0 line: somm remains beta. 0.13.0 adds serving-performance rollups (latency percentiles, time to first token, throughput, cache-read ratio) and `somm bench`. 0.14.0 adds `somm.harnesses`, a public API for one Claude Code, Codex or OpenCode workspace attempt. [Code](https://github.com/lavallee/somm) · [Docs](https://lavallee.github.io/somm/)

**Jul 14 — [eno v0.1.0](https://github.com/lavallee/eno/releases/tag/v0.1.0).** First public release: structural intelligence and gardening for an Obsidian vault, with a SQLite index over frontmatter, wikilinks, tags and headings, and excerpt-first retrieval. [Code](https://github.com/lavallee/eno) · [Docs](https://lavallee.github.io/eno/)

**Jul 11 — [vizier v0.1.0](https://github.com/lavallee/vizier/releases/tag/v0.1.0).** First public release: a deterministic chart toolkit — validate, suggest-palette, suggest-ramp, ink, recommend-form, every suggestion validated before it's returned — plus 43 chart forms across the nine FT Visual Vocabulary families, corpus-backed critique routed through somm, and an MCP server. Published to PyPI as `datavizier`.

**Jul 11 — [artoo-mermaid v11.16.0](https://github.com/lavallee/artoo-mermaid/releases/tag/v11.16.0).** Mermaid 11.16.0 as an artoo site library: `artoo lib add mermaid` vendors a pinned, hash-recorded `mermaid.min.js` into any artifact, so explanatory diagrams keep rendering from local files forever. The package version tracks the bundled Mermaid version.

**Jul 10 — [flip v0.2.0–v0.6.0](https://github.com/lavallee/flip/releases).** From spec to working tool in a day. 0.2.0 publishes the flip spec: a git-friendly format for research notebooks kept by any mix of people and agents, with hashed source custody. 0.3.0 is the reference CLI. Notebooks become native OKF bundles, beats add a standing mission above notebooks, and `flip obsidian` makes a notebook a working vault. [Code](https://github.com/lavallee/flip) · [Docs](https://lavallee.github.io/flip/)

**Jul 03 — [somm v0.3.0–v0.7.1](https://github.com/lavallee/somm/releases).** Eight releases in a day, the first of them OSS-ready: a neutral hooks surface, a bundled offline pricing snapshot and a ten-provider chain. Billing plans declare pay-as-you-go against metered providers, with windowed quotas, pacing and self-imposed budgets. 0.6.1 is the first PyPI release, and 0.7.0 captures samples at call time for online evaluation. [Code](https://github.com/lavallee/somm) · [Docs](https://lavallee.github.io/somm/)

## April 2026

**Apr 20 — [somm v0.1.0–v0.2.1](https://github.com/lavallee/somm/releases).** Initial public release of somm: self-hosted LLM telemetry, routing and an intelligence loop in one SQLite file, with no phone-home. Multimodal prompts and capability-aware routing follow, then the sommelier, a cross-project model advisor that remembers what you picked, and a Gemini provider. [Code](https://github.com/lavallee/somm) · [Docs](https://lavallee.github.io/somm/)

## February 2026

**Feb 11 — [cub v0.29.1 and v0.29.2](https://github.com/lavallee/cub/releases).** A documentation audit and overhaul, the prep pipeline renamed to the plan flow, and a more reliable planning pipeline with an integration impact assessment in its architect and itemize templates. [Code](https://github.com/lavallee/cub)

## January 2026

**Jan 30 — [cub v0.27.0–v0.29.0](https://github.com/lavallee/cub/releases).** A new Claude Agent SDK harness behind a harness abstraction, a ledger system, a punchlist command and a unified task CLI. 0.28.0 moves to one work-tracking model and invokes Claude Code for plan stages instead of generating them from templates. [Code](https://github.com/lavallee/cub)

**Jan 18 — [cub v0.13.0–v0.26.4](https://github.com/lavallee/cub/releases).** Twenty-two releases in six days, starting with the rename from Curb to Cub. They add a vision-to-tasks pipeline, plan review, interview mode, document import, git workflow integration, a guardrails system for lessons learned, a Python core, a live dashboard, git worktrees for parallel work, a Docker sandbox mode and a hooks system. [Code](https://github.com/lavallee/cub)

::: html #admiralty-footer
<footer class="lf-foot">
  <div class="lf-wrap">
    <div class="lf-foot-top">
      <a class="lf-brand lf-id" href="https://lyra-forge.com/open-source/"><img src="lf/mark.svg" alt="" width="25" height="34"><span class="lf-name">Lyra Forge open source</span></a>
      <div class="lf-project"><a href="https://github.com/lavallee">GitHub</a><a href="https://github.com/lyra-forge/marketplace">Plugins for Claude Code and Codex</a></div>
    </div>
    <nav class="lf-family" aria-label="Lyra Forge open-source tools">
<!-- lf:family -->
<div><h2>Collaborate</h2><ul><li><a href="https://lavallee.github.io/toucan/">toucan</a></li><li><a href="https://lavallee.github.io/leyline/">leyline</a></li><li><a href="https://lavallee.github.io/artoo/">artoo</a></li><li><a href="https://lavallee.github.io/vizier/">vizier</a></li><li><a href="https://lavallee.github.io/des/">des</a></li><li><a href="https://lavallee.github.io/copycat/">copycat</a></li></ul></div>
<div><h2>Research &amp; data</h2><ul><li><a href="https://lavallee.github.io/flip/">flip</a></li><li><a href="https://lavallee.github.io/stringer/">stringer</a></li><li><a href="https://lavallee.github.io/flip-genealogy/">flip-genealogy</a></li><li><a href="https://lavallee.github.io/aldus/">aldus</a></li><li><a href="https://lavallee.github.io/tycho/">tycho</a></li><li><a href="https://kickstand.fyi/">kickstand</a></li></ul></div>
<div><h2>Work &amp; knowledge</h2><ul><li><a href="https://lavallee.github.io/daymark/">daymark</a></li><li><a href="https://lavallee.github.io/eno/">eno</a></li></ul></div>
<div><h2>Agent skills</h2><ul><li><a href="https://lavallee.github.io/spindle/">spindle</a></li><li><a href="https://lavallee.github.io/yoinker/">yoinker</a></li></ul></div>
<div><h2>Infrastructure</h2><ul><li><a href="https://lavallee.github.io/somm/">somm</a></li><li><a href="https://lavallee.github.io/gipper/">gipper</a></li><li><a href="https://lavallee.github.io/milton/">milton</a></li><li><a href="https://lavallee.github.io/chip/">chip</a></li></ul></div>
<!-- /lf:family -->
    </nav>
    <div class="lf-foot-meta"><span>Made by Marc Lavallee at <a href="https://lyra-forge.com/">Lyra Forge</a>.</span><span>Built with <a href="https://lavallee.github.io/artoo/">artoo</a></span></div>
  </div>
</footer>
:::
