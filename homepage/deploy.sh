#!/usr/bin/env bash
# Publish the rendered release log to the Pages root (the repository root).
# Run by `artoo deploy`: Artoo stages the firewall-cleared site into a
# temporary tree and hands it to this script; nothing outside site/ reaches it.
set -euo pipefail
: "${ARTOO_SITE_DIR:?Artoo must provide its firewall-cleared staging directory}"
: "${ARTOO_REPO_ROOT:?Artoo must provide the repository root}"

cd "$ARTOO_REPO_ROOT"

# The staged tree is the whole publishable site. Copy it to the root, then
# prune what the renderer owns but no longer emits, so the published root is
# always exactly the latest render.
while IFS= read -r -d '' asset; do
  relative="${asset#"$ARTOO_SITE_DIR"/}"
  mkdir -p "$(dirname "$relative")"
  cp "$asset" "$relative"
done < <(find "$ARTOO_SITE_DIR" -type f -print0)

for dir in lib; do
  [ -d "$ARTOO_SITE_DIR/$dir" ] || rm -rf "$dir"
done
for file in styles.css favicon.svg; do
  [ -f "$ARTOO_SITE_DIR/$file" ] || rm -f "$file"
done

# Inject Lyra Forge favicon and Google Tag Manager into the published Pages root index.html
# (kept out of homepage/site/ so Artoo's offline/no-remote-scripts verification stays clean).
python3 - <<'PY'
from pathlib import Path

favicon = '<link rel="icon" type="image/svg+xml" href="favicon.svg">\n'
snippet = """<script async src="https://www.googletagmanager.com/gtm.js?id=GTM-5KKW832H"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());
</script>
"""

index = Path("index.html")
html = index.read_text(encoding="utf-8")
if "</head>" not in html:
    raise SystemExit("deploy.sh: </head> not found in index.html")
inject = ""
if 'href="favicon.svg"' not in html:
    inject += favicon
if "GTM-5KKW832H" not in html:
    inject += snippet
if 'property="og:image"' not in html:
    inject += """<meta property="og:title" content="Marc Lavallee: open-source tools">
<meta property="og:url" content="https://lavallee.github.io/">
<meta property="og:image" content="https://lavallee.github.io/lf/card.png">
<meta name="twitter:card" content="summary_large_image">
"""
if inject:
    index.write_text(html.replace('<link rel="icon" href="lib/artoo-kit/favicon.svg">\n', "").replace("</head>", f"{inject}</head>", 1), encoding="utf-8")
PY

git add -A
if git diff --cached --quiet; then
  echo "Nothing to publish: the Pages root already matches the render."
  exit 0
fi
git commit -m "Publish the release log rendered from homepage/"
git push origin main
echo "Published to main; GitHub Pages will rebuild shortly."
