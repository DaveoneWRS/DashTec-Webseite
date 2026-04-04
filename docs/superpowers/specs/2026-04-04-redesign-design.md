# DashTec Website Redesign

**Datum:** 2026-04-04  
**Status:** Approved

## Entscheidungen

- **Richtung:** Bold Editorial (starker Kontrast, große Typografie, Apple/Vercel-Stil)
- **Akzentfarbe:** Blau (`#2563eb`)
- **Sektionsstruktur:** Dunkler Nav + Hero, dann helle Inhaltsbereiche

## Farbpalette

| Token | Wert | Verwendung |
|---|---|---|
| `--color-dark` | `#0f172a` | Nav, Hero, CTA-Banner, Footer |
| `--color-accent` | `#2563eb` | Buttons, Links, Highlights, Badge-Text |
| `--color-accent-light` | `#eff6ff` | Service-Icon-Hintergrund, Badge-Hintergrund |
| `--color-white` | `#ffffff` | Services, About, Contact |
| `--color-gray` | `#f8fafc` | Portfolio-Sektion, Form-Inputs |
| `--color-border` | `#e2e8f0` | Card-Rahmen, Trennlinien |
| `--color-text` | `#0f172a` | Überschriften |
| `--color-muted` | `#64748b` | Fließtext, Beschreibungen |
| `--color-subtle` | `#94a3b8` | Nav-Links, Hero-Subtext |

## Typografie

- **Font:** Inter (bereits geladen) — Outfit wird entfernt
- **Hero H1:** 64px, font-weight 900, letter-spacing -2px
- **Section Title:** 36–40px, font-weight 900, letter-spacing -1px
- **Section Label:** 11px, font-weight 700, letter-spacing 3px, uppercase, Akzentfarbe
- **Body:** 14–15px, line-height 1.65, color `--color-muted`

## Sektionsstruktur

1. **Nav** — dunkel (`#0f172a`), Logo links, Links + CTA-Button rechts
2. **Hero** — dunkel, blauer Trennstrich unten (3px), badge + H1 + beschreibung + buttons + stats
3. **Services** — weiß, 2×2 Grid mit Cards (border, hover-border-blau, icon-box, tags)
4. **Portfolio** — `#f8fafc`, abwechselnd text-links/bild-rechts und umgekehrt, mit echten Screenshots
5. **About** — weiß, zweispaltig (Text + Firmenfahrzeug-Foto)
6. **CTA** — dunkel (`#0f172a`), zentriert, ein Button
7. **Kontakt** — weiß, zweispaltig (Kontaktinfos + Formular)
8. **Footer** — dunkel, dreispaltig (Logo, Copyright, Rechtliches)

## Bilder

Alle vorhandenen Bilder bleiben erhalten und werden korrekt eingebunden:

| Datei | Verwendung |
|---|---|
| `scholar_ui.png` | Portfolio Scholar — rechts neben Text |
| `serverwatch_ui_pixelated.png` | Portfolio ServerWatch — links neben Text |
| `company_vehicle.png` | About-Sektion — rechts neben Text |
| `hero-bg.png` | Wird entfernt (dunkler Hero braucht kein Bild) |
| `team_cloud.png` | Wird entfernt (ersetzt durch Tags in Service-Cards) |

## Komponenten-Details

### Service Cards
- Border `1px solid #e2e8f0`, hover → `border-color: #2563eb`
- Icon-Box: 40×40px, `#eff6ff` Hintergrund, abgerundet
- Tags statt Bullet-Listen (grau, klein)

### Buttons
- Primary: `background #2563eb`, weiß, border-radius 6px, font-weight 700
- Ghost: nur Text + Pfeil, color `#94a3b8`
- Submit: `background #0f172a`

### Hero Stats
- 3 Werte: `10+`, `50+`, `24/7`
- Trennlinie oben (`rgba(255,255,255,0.08)`)
- Große Zahl weiß, Label `#64748b`

### Formular
- Labels: 11px, uppercase, letter-spacing
- Inputs: `#f8fafc` Hintergrund, Border `#e2e8f0`
- Submit: dunkel (`#0f172a`)

## Was sich ändert

- `styles.css` wird komplett neu geschrieben
- `index.html` Struktur bleibt weitgehend gleich, aber:
  - Section Labels werden ergänzt
  - Service-Cards kriegen Tags-Bereich
  - Hero-Stats werden ergänzt
  - Outfit-Font wird entfernt
  - `hero-bg.png` und `team_cloud.png` werden ausgebaut
  - Echte Screenshots werden korrekt eingebunden
