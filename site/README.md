# Salvita — Website

A static marketing site for Salvita, a wellness brand.

## Files

- `index.html` — single-page layout (hero, features, products, about, testimonials, signup CTA, footer)
- `styles.css` — design tokens, layout, responsive styles
- `script.js` — sticky header state, mobile nav, signup form validation, footer year

## Run locally

Just open `index.html` in a browser, or serve the folder:

```bash
# Python
python3 -m http.server --directory site 8000

# Node (if http-server installed)
npx http-server site -p 8000
```

Then visit http://localhost:8000.

## Customizing

- Brand colors, fonts, and radii live as CSS custom properties in `:root` at the top of `styles.css`.
- Product cards are in `index.html` under `#products`. Swap names, copy, and `data-hue` gradients (1–4).
- Replace the inline SVG leaf/logo with real artwork when available.
