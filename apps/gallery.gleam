<?xml version="1.0" encoding="UTF-8"?>
<!--
  gallery.gleam — Galleria (Gallery): your photos, small and by month, big when you open one.
  The folders of Files the user gives it (gleam.files.openFolder, remembered with gleam.files.remember and opened again
  with reopen). The general view shows the thumbnails Files already keeps (gleam.files.thumbs: 256 px, upright), asked
  for a screenful at a time; only the photo opened is read whole (gleam.files.url), over its thumbnail. The date a
  photo was taken and its camera come from the first bytes of the file (EXIF, gleam.files.read with a range) and are
  kept in the app's data. It follows the desktop's theme; the viewer is dark, with round glass keys.
-->
<gleam-app id="net.bluegleam.gallery" version="1.0.1" author="Bluegleam">
  <translations>
    <lang code="en" default="true">{
      "name": "Gallery",
      "description": "Your photos, small and by month, big when you open one.",
      "info": "Give it the folders of your Files with photos in them: Gallery shows them small, month by month, from the newest, or folder by folder. It uses the thumbnails Files already keeps, so a thousand photos show at once; only the one you open is read whole. The date a photo was taken and the camera come from the photo itself (EXIF).\n\nOpen one for the viewer: the arrows (or a swipe) for the next one, a double click to look closer, ★ for your favourites, a slideshow.",
      "m.library": "Library", "m.view": "View",
      "addFolder": "Add a folder…", "refresh": "Read the folders again", "chooseFolder": "Choose a folder",
      "view.all": "All photos", "view.favs": "Favourites", "h.library": "Library", "h.folders": "Folders",
      "search": "Search", "photos": "{n} photos", "onePhoto": "1 photo", "noDate": "Without a date",
      "reading": "Reading the dates… {n} of {total}", "loading": "Opening the folders…", "noPhotos": "No photo here.",
      "favsEmpty": "No favourite yet: ★ on a photo keeps it here.",
      "welcomeTitle": "Your photos, here", "welcomeText": "Choose a folder of your Files with photos in it: Gallery shows them small, by month, and big when you open one.",
      "open": "Open", "slideshow": "Slideshow", "slideshowFrom": "Slideshow from here", "stop": "Stop the slideshow",
      "fav": "Add to favourites", "unfav": "Remove from favourites", "info.title": "Information", "close": "Close",
      "prev": "Previous", "next": "Next", "zoom": "Size of the thumbnails", "bigger": "Bigger thumbnails", "smaller": "Smaller thumbnails",
      "i.name": "Name", "i.taken": "Taken", "i.fileDate": "Date of the file", "i.dims": "Dimensions", "i.size": "Size", "i.camera": "Camera", "i.folder": "Folder",
      "removeFolder": "Take «{name}» out of Gallery? The folder stays in your Files.", "removeFolderItem": "Take out of Gallery",
      "missing": "This folder is no longer there.", "truncated": "«{name}» holds more than 5000 pictures: Gallery shows the first 5000.",
      "noPhotosIn": "No photo in «{name}».", "cantShow": "«{name}» can't be shown.", "of": "{n} of {total}"
    }</lang>
    <lang code="it">{
      "name": "Galleria",
      "description": "Le tue foto, in piccolo e per mese, in grande quando ne apri una.",
      "info": "Dagli le cartelle dei tuoi File con dentro le foto: Galleria le mostra in piccolo, mese per mese, dalla più recente, oppure cartella per cartella. Usa le miniature che File tiene già, così mille foto compaiono subito; solo quella che apri viene letta tutta. La data dello scatto e la fotocamera vengono dalla foto stessa (EXIF).\n\nAprine una per vederla grande: le frecce (o uno scorrimento) per la successiva, un doppio clic per guardarla da vicino, ★ per le preferite, una presentazione.",
      "m.library": "Libreria", "m.view": "Vista",
      "addFolder": "Aggiungi una cartella…", "refresh": "Rileggi le cartelle", "chooseFolder": "Scegli una cartella",
      "view.all": "Tutte le foto", "view.favs": "Preferite", "h.library": "Libreria", "h.folders": "Cartelle",
      "search": "Cerca", "photos": "{n} foto", "onePhoto": "1 foto", "noDate": "Senza data",
      "reading": "Leggo le date… {n} di {total}", "loading": "Apro le cartelle…", "noPhotos": "Nessuna foto qui.",
      "favsEmpty": "Ancora nessuna preferita: ★ su una foto la tiene qui.",
      "welcomeTitle": "Le tue foto, qui", "welcomeText": "Scegli una cartella dei tuoi File con dentro delle foto: Galleria le mostra in piccolo, per mese, e in grande quando ne apri una.",
      "open": "Apri", "slideshow": "Presentazione", "slideshowFrom": "Presentazione da qui", "stop": "Ferma la presentazione",
      "fav": "Aggiungi alle preferite", "unfav": "Togli dalle preferite", "info.title": "Informazioni", "close": "Chiudi",
      "prev": "Precedente", "next": "Successiva", "zoom": "Grandezza delle miniature", "bigger": "Miniature più grandi", "smaller": "Miniature più piccole",
      "i.name": "Nome", "i.taken": "Scattata", "i.fileDate": "Data del file", "i.dims": "Dimensioni", "i.size": "Peso", "i.camera": "Fotocamera", "i.folder": "Cartella",
      "removeFolder": "Togliere «{name}» dalla Galleria? La cartella resta nei tuoi File.", "removeFolderItem": "Togli dalla Galleria",
      "missing": "Questa cartella non c'è più.", "truncated": "«{name}» contiene più di 5000 immagini: Galleria mostra le prime 5000.",
      "noPhotosIn": "Nessuna foto in «{name}».", "cantShow": "«{name}» non si può mostrare.", "of": "{n} di {total}"
    }</lang>
  </translations>
  <icon><![CDATA[<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 96 96">
    <defs>
      <linearGradient id="dp-mount" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#ffffff"/><stop offset="1" stop-color="#d3dee9"/></linearGradient>
      <linearGradient id="dp-sky" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#1f7fe0"/><stop offset=".65" stop-color="#8fd6ff"/><stop offset="1" stop-color="#e6f7ff"/></linearGradient>
      <linearGradient id="dp-dusk" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#ff7a59"/><stop offset="1" stop-color="#ffd27d"/></linearGradient>
      <linearGradient id="dp-hill" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#9be65e"/><stop offset="1" stop-color="#2a8c35"/></linearGradient>
      <linearGradient id="dp-sea" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#2b9be0"/><stop offset="1" stop-color="#0d5aa6"/></linearGradient>
      <linearGradient id="dp-hi" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff" stop-opacity=".9"/><stop offset="1" stop-color="#fff" stop-opacity="0"/></linearGradient>
      <radialGradient id="dp-floor" cx="48" cy="89" r="34" gradientUnits="userSpaceOnUse"><stop offset="0" stop-color="#0a3a6e" stop-opacity=".36"/><stop offset="1" stop-color="#0a3a6e" stop-opacity="0"/></radialGradient>
      <clipPath id="dp-win"><rect x="29" y="29" width="46" height="38" rx="2"/></clipPath>
    </defs>
    <ellipse cx="50" cy="89" rx="33" ry="5" fill="url(#dp-floor)"/>
    <g transform="rotate(-13 42 46)">
      <rect x="12" y="14" width="58" height="60" rx="6" fill="url(#dp-mount)" stroke="#7d93a8" stroke-width="1.4"/>
      <rect x="20" y="22" width="42" height="35" rx="2" fill="url(#dp-dusk)"/>
      <circle cx="33" cy="34" r="5" fill="#fff4c4"/>
      <path d="M20 57V47c7-6 13-6 20-1s15 3 22-2v13z" fill="#8a4f8f" opacity=".85"/>
    </g>
    <g transform="rotate(7 52 52)">
      <rect x="21" y="21" width="62" height="64" rx="6" fill="url(#dp-mount)" stroke="#5d7891" stroke-width="1.5"/>
      <g clip-path="url(#dp-win)">
        <rect x="29" y="29" width="46" height="38" fill="url(#dp-sky)"/>
        <circle cx="64" cy="39" r="5.2" fill="#fff3b0"/>
        <path d="M29 60c6-9 12-13 19-12 6 1 9 5 15 4 5-1 9-4 12-6v21H29z" fill="url(#dp-hill)"/>
        <path d="M29 62h46v5H29z" fill="url(#dp-sea)"/>
      </g>
      <rect x="29" y="29" width="46" height="38" rx="2" fill="none" stroke="#56718a" stroke-width=".8"/>
      <path d="M33 74h22M33 78h14" stroke="#9fb2c4" stroke-width="1.6" stroke-linecap="round"/>
      <path d="M27 22h50a5 5 0 0 1 5 5v14c-14-7-40-8-55 4V27a5 5 0 0 1 0-5z" fill="url(#dp-hi)" opacity=".7"/>
    </g>
  </svg>]]></icon>
  <window width="1040" height="680" bar="none"/>
  <opens types=".jpg .jpeg .png .gif .webp .avif .bmp image/jpeg image/png image/gif image/webp image/avif image/bmp"/>
  <permissions>
    <files folders="read"/>
  </permissions>
  <menu>
    <menu label="m.library">
      <item label="addFolder" action="add" icon="folder-plus"/>
      <item label="refresh" action="refresh" icon="refresh"/>
    </menu>
    <menu label="m.view" icon="view">
      <item label="view.all" action="v-all"/>
      <item label="view.favs" action="v-favs"/>
      <separator/>
      <item label="slideshow" action="slideshow"/>
      <item label="bigger" action="bigger"/>
      <item label="smaller" action="smaller"/>
    </menu>
  </menu>
  <style><![CDATA[
/* from Gleamp: the theme's tokens and the pieces both apps share */
/* Gleamp: its own skin, glass and water, light and dark (the theme's light or dark mode) */
:root {
  --radio-ico: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3E%3Cdefs%3E%3ClinearGradient id='a' x1='0' y1='0' x2='0' y2='1'%3E%3Cstop offset='0' stop-color='%23ff9b8a'/%3E%3Cstop offset='1' stop-color='%23d2373a'/%3E%3C/linearGradient%3E%3C/defs%3E%3Crect width='16' height='16' rx='4' fill='url(%23a)'/%3E%3Ccircle cx='8' cy='9' r='1.6' fill='%23fff'/%3E%3Cpath d='M4.6 12.4a4.8 4.8 0 0 1 0-6.8l1 1a3.4 3.4 0 0 0 0 4.8zm6.8 0-1-1a3.4 3.4 0 0 0 0-4.8l1-1a4.8 4.8 0 0 1 0 6.8z' fill='%23fff'/%3E%3C/svg%3E");
  /* everything from the desktop's theme (--gleam-*): its colours, its buttons, its letters, its corners */
  --text: var(--gleam-text); --muted: var(--gleam-muted); --line: var(--gleam-border); --bg: var(--gleam-bg);
  --top: var(--gleam-button); --top-edge: var(--gleam-button-border);
  --side: color-mix(in srgb, var(--gleam-sunken) 65%, var(--gleam-bg));
  --side-head: var(--gleam-muted);
  --sel: var(--gleam-primary); --sel-text: #fff; --sel-soft: var(--gleam-selected);
  --even: var(--gleam-surface); --odd: color-mix(in srgb, var(--gleam-surface) 94%, var(--gleam-accent)); --head: var(--gleam-button);
  --lcd: linear-gradient(color-mix(in srgb, var(--gleam-surface) 80%, #fff), color-mix(in srgb, var(--gleam-surface) 86%, var(--gleam-accent)));
  --lcd-edge: var(--gleam-button-border); --lcd-text: var(--gleam-text); --lcd-muted: var(--gleam-muted);
  --accent: var(--gleam-accent); --fill: var(--gleam-primary); --glow: color-mix(in srgb, var(--gleam-accent) 55%, transparent);
  --orb: linear-gradient(180deg, color-mix(in srgb, var(--gleam-surface) 45%, #fff) 0%, var(--gleam-surface) 48%, color-mix(in srgb, var(--gleam-surface) 90%, var(--gleam-button-border)) 52%, color-mix(in srgb, var(--gleam-surface) 78%, var(--gleam-button-border)) 100%);
  --orb-hi: rgba(255, 255, 255, .55);
  --orb-edge: var(--gleam-button-border); --orb-ink: var(--gleam-text);
  --play: linear-gradient(180deg, color-mix(in srgb, var(--gleam-accent) 52%, #fff) 0%, color-mix(in srgb, var(--gleam-accent) 80%, #fff) 48%, var(--gleam-accent) 52%, color-mix(in srgb, var(--gleam-accent) 88%, #000) 100%);
  --play-edge: var(--gleam-primary-border);
  --chip: var(--gleam-button); --chip-edge: var(--gleam-button-border);
  --pill: calc(var(--gleam-radius, 8px) * 2); --corner: var(--gleam-radius-small, 5px);
  --hi: rgba(255, 255, 255, .55); --hi-cover: rgba(255, 255, 255, .42); --reflect: rgba(255, 255, 255, .3);
  font: 12.5px/1.35 var(--gleam-font);
}
[data-scheme="dark"] {
  --lcd: linear-gradient(color-mix(in srgb, var(--gleam-sunken) 82%, var(--gleam-accent)), var(--gleam-sunken));
  --orb: linear-gradient(180deg, color-mix(in srgb, var(--gleam-button-border) 72%, #fff) 0%, var(--gleam-button-border) 48%, color-mix(in srgb, var(--gleam-surface) 65%, var(--gleam-button-border)) 52%, var(--gleam-surface) 100%);
  --orb-hi: rgba(255, 255, 255, .2);
  --orb-edge: color-mix(in srgb, var(--gleam-button-border) 55%, #000);
  --odd: color-mix(in srgb, var(--gleam-surface) 92%, #000);
  --hi: rgba(255, 255, 255, .1); --reflect: rgba(255, 255, 255, .13);
}
/* a theme without gloss (Flat, Neon, Amber, Universe…): its flat surfaces and selections, no reflections under the
   covers — but Gleamp keeps its character: the round keys of glass, the display's sheen, the welcome's orb and bubbles */
[data-gloss="off"] {
  --top: var(--gleam-surface); --lcd: linear-gradient(color-mix(in srgb, var(--gleam-sunken) 60%, #fff), var(--gleam-sunken));
  --hi: rgba(255, 255, 255, .32); --hi-cover: transparent; --reflect: transparent;
}
[data-gloss="off"][data-scheme="dark"] { --lcd: linear-gradient(color-mix(in srgb, var(--gleam-sunken) 84%, var(--gleam-accent)), var(--gleam-sunken)); --hi: rgba(255, 255, 255, .06); }
[data-gloss="off"] .album .art, [data-gloss="off"] .side-art, [data-gloss="off"] .album-head .cover, [data-gloss="off"] .sheet-art { -webkit-box-reflect: unset; }
[data-gloss="off"] .album .art { margin-bottom: 8px; }
[data-gloss="off"] .side-art { margin-bottom: 10px; }
[data-gloss="off"] .sheet-art { margin-bottom: 4px; }
[data-gloss="off"] #top, [data-gloss="off"] #side .src.is-on { box-shadow: none; }
[data-gloss="off"] .pill-btn { text-shadow: none; box-shadow: none; }
* { box-sizing: border-box; }
html, body { height: 100%; }
body.gleam-app { margin: 0; background: var(--bg); color: var(--text); overflow: hidden; }
button { font: inherit; color: inherit; cursor: pointer; }
.orb { position: relative; display: grid; place-items: center; width: 34px; height: 34px; padding: 0; border-radius: 50%; border: 1px solid var(--orb-edge); background: var(--orb); color: var(--orb-ink); box-shadow: 0 1px 2px rgba(0, 0, 0, .16), inset 0 1px 0 var(--orb-hi); }
.orb::before { content: ""; position: absolute; left: 20%; right: 20%; top: 6%; height: 38%; border-radius: 50% 50% 45% 45%; background: linear-gradient(var(--orb-hi), transparent); pointer-events: none; }
.orb svg { position: relative; width: 14px; height: 14px; fill: currentColor; }
.orb:hover { filter: brightness(1.06) saturate(1.1); }
.orb:active { filter: brightness(.92); transform: translateY(1px); }
.orb-play { width: 44px; height: 44px; border-color: var(--play-edge); background: radial-gradient(70% 45% at 50% 100%, rgba(255, 255, 255, .3), transparent), var(--play); color: var(--sel-text); box-shadow: 0 1px 2px rgba(0, 0, 0, .22), 0 0 0 1px rgba(255, 255, 255, .4), inset 0 1px 0 rgba(255, 255, 255, .45); }
.orb-play svg { width: 17px; height: 17px; filter: drop-shadow(0 1px 1px rgba(0, 0, 0, .25)); }
input[type=range] { -webkit-appearance: none; appearance: none; flex: 1; min-width: 0; height: 16px; background: none; margin: 0; --at: .5; }
input[type=range]::-webkit-slider-runnable-track { height: 5px; border-radius: 3px; border: 1px solid var(--lcd-edge); background: linear-gradient(90deg, var(--accent) calc(var(--at) * 100%), var(--gleam-sunken) 0); box-shadow: inset 0 1px 2px rgba(0, 0, 0, .2); }
input[type=range]::-webkit-slider-thumb { -webkit-appearance: none; width: 14px; height: 14px; margin-top: -5.5px; border-radius: 50%; border: 1px solid var(--orb-edge); background: var(--orb); box-shadow: 0 1px 2px rgba(0, 0, 0, .3); }
input[type=range]::-moz-range-track { height: 5px; border-radius: 3px; border: 1px solid var(--lcd-edge); background: var(--gleam-sunken); }
input[type=range]::-moz-range-progress { height: 5px; border-radius: 3px; background: var(--accent); }
input[type=range]::-moz-range-thumb { width: 13px; height: 13px; border-radius: 50%; border: 1px solid var(--orb-edge); background: var(--orb); }
.search { position: relative; display: flex; align-items: center; }
.search svg { position: absolute; left: 9px; width: 13px; height: 13px; fill: var(--muted); pointer-events: none; }
.search input { width: 100%; height: 26px; padding: 0 10px 0 28px; border: 1px solid var(--chip-edge); border-radius: var(--pill); background: var(--gleam-surface); color: var(--text); font: inherit; box-shadow: inset 0 1px 2px rgba(0, 0, 0, .15); outline: none; }
.search input:focus { border-color: var(--accent); box-shadow: var(--gleam-focus); }
#side { grid-area: side; display: flex; flex-direction: column; min-height: 0; overflow: auto; padding: 8px 0 0; background: var(--side); border-right: 1px solid var(--line); }
#side h3 { margin: 10px 14px 3px; font-size: 10.5px; letter-spacing: .08em; text-transform: uppercase; color: var(--side-head); }
.src { display: flex; align-items: center; gap: 7px; width: calc(100% - 12px); margin: 0 6px; padding: 4px 8px; border: 0; border-radius: var(--corner); background: none; text-align: left; white-space: nowrap; }
.src .label { overflow: hidden; text-overflow: ellipsis; }
.src:hover { background: var(--gleam-hover); }
#side .src.is-on, #side .src.is-on:hover { background: var(--sel); color: var(--sel-text); box-shadow: inset 0 1px 0 var(--hi), 0 1px 1px rgba(0, 40, 90, .25); }
.src.is-missing { opacity: .55; text-decoration: line-through; }
.src.add { color: var(--muted); }
.ico { flex: none; width: 16px; height: 16px; border-radius: 4px; background: center / 16px no-repeat; }
.ico-star { background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3E%3Cdefs%3E%3ClinearGradient id='a' x1='0' y1='0' x2='0' y2='1'%3E%3Cstop offset='0' stop-color='%23ffe27a'/%3E%3Cstop offset='1' stop-color='%23f0a300'/%3E%3C/linearGradient%3E%3C/defs%3E%3Cpath d='m8 1 2.1 4.4 4.8.6-3.5 3.3.9 4.7L8 11.7 3.7 14l.9-4.7L1.1 6l4.8-.6z' fill='url(%23a)' stroke='%23b37400' stroke-width='.6'/%3E%3C/svg%3E"); }
.ico-folder { background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3E%3Cdefs%3E%3ClinearGradient id='a' x1='0' y1='0' x2='0' y2='1'%3E%3Cstop offset='0' stop-color='%23ffe59a'/%3E%3Cstop offset='1' stop-color='%23e9b23a'/%3E%3C/linearGradient%3E%3C/defs%3E%3Cpath d='M1 4.5C1 3.7 1.7 3 2.5 3h3.3l1.4 1.5h6.3c.8 0 1.5.7 1.5 1.5v6.5c0 .8-.7 1.5-1.5 1.5h-11C1.7 14 1 13.3 1 12.5z' fill='url(%23a)' stroke='%23c08a1c' stroke-width='.6'/%3E%3C/svg%3E"); }
.ico-plus { background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3E%3Ccircle cx='8' cy='8' r='7' fill='none' stroke='%237b91a6' stroke-width='1.2'/%3E%3Cpath d='M8 4.5v7M4.5 8h7' stroke='%237b91a6' stroke-width='1.4'/%3E%3C/svg%3E"); }
.mini-btn { width: 28px; height: 20px; padding: 0; border: 1px solid var(--chip-edge); border-radius: var(--corner); background: var(--chip); color: var(--muted); display: grid; place-items: center; }
.mini-btn svg { width: 14px; height: 14px; fill: none; stroke: currentColor; stroke-width: 1.5; stroke-linecap: round; stroke-linejoin: round; }
.mini-btn.is-on { color: var(--accent); border-color: var(--accent); box-shadow: inset 0 0 6px var(--glow); }
#side .src.is-drop { background: var(--sel-soft); box-shadow: inset 0 0 0 2px var(--accent); }

/* ── Galleria: the side as in Gleamp, the photos small in a grid by month, a dark viewer with keys of glass ── */
#app { height: 100%; display: grid; grid-template-columns: 208px minmax(0, 1fr); grid-template-rows: minmax(0, 1fr) auto; grid-template-areas: "side main" "side status"; }
.side-search { margin: 4px 10px 6px; }
.ico-photos { background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3E%3Cdefs%3E%3ClinearGradient id='a' x1='0' y1='0' x2='0' y2='1'%3E%3Cstop offset='0' stop-color='%2345b2ff'/%3E%3Cstop offset='1' stop-color='%23c4ecff'/%3E%3C/linearGradient%3E%3C/defs%3E%3Crect width='16' height='16' rx='4' fill='url(%23a)'/%3E%3Ccircle cx='11' cy='5' r='1.9' fill='%23fff6b8'/%3E%3Cpath d='M0 12.5c2.5-3.5 4.5-5 6.5-3.6 1.4 1 2.6.6 4-.4 1.8-1.3 3.6-.9 5.5.8V12a4 4 0 0 1-4 4H4a4 4 0 0 1-4-4z' fill='%233ea845'/%3E%3C/svg%3E"); }
.src .n { margin-left: auto; padding-left: 6px; font-size: 11px; color: var(--muted); font-variant-numeric: tabular-nums; }
#side .src.is-on .n { color: inherit; opacity: .8; }

#main { grid-area: main; position: relative; min-height: 0; overflow: auto; outline: none; --tile: 150px; background: var(--gleam-surface); }
.group { content-visibility: auto; contain-intrinsic-size: auto 480px; }
.group h2 { position: sticky; top: 0; z-index: 2; display: flex; align-items: baseline; gap: 10px; margin: 0; padding: 12px 16px 8px; font-size: 15px; font-weight: 600;
  background: color-mix(in srgb, var(--gleam-surface) 86%, transparent); -webkit-backdrop-filter: blur(8px); backdrop-filter: blur(8px); }
.group h2 .n { font-size: 12px; font-weight: 400; color: var(--muted); }
.group h2 .when { margin-left: auto; font-size: 12px; font-weight: 400; color: var(--muted); }
.tiles { display: grid; grid-template-columns: repeat(auto-fill, minmax(var(--tile), 1fr)); gap: 4px; padding: 0 16px 16px; }
.tile { position: relative; aspect-ratio: 1; padding: 0; border: 0; border-radius: 3px; overflow: hidden; background: var(--gleam-sunken); cursor: default; -webkit-touch-callout: none; }
.tile img { display: block; width: 100%; height: 100%; object-fit: cover; opacity: 0; transition: opacity .25s; pointer-events: none; }
.tile img.is-in { opacity: 1; }
.tile:hover img.is-in { filter: brightness(1.06); }
.tile:focus, .tile:focus-visible { outline: none; } /* the keys move the choice: the outline below shows it */
/* the choice: a ring laid over the photo, inside it (a border: the theme takes outlines away from what is clicked;
   inside, a sticky title or an edge never cuts it) */
.tile .ring { position: absolute; inset: 0; z-index: 1; border: 3px solid transparent; border-radius: inherit; pointer-events: none; }
#main .tile.is-on .ring { border-color: var(--gleam-primary); box-shadow: inset 0 0 0 1px rgba(255, 255, 255, .55); }
#main:focus-within .tile.is-on .ring { border-color: var(--gleam-accent); }
.tile.is-fav::after { content: "★"; position: absolute; z-index: 2; right: 5px; bottom: 2px; color: #ffd84d; font-size: 15px; text-shadow: 0 1px 2px rgba(0, 0, 0, .65); }
.tile.no-thumb::before { content: attr(data-ext); position: absolute; inset: 0; display: grid; place-items: center; color: var(--muted); font-size: 12px; letter-spacing: .06em; }
.none { padding: 48px 20px; text-align: center; color: var(--muted); }

#status { grid-area: status; display: flex; align-items: center; gap: 10px; height: 28px; padding: 0 12px; overflow: hidden; border-top: 1px solid var(--line); background: var(--gleam-surface); color: var(--muted); font-size: 11.5px; white-space: nowrap; }
#count { color: var(--text); }
#status .grow { flex: 1; }
#reading { color: var(--muted); }
.zoom { display: flex; align-items: center; gap: 6px; width: 150px; }
.zoom svg { flex: none; width: 12px; height: 12px; fill: none; stroke: var(--muted); stroke-width: 1.4; }
.pill-btn { display: inline-flex; align-items: center; gap: 5px; height: 20px; padding: 0 10px; border: 1px solid var(--chip-edge); border-radius: var(--pill); background: var(--chip); color: var(--text); font-size: 11.5px; }
.pill-btn svg { width: 9px; height: 9px; fill: currentColor; }
.pill-btn:hover { filter: brightness(1.04); }

/* the information of a photo, from the grid: a window of its own */
.info-dialog { width: min(400px, calc(100vw - 24px)); }
#info-pic { display: block; width: 100%; height: 190px; margin: 0 0 12px; object-fit: contain; border-radius: var(--gleam-radius-small, 5px); background: var(--gleam-sunken); }
#info-pic[hidden] { display: none; }
#info-dl { display: grid; grid-template-columns: auto minmax(0, 1fr); gap: 6px 14px; margin: 0 0 6px; }
#info-dl dt { color: var(--muted); }
#info-dl dd { margin: 0; overflow-wrap: anywhere; }

/* no folder yet */
.welcome { display: grid; place-items: center; min-height: 100%; padding: 30px; text-align: center; }
.welcome .card { max-width: 380px; }
.welcome svg { width: 112px; height: 112px; margin-bottom: 10px; filter: drop-shadow(0 8px 14px rgba(0, 40, 90, .18)); }
.welcome h1 { margin: 0 0 6px; font-size: 20px; font-weight: 600; }
.welcome p { margin: 0 0 18px; line-height: 1.5; color: var(--muted); }

/* ── the viewer: dark, the photo over its thumbnail, the keys of glass ── */
#viewer { position: fixed; inset: 0; z-index: 60; display: grid; grid-template-rows: auto minmax(0, 1fr) auto; background: #0b0f15; color: #f1f5f9; outline: none; }
#viewer[hidden] { display: none; }
.v-top { display: flex; align-items: center; gap: 12px; min-height: 46px; padding: 6px 10px 6px 16px; border-bottom: 1px solid rgba(255, 255, 255, .08);
  background: linear-gradient(rgba(255, 255, 255, .09), rgba(255, 255, 255, .02)); transition: opacity .4s; }
.v-title { display: grid; flex: 1; min-width: 0; }
.v-title b { overflow: hidden; font-size: 13px; font-weight: 600; text-overflow: ellipsis; white-space: nowrap; }
.v-title span { font-size: 11.5px; color: rgba(255, 255, 255, .6); }
#v-at { font-size: 11.5px; color: rgba(255, 255, 255, .5); font-variant-numeric: tabular-nums; white-space: nowrap; }
.v-tools { display: flex; gap: 2px; }
.v-btn { display: grid; place-items: center; width: 32px; height: 30px; padding: 0; border: 1px solid transparent; border-radius: var(--corner); background: none; color: #e8eef5; font-size: 17px; line-height: 1; }
.v-btn:hover { border-color: rgba(255, 255, 255, .14); background: rgba(255, 255, 255, .1); }
.v-btn svg { width: 15px; height: 15px; fill: none; stroke: currentColor; stroke-width: 1.6; stroke-linecap: round; }
.v-btn .i-play, .v-btn .i-pause { fill: currentColor; stroke: none; }
.v-btn .i-pause, #viewer.is-show .v-btn .i-play { display: none; }
#viewer.is-show .v-btn .i-pause { display: block; }
.v-btn.is-on { color: #ffd84d; }
.v-btn.is-open { border-color: rgba(255, 255, 255, .18); background: rgba(255, 255, 255, .14); }
.v-stage { position: relative; overflow: hidden; touch-action: none; }
#v-thumb, #v-full { position: absolute; inset: 0; width: 100%; height: 100%; object-fit: contain; user-select: none; -webkit-user-drag: none; }
#v-thumb { filter: blur(8px); opacity: .85; }
#v-full { opacity: 0; transition: opacity .3s; transform-origin: center; }
#v-full.is-in { opacity: 1; }
.v-stage.is-zoomed #v-full { cursor: grab; transition: none; }
.v-stage.is-zoomed #v-thumb { visibility: hidden; }
.v-prev, .v-next { position: absolute; top: 50%; z-index: 2; width: 46px; height: 46px; margin-top: -23px; opacity: 0; transition: opacity .2s; }
.v-prev { left: 16px; }
.v-next { right: 16px; }
.v-stage:hover .v-prev, .v-stage:hover .v-next, .v-prev:focus-visible, .v-next:focus-visible { opacity: .94; }
.v-prev:disabled, .v-next:disabled { visibility: hidden; }
.v-prev svg, .v-next svg { width: 16px; height: 16px; }
.v-info { position: absolute; top: 12px; right: 12px; z-index: 3; width: 256px; max-height: calc(100% - 24px); overflow: auto; padding: 12px 14px;
  border: 1px solid rgba(255, 255, 255, .16); border-radius: var(--gleam-radius, 8px); background: rgba(20, 26, 34, .74);
  -webkit-backdrop-filter: blur(14px); backdrop-filter: blur(14px); box-shadow: 0 10px 30px rgba(0, 0, 0, .4); }
.v-info h4 { margin: 0 0 8px; font-size: 12.5px; font-weight: 600; }
.v-info dl { display: grid; grid-template-columns: auto minmax(0, 1fr); gap: 5px 10px; margin: 0; font-size: 12px; }
.v-info dt { color: rgba(255, 255, 255, .55); }
.v-info dd { margin: 0; overflow-wrap: anywhere; }
.v-strip { display: flex; gap: 4px; height: 64px; padding: 7px 12px; overflow-x: auto; border-top: 1px solid rgba(255, 255, 255, .08); background: rgba(255, 255, 255, .04); scrollbar-width: none; transition: opacity .4s; }
.v-strip::before, .v-strip::after { content: ""; flex: 1 0 0; }
.v-strip button { flex: none; width: 50px; height: 50px; padding: 0; overflow: hidden; border: 2px solid transparent; border-radius: 4px; background: rgba(255, 255, 255, .08); opacity: .55; }
.v-strip button.is-on { border-color: var(--gleam-accent); opacity: 1; }
.v-strip button:hover { opacity: 1; }
.v-strip img { display: block; width: 100%; height: 100%; object-fit: cover; }
/* a slideshow: only the photos; the rest comes back when the mouse moves */
#viewer.is-show { cursor: none; }
#viewer.is-show .v-top, #viewer.is-show .v-strip, #viewer.is-show .v-prev, #viewer.is-show .v-next { opacity: 0; }
#viewer.is-show.is-awake { cursor: default; }
#viewer.is-show.is-awake .v-top, #viewer.is-show.is-awake .v-strip { opacity: 1; }
#viewer.is-show .v-info { transition: opacity .4s; }
#viewer.is-show:not(.is-awake) .v-info { opacity: 0; }

/* ── a phone: the side becomes a row of chips, four photos a row, the viewer moved by swiping ── */
@media (max-width: 640px) {
  #app { grid-template-columns: minmax(0, 1fr); grid-template-rows: auto minmax(0, 1fr) auto; grid-template-areas: "side" "main" "status"; }
  #side { flex-direction: row; align-items: center; gap: 6px; padding: 8px 10px; overflow-x: auto; overflow-y: hidden; border-right: 0; border-bottom: 1px solid var(--line); scrollbar-width: none; }
  #side h3, .side-search { display: none; }
  #folders { display: contents; }
  #side .src { flex: none; width: auto; margin: 0; padding: 6px 12px; border: 1px solid var(--chip-edge); border-radius: var(--pill); background: var(--chip); }
  #side .src.add .label { display: none; }
  #side .src .n { display: none; }
  #main { --tile: calc((100vw - 10px) / 4 - 2px) !important; }
  .tiles { gap: 2px; padding: 0 2px 10px; }
  .tile { border-radius: 0; }
  .group h2 { padding: 10px 12px 6px; font-size: 14px; }
  .zoom { display: none; }
  .v-prev, .v-next, .v-strip { display: none; }
  .v-info { top: auto; right: 10px; bottom: 10px; left: 10px; width: auto; max-height: 50%; }
}
]]></style>
  <body><![CDATA[
<div id="app">
  <nav id="side">
    <label class="search side-search"><svg viewBox="0 0 16 16"><path d="M6.5 1a5.5 5.5 0 0 1 4.4 8.8l3.8 3.8-1.1 1.1-3.8-3.8A5.5 5.5 0 1 1 6.5 1zm0 1.6a3.9 3.9 0 1 0 0 7.8 3.9 3.9 0 0 0 0-7.8z"/></svg><input type="search" id="q" autocomplete="off" spellcheck="false" data-tt="search"></label>
    <h3 data-t="h.library"></h3>
    <button type="button" class="src" data-view="all"><span class="ico ico-photos"></span><span class="label" data-t="view.all"></span><span class="n" id="n-all"></span></button>
    <button type="button" class="src" data-view="favs"><span class="ico ico-star"></span><span class="label" data-t="view.favs"></span><span class="n" id="n-favs"></span></button>
    <h3 data-t="h.folders"></h3>
    <div id="folders"></div>
    <button type="button" class="src add" data-act="add"><span class="ico ico-plus"></span><span class="label" data-t="addFolder"></span></button>
  </nav>
  <main id="main" tabindex="0"></main>
  <footer id="status">
    <span id="count"></span><span id="reading"></span>
    <span class="grow"></span>
    <button type="button" class="pill-btn" data-act="slideshow"><svg viewBox="0 0 16 16"><path d="M4 2.2v11.6c0 .6.6.9 1.1.6l9-5.8c.5-.3.5-.9 0-1.2l-9-5.8C4.6 1.3 4 1.6 4 2.2z"/></svg><span data-t="slideshow"></span></button>
    <span class="zoom"><svg viewBox="0 0 16 16"><rect x="4.5" y="4.5" width="7" height="7" rx="1"/></svg><input type="range" id="zoom" min="80" max="260" step="10" data-tt="zoom"><svg viewBox="0 0 16 16"><rect x="1.5" y="1.5" width="13" height="13" rx="2"/></svg></span>
  </footer>
</div>

<dialog class="gleam-dialog info-dialog" id="info">
  <div class="form">
    <h2 data-t="info.title"></h2>
    <img id="info-pic" alt="">
    <dl id="info-dl"></dl>
    <div class="actions"><span class="spacer"></span><button type="button" class="btn" data-act="info-close" data-t="close"></button><button type="button" class="btn is-primary" data-act="info-open" data-t="open"></button></div>
  </div>
</dialog>

<div id="viewer" hidden tabindex="-1">
  <div class="v-top">
    <div class="v-title"><b id="v-name"></b><span id="v-date"></span></div>
    <span id="v-at"></span>
    <div class="v-tools">
      <button type="button" class="v-btn js-fav" data-act="v-fav" data-tt="fav">☆</button>
      <button type="button" class="v-btn" data-act="v-info" data-tt="info.title"><svg viewBox="0 0 16 16"><circle cx="8" cy="8" r="6.6"/><path d="M8 7.2v4.3M8 4.6v.1"/></svg></button>
      <button type="button" class="v-btn js-show" data-act="v-show" data-tt="slideshow"><svg class="i-play" viewBox="0 0 16 16"><path d="M4.5 2.8v10.4l8.5-5.2z"/></svg><svg class="i-pause" viewBox="0 0 16 16"><path d="M4 2.5h3v11H4zM9 2.5h3v11H9z"/></svg></button>
      <button type="button" class="v-btn" data-act="v-close" data-tt="close"><svg viewBox="0 0 16 16"><path d="M3.5 3.5l9 9M12.5 3.5l-9 9"/></svg></button>
    </div>
  </div>
  <div class="v-stage" id="v-stage">
    <img id="v-thumb" alt="" draggable="false">
    <img id="v-full" alt="" draggable="false">
    <button type="button" class="orb v-prev" data-act="v-prev" data-tt="prev"><svg viewBox="0 0 16 16"><path d="M10.5 2.5 5 8l5.5 5.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
    <button type="button" class="orb v-next" data-act="v-next" data-tt="next"><svg viewBox="0 0 16 16"><path d="M5.5 2.5 11 8l-5.5 5.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
    <aside class="v-info" id="v-info" hidden><h4 data-t="info.title"></h4><dl id="v-dl"></dl></aside>
  </div>
  <div class="v-strip" id="v-strip"></div>
</div>
]]></body>
  <script><![CDATA[
(async () => {
    'use strict';

    const $ = (s, root = document) => root.querySelector(s);
    const $$ = (s, root = document) => [...root.querySelectorAll(s)];
    const T = (k, v) => gleam.t(k, v);
    const el = (tag, cls, text) => { const e = document.createElement(tag); if (cls) e.className = cls; if (text != null) e.textContent = text; return e; };
    const collator = new Intl.Collator(gleam.lang, { numeric: true, sensitivity: 'base' });
    const phone = matchMedia('(max-width: 640px)');
    // the theme's look (as Gleamp): glass where its windows shine, flat where they don't
    const probe = el('button', 'btn is-primary');
    probe.hidden = true;
    document.body.append(probe);
    const gloss = () => {
        const root = document.documentElement;
        root.dataset.gloss = getComputedStyle(root).getPropertyValue('--win-gloss').trim() === 'none' ? 'off' : 'on';
        root.style.setProperty('--sel-text', getComputedStyle(probe).color);
    };
    gloss();
    document.getElementById('gleam-theme')?.addEventListener('load', gloss);
    new MutationObserver(gloss).observe(document.documentElement, { attributes: true, attributeFilter: ['data-scheme'] });
    $$('[data-t]').forEach((e) => { e.textContent = T(e.dataset.t); });
    $$('[data-tt]').forEach((e) => { e.title = T(e.dataset.tt); e.setAttribute('aria-label', e.title); });
    $('#q').placeholder = T('search');

    // ── What Galleria keeps (gleam.data): the folders (their keys), what it read of each photo, the favourites ──
    const PICS = ['.jpg', '.jpeg', '.png', '.gif', '.webp', '.avif', '.bmp'];
    const TYPES = [...PICS, 'image/jpeg', 'image/png', 'image/gif', 'image/webp', 'image/avif', 'image/bmp'];
    const ext = (n) => (String(n).match(/\.[^./]+$/) || [''])[0].toLowerCase();
    const isPic = (f) => PICS.includes(ext(f.name)) || /^image\/(jpeg|png|gif|webp|avif|bmp)$/.test(f.type || '');
    const defaults = { v: 1, folders: [], meta: {}, favs: [], tile: 150, view: 'all' };
    let data = { ...defaults, ...((await gleam.data.get().catch(() => null)) || {}) };
    const map = (x) => (x && typeof x === 'object' && !Array.isArray(x) ? x : {});
    data.meta = map(data.meta);
    if (!Array.isArray(data.folders)) data.folders = [];
    if (!Array.isArray(data.favs)) data.favs = [];
    data.tile = Math.max(80, Math.min(260, Number(data.tile) || 150));
    let saving = null;
    let unsaved = false;
    function save(now = false) {
        unsaved = true;
        clearTimeout(saving);
        saving = setTimeout(async () => {
            unsaved = false;
            let doc = data;
            if (JSON.stringify(doc).length > 1000000) doc = { ...data, meta: {} }; // read again next time
            try { await gleam.data.set(doc, { force: true }); } catch (e) { console.warn(e); }
        }, now ? 0 : 1500);
    }
    const leave = () => { if (unsaved) save(true); };
    window.addEventListener('pagehide', leave);
    document.addEventListener('visibilitychange', () => { if (document.visibilityState === 'hidden') leave(); });

    // ── Dates, sizes, words ───────────────────────────────────────────────────────────────────────────────
    const fmtMonth = new Intl.DateTimeFormat(gleam.lang, { month: 'long', year: 'numeric' });
    const fmtDay = new Intl.DateTimeFormat(gleam.lang, { day: 'numeric', month: 'long', year: 'numeric' });
    const fmtFull = new Intl.DateTimeFormat(gleam.lang, { dateStyle: 'long', timeStyle: 'short' });
    const cap = (s) => s.charAt(0).toLocaleUpperCase(gleam.lang) + s.slice(1);
    const month = (ms) => cap(fmtMonth.format(ms));
    const span = (a, b) => { try { return fmtDay.formatRange(a, b); } catch { return fmtDay.format(a); } };
    const count = (n) => T(n === 1 ? 'onePhoto' : 'photos', { n: n.toLocaleString(gleam.lang) });
    const bytes = (n) => (n >= 1e9 ? (n / 1e9).toLocaleString(gleam.lang, { maximumFractionDigits: 1 }) + ' GB' : n >= 1e6 ? (n / 1e6).toLocaleString(gleam.lang, { maximumFractionDigits: 1 }) + ' MB' : Math.max(1, Math.round(n / 1e3)) + ' KB');

    // ── What a photo says of itself: EXIF (date taken, camera, size), from its first bytes ──────────────────
    function exifOf(buf) {
        const v = new DataView(buf);
        const out = {};
        if (v.byteLength < 4 || v.getUint16(0) !== 0xFFD8) return out;
        let p = 2;
        while (p + 4 <= v.byteLength && v.getUint8(p) === 0xFF) {
            const m = v.getUint8(p + 1);
            const len = v.getUint16(p + 2);
            if (m === 0xD9 || m === 0xDA) break;
            if (m >= 0xC0 && m <= 0xCF && ![0xC4, 0xC8, 0xCC].includes(m) && p + 9 <= v.byteLength) { out.h = v.getUint16(p + 5); out.w = v.getUint16(p + 7); }
            if (m === 0xE1 && p + 10 <= v.byteLength && v.getUint32(p + 4) === 0x45786966) tiff(v, p + 10, out);
            p += 2 + len;
        }
        if (out.o >= 5 && out.o <= 8 && out.w) [out.w, out.h] = [out.h, out.w]; // shown turned
        return out;
    }
    function tiff(v, t, out) {
        if (t + 8 > v.byteLength) return;
        const le = v.getUint16(t) === 0x4949;
        const u16 = (o) => v.getUint16(t + o, le);
        const u32 = (o) => v.getUint32(t + o, le);
        const str = (o, n) => { let s = ''; for (let i = 0; i < n && t + o + i < v.byteLength; i++) { const c = v.getUint8(t + o + i); if (!c) break; s += String.fromCharCode(c); } return s.trim(); };
        const ifd = (o, fn) => {
            if (!o || t + o + 2 > v.byteLength) return;
            const n = u16(o);
            for (let i = 0; i < n; i++) {
                const e = o + 2 + i * 12;
                if (t + e + 12 > v.byteLength) return;
                const tag = u16(e), type = u16(e + 2), cnt = u32(e + 4);
                fn(tag, type, cnt, type === 2 && cnt > 4 ? u32(e + 8) : e + 8);
            }
        };
        let sub = 0;
        ifd(u32(4), (tag, type, cnt, at) => {
            if (tag === 0x010F) out.make = str(at, cnt);
            else if (tag === 0x0110) out.model = str(at, cnt);
            else if (tag === 0x0112) out.o = u16(at);
            else if (tag === 0x0132 && !out.dt) out.dt = str(at, cnt);
            else if (tag === 0x8769) sub = u32(at);
        });
        ifd(sub, (tag, type, cnt, at) => { if (tag === 0x9003) out.dt = str(at, cnt); });
    }
    const takenAt = (dt) => {
        const m = /^(\d{4}):(\d\d):(\d\d) (\d\d):(\d\d):(\d\d)/.exec(dt || '');
        return m && m[1] !== '0000' ? Math.round(new Date(+m[1], m[2] - 1, +m[3], +m[4], +m[5], +m[6]).getTime() / 1000) : 0;
    };
    async function readMeta(f) {
        const e = ext(f.name);
        if (e === '.jpg' || e === '.jpeg' || f.type === 'image/jpeg') {
            const x = exifOf(await gleam.files.read(f, 'arrayBuffer', { start: 0, end: 131072 }));
            const cam = x.model ? (x.make && !x.model.toLowerCase().startsWith(x.make.toLowerCase().split(' ')[0]) ? x.make + ' ' + x.model : x.model) : x.make || '';
            return { t: takenAt(x.dt), w: x.w || 0, h: x.h || 0, c: cam };
        }
        if (e === '.png' || f.type === 'image/png') {
            const b = new DataView(await gleam.files.read(f, 'arrayBuffer', { start: 0, end: 32 }));
            return b.byteLength >= 24 ? { w: b.getUint32(16), h: b.getUint32(20) } : {};
        }
        return {};
    }

    // ── The library: the folders the user gave, their photos ────────────────────────────────────────────────
    const photos = new Map(); // id → photo
    const folders = new Map(); // folder id → { id, name, key, missing, truncated }
    let loading = true;
    function apply(p, m) {
        p.taken = m?.t ? m.t * 1000 : 0;
        p.w = m?.w || 0;
        p.h = m?.h || 0;
        p.cam = m?.c || '';
        p.when = p.taken || p.modified;
    }
    function photoOf(f, folder) {
        const parts = String(f.path || f.name).split('/');
        const m = data.meta[f.id];
        const meta = m && m.r === f.revision ? m : null;
        const p = { id: f.id, file: f, folder, dir: parts.slice(0, -1).join('/'), name: f.name, size: f.size || 0, modified: Date.parse(f.modified || '') || 0, read: !!meta };
        apply(p, meta);
        return p;
    }
    function addFolder(got, key) {
        folders.set(got.id, { id: got.id, name: got.name, key, truncated: !!got.truncated });
        const known = data.folders.find((f) => f.id === got.id);
        if (known) Object.assign(known, { name: got.name, key }); else data.folders.push({ id: got.id, name: got.name, key });
        for (const f of got.files) if (isPic(f) && !photos.has(f.id)) photos.set(f.id, photoOf(f, got.id));
    }
    async function loadLibrary() {
        loading = true;
        photos.clear();
        folders.clear();
        render();
        const all = await Promise.all(data.folders.map(async (f) => {
            try { addFolder(await gleam.files.reopen(f.key, { types: TYPES }), f.key); return true; } catch {
                folders.set(f.id, { id: f.id, name: f.name, key: f.key, missing: true });
                return false;
            }
        }));
        if (all.every(Boolean)) { // everything there: what belongs to photos no longer there goes
            for (const id of Object.keys(data.meta)) if (!photos.has(+id)) delete data.meta[id];
            data.favs = data.favs.filter((id) => photos.has(id));
        }
        loading = false;
        render();
        readAll();
    }

    // reading the dates: two at a time (the site serves the bytes; it is not to be crowded)
    const queue = [];
    let busy = 0;
    let done = 0;
    let toRead = 0;
    let laterTimer = null;
    const later = () => { if (!laterTimer) laterTimer = setTimeout(() => { laterTimer = null; render(true); }, 900); };
    function readAll() {
        for (const p of photos.values()) if (!p.read && !queue.includes(p)) { queue.push(p); toRead++; }
        pump();
    }
    function pump() {
        while (busy < 2 && queue.length) {
            const p = queue.shift();
            busy++;
            readMeta(p.file).catch(() => ({})).then((m) => {
                data.meta[p.id] = { r: p.file.revision, ...m };
                p.read = true;
                apply(p, m);
                busy--;
                done++;
                if (done % 40 === 0) save();
                if (!queue.length && !busy) { toRead = 0; done = 0; save(); }
                later();
                drawStatus();
                pump();
            });
        }
    }

    // ── Thumbnails: the ones Files keeps, asked for as they come into sight ─────────────────────────────────
    const thumbs = new Map(); // id → data URL, or null (none)
    const wanted = new Set();
    let fetching = false;
    function paintThumb(id, url) {
        $$(`[data-id="${id}"]`).forEach((b) => {
            const img = $('img', b);
            if (!img) return;
            if (url) { img.onload = () => img.classList.add('is-in'); img.src = url; } else b.classList.add('no-thumb');
        });
        if (vlist[vi]?.id === id && url) { const th = $('#v-thumb'); th.src = url; th.hidden = false; }
        if (infoFor?.id === id && url && infoDlg.open) { $('#info-pic').src = url; $('#info-pic').hidden = false; }
    }
    async function pumpThumbs() {
        if (fetching || !wanted.size) return;
        fetching = true;
        const ids = [...wanted].slice(0, 120);
        ids.forEach((id) => wanted.delete(id));
        try {
            const got = await gleam.files.thumbs(ids);
            for (const id of ids) { const url = got[id] ?? null; thumbs.set(id, url); paintThumb(id, url); }
        } catch { /* asked again when they come into sight again */ }
        fetching = false;
        pumpThumbs();
    }
    const want = (ids) => { ids.forEach((id) => { if (!thumbs.has(id)) wanted.add(id); }); pumpThumbs(); };
    const seen = new IntersectionObserver((entries) => {
        const ids = [];
        for (const e of entries) if (e.isIntersecting) { seen.unobserve(e.target); ids.push(+e.target.dataset.id); }
        want(ids);
    }, { root: $('#main'), rootMargin: '500px 0px' });

    // ── The window ───────────────────────────────────────────────────────────────────────────────────────
    let view = ['all', 'favs'].includes(data.view) ? data.view : 'all';
    let arg = null; // the folder of view "folder"
    let selected = null;
    let shown = []; // the photos of the view, in their order (the viewer goes through them)
    const isFav = (p) => data.favs.includes(p.id);
    function setView(v, a = null) {
        view = v;
        arg = a;
        selected = null;
        if (v !== 'folder') { data.view = v; save(); }
        $('#main').scrollTop = 0;
        render();
    }
    function viewList() {
        let list = [...photos.values()];
        if (view === 'favs') list = list.filter(isFav);
        else if (view === 'folder') list = list.filter((p) => p.folder === arg);
        const q = $('#q').value.trim().toLowerCase();
        if (q) list = list.filter((p) => (p.name + '\n' + p.dir + '\n' + (p.when ? month(p.when) : '') + '\n' + p.cam).toLowerCase().includes(q));
        return list;
    }
    /** a folder: one group per folder inside it, oldest first; else one group per month, newest first */
    function groups(list) {
        const by = new Map();
        if (view === 'folder') {
            list.sort((x, y) => collator.compare(x.dir, y.dir) || (x.when - y.when) || collator.compare(x.name, y.name));
            for (const p of list) { if (!by.has(p.dir)) by.set(p.dir, []); by.get(p.dir).push(p); }
            return [...by].map(([dir, items]) => ({ title: dir ? dir.replace(/\//g, ' › ') : folders.get(arg)?.name || '', items, range: true }));
        }
        list.sort((x, y) => (y.when - x.when) || collator.compare(x.name, y.name));
        for (const p of list) {
            const d = new Date(p.when);
            const k = p.when ? d.getFullYear() * 12 + d.getMonth() : -1;
            if (!by.has(k)) by.set(k, []);
            by.get(k).push(p);
        }
        return [...by].map(([k, items]) => ({ title: k < 0 ? T('noDate') : month(items[0].when), items }));
    }
    function tile(p) {
        const b = el('button', 'tile');
        b.type = 'button';
        b.dataset.id = p.id;
        b.dataset.ext = ext(p.name).slice(1).toUpperCase();
        b.title = p.name;
        b.tabIndex = -1; // the grid takes the keys, not each photo
        if (selected === p.id) b.classList.add('is-on');
        if (isFav(p)) b.classList.add('is-fav');
        const img = new Image();
        img.alt = '';
        img.decoding = 'async';
        img.draggable = false;
        const url = thumbs.get(p.id);
        if (url) { img.src = url; img.className = 'is-in'; } else if (url === null) b.classList.add('no-thumb');
        b.append(img, el('i', 'ring'));
        return b;
    }
    function render(keep = false) {
        clearTimeout(laterTimer);
        laterTimer = null;
        const main = $('#main');
        const top = keep ? main.scrollTop : 0;
        $$('#side [data-view]').forEach((b) => b.classList.toggle('is-on', b.dataset.view === view));
        $('#n-all').textContent = photos.size ? photos.size.toLocaleString(gleam.lang) : '';
        const favs = [...photos.values()].filter(isFav).length;
        $('#n-favs').textContent = favs ? favs.toLocaleString(gleam.lang) : '';
        drawFolders();
        seen.disconnect();
        main.replaceChildren();
        if (!data.folders.length && !loading) { main.append(welcome()); shown = []; drawStatus(); return; }
        const gs = groups(viewList());
        shown = gs.flatMap((g) => g.items);
        if (!shown.length) {
            main.append(el('div', 'none', loading ? T('loading') : view === 'favs' ? T('favsEmpty') : T('noPhotos')));
            drawStatus();
            return;
        }
        const frag = document.createDocumentFragment();
        for (const g of gs) {
            const sec = el('section', 'group');
            const h = el('h2');
            h.append(el('span', 't', g.title), el('span', 'n', count(g.items.length)));
            const dated = g.items.filter((p) => p.when);
            if (g.range && dated.length) h.append(el('span', 'when', span(Math.min(...dated.map((p) => p.when)), Math.max(...dated.map((p) => p.when)))));
            const grid = el('div', 'tiles');
            for (const p of g.items) grid.append(tile(p));
            sec.append(h, grid);
            frag.append(sec);
        }
        main.append(frag);
        main.scrollTop = top;
        $$('.tile', main).forEach((t) => { if (!thumbs.has(+t.dataset.id)) seen.observe(t); });
        drawStatus();
    }
    function drawFolders() {
        const box = $('#folders');
        box.replaceChildren();
        for (const f of data.folders) {
            const known = folders.get(f.id);
            const b = el('button', 'src folder');
            b.type = 'button';
            b.dataset.folder = f.id;
            b.append(el('span', 'ico ico-folder'), el('span', 'label', f.name));
            const n = [...photos.values()].filter((p) => p.folder === f.id).length;
            if (n) b.append(el('span', 'n', n.toLocaleString(gleam.lang)));
            if (known?.missing) { b.classList.add('is-missing'); b.title = T('missing'); }
            if (view === 'folder' && arg === f.id) b.classList.add('is-on');
            box.append(b);
        }
    }
    function drawStatus() {
        const list = shown;
        const total = list.reduce((s, p) => s + p.size, 0);
        $('#count').textContent = list.length ? count(list.length) + (total ? ' · ' + bytes(total) : '') : '';
        $('#reading').textContent = toRead ? T('reading', { n: done, total: toRead }) : '';
    }
    const LOGO_SVG = "<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 96 96\">\n    <defs>\n      <linearGradient id=\"dp-mount\" x1=\"0\" y1=\"0\" x2=\"0\" y2=\"1\"><stop offset=\"0\" stop-color=\"#ffffff\"/><stop offset=\"1\" stop-color=\"#d3dee9\"/></linearGradient>\n      <linearGradient id=\"dp-sky\" x1=\"0\" y1=\"0\" x2=\"0\" y2=\"1\"><stop offset=\"0\" stop-color=\"#1f7fe0\"/><stop offset=\".65\" stop-color=\"#8fd6ff\"/><stop offset=\"1\" stop-color=\"#e6f7ff\"/></linearGradient>\n      <linearGradient id=\"dp-dusk\" x1=\"0\" y1=\"0\" x2=\"0\" y2=\"1\"><stop offset=\"0\" stop-color=\"#ff7a59\"/><stop offset=\"1\" stop-color=\"#ffd27d\"/></linearGradient>\n      <linearGradient id=\"dp-hill\" x1=\"0\" y1=\"0\" x2=\"0\" y2=\"1\"><stop offset=\"0\" stop-color=\"#9be65e\"/><stop offset=\"1\" stop-color=\"#2a8c35\"/></linearGradient>\n      <linearGradient id=\"dp-sea\" x1=\"0\" y1=\"0\" x2=\"0\" y2=\"1\"><stop offset=\"0\" stop-color=\"#2b9be0\"/><stop offset=\"1\" stop-color=\"#0d5aa6\"/></linearGradient>\n      <linearGradient id=\"dp-hi\" x1=\"0\" y1=\"0\" x2=\"0\" y2=\"1\"><stop offset=\"0\" stop-color=\"#fff\" stop-opacity=\".9\"/><stop offset=\"1\" stop-color=\"#fff\" stop-opacity=\"0\"/></linearGradient>\n      <radialGradient id=\"dp-floor\" cx=\"48\" cy=\"89\" r=\"34\" gradientUnits=\"userSpaceOnUse\"><stop offset=\"0\" stop-color=\"#0a3a6e\" stop-opacity=\".36\"/><stop offset=\"1\" stop-color=\"#0a3a6e\" stop-opacity=\"0\"/></radialGradient>\n      <clipPath id=\"dp-win\"><rect x=\"29\" y=\"29\" width=\"46\" height=\"38\" rx=\"2\"/></clipPath>\n    </defs>\n    <ellipse cx=\"50\" cy=\"89\" rx=\"33\" ry=\"5\" fill=\"url(#dp-floor)\"/>\n    <g transform=\"rotate(-13 42 46)\">\n      <rect x=\"12\" y=\"14\" width=\"58\" height=\"60\" rx=\"6\" fill=\"url(#dp-mount)\" stroke=\"#7d93a8\" stroke-width=\"1.4\"/>\n      <rect x=\"20\" y=\"22\" width=\"42\" height=\"35\" rx=\"2\" fill=\"url(#dp-dusk)\"/>\n      <circle cx=\"33\" cy=\"34\" r=\"5\" fill=\"#fff4c4\"/>\n      <path d=\"M20 57V47c7-6 13-6 20-1s15 3 22-2v13z\" fill=\"#8a4f8f\" opacity=\".85\"/>\n    </g>\n    <g transform=\"rotate(7 52 52)\">\n      <rect x=\"21\" y=\"21\" width=\"62\" height=\"64\" rx=\"6\" fill=\"url(#dp-mount)\" stroke=\"#5d7891\" stroke-width=\"1.5\"/>\n      <g clip-path=\"url(#dp-win)\">\n        <rect x=\"29\" y=\"29\" width=\"46\" height=\"38\" fill=\"url(#dp-sky)\"/>\n        <circle cx=\"64\" cy=\"39\" r=\"5.2\" fill=\"#fff3b0\"/>\n        <path d=\"M29 60c6-9 12-13 19-12 6 1 9 5 15 4 5-1 9-4 12-6v21H29z\" fill=\"url(#dp-hill)\"/>\n        <path d=\"M29 62h46v5H29z\" fill=\"url(#dp-sea)\"/>\n      </g>\n      <rect x=\"29\" y=\"29\" width=\"46\" height=\"38\" rx=\"2\" fill=\"none\" stroke=\"#56718a\" stroke-width=\".8\"/>\n      <path d=\"M33 74h22M33 78h14\" stroke=\"#9fb2c4\" stroke-width=\"1.6\" stroke-linecap=\"round\"/>\n      <path d=\"M27 22h50a5 5 0 0 1 5 5v14c-14-7-40-8-55 4V27a5 5 0 0 1 0-5z\" fill=\"url(#dp-hi)\" opacity=\".7\"/>\n    </g>\n  </svg>"; // the app's icon, for the welcome
    function welcome() {
        const box = el('div', 'welcome');
        const card = el('div', 'card');
        const logo = el('div');
        logo.innerHTML = LOGO_SVG;
        const go = el('button', 'btn is-primary', T('chooseFolder'));
        go.type = 'button';
        go.dataset.act = 'add';
        card.append(logo, el('h1', null, T('welcomeTitle')), el('p', null, T('welcomeText')), go);
        box.append(card);
        return box;
    }

    // the grid: a click picks, a double click (a tap on a phone) opens; the arrows move, Enter opens
    const main = $('#main');
    const tileOf = (e) => e.target.closest('.tile');
    const photo = (b) => photos.get(+b?.dataset.id) || vlist.find((p) => p.id === +b?.dataset.id);
    function pick(id, show = false) {
        selected = id;
        $$('.tile', main).forEach((t) => t.classList.toggle('is-on', +t.dataset.id === id));
        if (show) $(`.tile[data-id="${id}"]`, main)?.scrollIntoView({ block: 'nearest' });
    }
    main.addEventListener('click', (e) => {
        const b = tileOf(e);
        if (!b) return;
        pick(+b.dataset.id);
        if (phone.matches || matchMedia('(pointer: coarse)').matches) openViewer(shown, shown.findIndex((p) => p.id === +b.dataset.id));
    });
    main.addEventListener('dblclick', (e) => { const b = tileOf(e); if (b) openViewer(shown, shown.findIndex((p) => p.id === +b.dataset.id)); });
    main.addEventListener('keydown', (e) => {
        if (!shown.length || e.altKey || e.ctrlKey || e.metaKey) return;
        let i = shown.findIndex((p) => p.id === selected);
        if (e.key === 'Enter' && i >= 0) { e.preventDefault(); openViewer(shown, i); return; }
        if (e.key === ' ' && i >= 0) { e.preventDefault(); openViewer(shown, i); return; }
        if (e.key.toLowerCase() === 'f' && i >= 0) { toggleFav(shown[i]); return; }
        if (e.key.toLowerCase() === 'i' && i >= 0) { e.preventDefault(); showInfo(shown[i]); return; }
        // the columns of the grid: how many tiles share the first one's row
        const tiles = $$('.tile', main);
        const at = tiles.findIndex((t) => +t.dataset.id === selected);
        const cur = tiles[at];
        const cols = (() => { const row = cur?.parentElement; if (!row) return 1; const first = row.children[0].offsetTop; let n = 0; for (const c of row.children) { if (c.offsetTop !== first) break; n++; } return Math.max(1, n); })();
        const move = { ArrowRight: 1, ArrowLeft: -1, ArrowDown: cols, ArrowUp: -cols, Home: -Infinity, End: Infinity }[e.key];
        if (move === undefined) return;
        e.preventDefault();
        i = i < 0 ? 0 : Math.max(0, Math.min(shown.length - 1, i + (Number.isFinite(move) ? move : move > 0 ? shown.length : -shown.length)));
        pick(shown[i].id, true);
    });

    // the size of the thumbnails
    const zoom = $('#zoom');
    const drawTile = () => { main.style.setProperty('--tile', data.tile + 'px'); zoom.value = data.tile; };
    drawTile();
    zoom.addEventListener('input', () => { data.tile = +zoom.value; drawTile(); save(); });

    // ── The viewer: the photo over its thumbnail, the ones around it in a strip ─────────────────────────────
    const viewer = $('#viewer');
    const stage = $('#v-stage');
    const full = $('#v-full');
    const thumbImg = $('#v-thumb');
    let vlist = [];
    let vi = 0;
    let token = 0;
    const addresses = new Map(); // id → { url, at }
    async function address(p) {
        const a = addresses.get(p.id);
        if (a && Date.now() - a.at < 11 * 3600e3) return a.url;
        const url = await gleam.files.url(p.file);
        addresses.set(p.id, { url, at: Date.now() });
        return url;
    }
    function openViewer(list, i) {
        if (!list.length || i < 0) return;
        vlist = list;
        vi = i;
        viewer.hidden = false;
        $('#app').inert = true;
        drawViewer();
        viewer.focus({ preventScroll: true });
    }
    function closeViewer() {
        stopShow();
        viewer.hidden = true;
        $('#app').inert = false;
        const p = vlist[vi];
        if (p && photos.has(p.id)) { pick(p.id, true); main.focus({ preventScroll: true }); }
    }
    async function drawViewer() {
        const p = vlist[vi];
        if (!p) { closeViewer(); return; }
        const mine = ++token;
        resetZoom();
        $('#v-name').textContent = p.name;
        $('#v-date').textContent = p.when ? fmtFull.format(p.when) : '';
        $('#v-at').textContent = vlist.length > 1 ? T('of', { n: (vi + 1).toLocaleString(gleam.lang), total: vlist.length.toLocaleString(gleam.lang) }) : '';
        $('.v-prev').disabled = vi <= 0;
        $('.v-next').disabled = vi >= vlist.length - 1;
        drawFav();
        full.classList.remove('is-in');
        full.removeAttribute('src');
        const t = thumbs.get(p.id);
        thumbImg.hidden = !t;
        if (t) thumbImg.src = t; else want([p.id]);
        drawStrip();
        drawInfo();
        try {
            const url = await address(p);
            if (mine !== token) return;
            full.onload = () => { if (mine === token) { full.classList.add('is-in'); setTimeout(() => { if (mine === token) thumbImg.hidden = true; }, 320); } }; // (its blur would show round it)
            full.onerror = () => { if (mine === token) gleam.ui.toast(T('cantShow', { name: p.name })); };
            full.src = url;
        } catch (e) { gleam.ui.toast(e.message); }
        for (const d of [1, -1]) { // the next ones come at once
            const q = vlist[vi + d];
            if (q) address(q).then((u) => { const im = new Image(); im.src = u; }).catch(() => {});
        }
        if (!p.read) readMeta(p.file).then((m) => { data.meta[p.id] = { r: p.file.revision, ...m }; p.read = true; apply(p, m); if (vlist[vi] === p) { drawInfo(); $('#v-date').textContent = p.when ? fmtFull.format(p.when) : ''; } }).catch(() => {});
    }
    function go(by) {
        const i = Math.max(0, Math.min(vlist.length - 1, vi + by));
        if (i === vi) return;
        vi = i;
        drawViewer();
    }
    function drawFav() {
        const p = vlist[vi];
        const on = !!p && isFav(p);
        $$('.js-fav').forEach((b) => { b.textContent = on ? '★' : '☆'; b.classList.toggle('is-on', on); b.title = on ? T('unfav') : T('fav'); b.setAttribute('aria-label', b.title); });
    }
    function drawStrip() {
        const box = $('#v-strip');
        if (phone.matches || vlist.length < 2) { box.replaceChildren(); return; }
        const from = Math.max(0, vi - 15);
        const items = vlist.slice(from, vi + 16);
        box.replaceChildren(...items.map((p, k) => {
            const b = el('button');
            b.type = 'button';
            b.dataset.id = p.id;
            b.dataset.i = from + k;
            if (from + k === vi) b.classList.add('is-on');
            const img = new Image();
            img.alt = '';
            const url = thumbs.get(p.id);
            if (url) img.src = url;
            b.append(img);
            return b;
        }));
        want(items.map((p) => p.id));
        $('.is-on', box)?.scrollIntoView({ inline: 'center', block: 'nearest' });
    }
    $('#v-strip').addEventListener('click', (e) => { const b = e.target.closest('button'); if (b) { vi = +b.dataset.i; drawViewer(); } });
    function infoRows(p) {
        return [
            ['i.name', p.name],
            [p.taken ? 'i.taken' : 'i.fileDate', p.when ? fmtFull.format(p.when) : ''],
            ['i.dims', p.w && p.h ? `${p.w.toLocaleString(gleam.lang)} × ${p.h.toLocaleString(gleam.lang)}` : ''],
            ['i.size', p.size ? bytes(p.size) : ''],
            ['i.camera', p.cam],
            ['i.folder', [folders.get(p.folder)?.name, p.dir].filter(Boolean).join(' › ')],
        ].filter(([, v]) => v).flatMap(([k, v]) => [el('dt', null, T(k)), el('dd', null, v)]);
    }
    function drawInfo() {
        const box = $('#v-info');
        if (box.hidden) return;
        const p = vlist[vi];
        if (p) $('#v-dl').replaceChildren(...infoRows(p));
    }
    // from the grid (a right click › Information, or «i»): a window of its own, over the photos
    const infoDlg = $('#info');
    let infoFor = null;
    function showInfo(p) {
        infoFor = p;
        const pic = $('#info-pic');
        const t = thumbs.get(p.id);
        pic.hidden = !t;
        if (t) pic.src = t; else want([p.id]);
        $('#info-dl').replaceChildren(...infoRows(p));
        infoDlg.showModal();
        if (!p.read) readMeta(p.file).then((m) => {
            data.meta[p.id] = { r: p.file.revision, ...m };
            p.read = true;
            apply(p, m);
            if (infoFor === p && infoDlg.open) $('#info-dl').replaceChildren(...infoRows(p));
        }).catch(() => {});
    }
    infoDlg.addEventListener('click', (e) => { if (e.target === infoDlg) infoDlg.close(); }); // a click beside it
    infoDlg.addEventListener('close', () => { if (viewer.hidden) main.focus({ preventScroll: true }); });
    function toggleInfo() {
        const box = $('#v-info');
        box.hidden = !box.hidden;
        $('[data-act="v-info"]').classList.toggle('is-open', !box.hidden);
        drawInfo();
    }
    function toggleFav(p) {
        if (!p) return;
        data.favs = isFav(p) ? data.favs.filter((id) => id !== p.id) : [...data.favs, p.id];
        save(true);
        drawFav();
        $$(`.tile[data-id="${p.id}"]`).forEach((t) => t.classList.toggle('is-fav', isFav(p)));
        if (view === 'favs' && viewer.hidden) render(true); else $('#n-favs').textContent = [...photos.values()].filter(isFav).length || '';
    }

    // looking closer: a double click enlarges where it points, dragging moves it; a swipe goes on (a phone)
    let z = 1, tx = 0, ty = 0;
    function resetZoom() { z = 1; tx = 0; ty = 0; full.style.transform = ''; stage.classList.remove('is-zoomed'); }
    function zoomAt(x, y) {
        if (z > 1) { resetZoom(); return; }
        const r = stage.getBoundingClientRect();
        const fit = Math.min(r.width / (full.naturalWidth || r.width), r.height / (full.naturalHeight || r.height));
        z = Math.max(2, Math.min(6, 1 / fit));
        tx = -(x - r.left - r.width / 2) * (z - 1);
        ty = -(y - r.top - r.height / 2) * (z - 1);
        full.style.transform = `translate(${tx}px, ${ty}px) scale(${z})`;
        stage.classList.add('is-zoomed');
    }
    stage.addEventListener('dblclick', (e) => { if (!e.target.closest('button, .v-info')) zoomAt(e.clientX, e.clientY); });
    let drag = null;
    stage.addEventListener('pointerdown', (e) => {
        if (e.target.closest('button, .v-info')) return;
        drag = { x: e.clientX, y: e.clientY, tx, ty, t: Date.now() };
        stage.setPointerCapture(e.pointerId);
    });
    stage.addEventListener('pointermove', (e) => {
        if (!drag || z === 1) return;
        tx = drag.tx + e.clientX - drag.x;
        ty = drag.ty + e.clientY - drag.y;
        full.style.transform = `translate(${tx}px, ${ty}px) scale(${z})`;
    });
    stage.addEventListener('pointerup', (e) => {
        if (!drag) return;
        const dx = e.clientX - drag.x, dy = e.clientY - drag.y;
        drag = null;
        if (z !== 1 || e.pointerType === 'mouse') return;
        if (Math.abs(dx) > 60 && Math.abs(dx) > Math.abs(dy)) go(dx < 0 ? 1 : -1);
        else if (dy > 100) closeViewer();
    });

    // the slideshow: four seconds a photo, around again at the end; the mouse brings the keys back
    let showTimer = null;
    let awake = null;
    function startShow(list = shown, i = Math.max(0, shown.findIndex((p) => p.id === selected))) {
        if (viewer.hidden) openViewer(list, i);
        if (!vlist.length) return;
        viewer.classList.add('is-show');
        $('.js-show').title = T('stop');
        clearInterval(showTimer);
        showTimer = setInterval(() => { vi = (vi + 1) % vlist.length; drawViewer(); }, 4000);
    }
    function stopShow() {
        clearInterval(showTimer);
        showTimer = null;
        viewer.classList.remove('is-show', 'is-awake');
        $('.js-show').title = T('slideshow');
    }
    viewer.addEventListener('pointermove', () => {
        if (!showTimer) return;
        viewer.classList.add('is-awake');
        clearTimeout(awake);
        awake = setTimeout(() => viewer.classList.remove('is-awake'), 1800);
    });
    viewer.addEventListener('keydown', (e) => {
        if (menuBox) return;
        const k = e.key;
        if (k === 'Escape') { e.preventDefault(); if (showTimer) stopShow(); else closeViewer(); }
        else if (k === 'ArrowRight' || k === 'PageDown') { e.preventDefault(); go(1); }
        else if (k === 'ArrowLeft' || k === 'PageUp') { e.preventDefault(); go(-1); }
        else if (k === 'Home') { e.preventDefault(); go(-vlist.length); }
        else if (k === 'End') { e.preventDefault(); go(vlist.length); }
        else if (k === ' ') { e.preventDefault(); if (showTimer) stopShow(); else startShow(vlist, vi); }
        else if (k.toLowerCase() === 'f') toggleFav(vlist[vi]);
        else if (k.toLowerCase() === 'i') toggleInfo();
    });

    // ── Menus of the theme: a right click (a long press of a finger) ────────────────────────────────────────
    // a menu of the theme where the pointer is: items { label, action, checked?, danger?, disabled? } or '-'
    let menuBox = null;
    let menuBack = null;
    function closeMenu(restore = false) {
        if (!menuBox) return;
        menuBox.remove();
        menuBox = null;
        if (restore && menuBack?.isConnected) menuBack.focus({ preventScroll: true });
    }
    function popMenu(x, y, items, keyboard = false) {
        closeMenu();
        menuBack = document.activeElement;
        const list = el('ul', 'gleam-menu');
        list.setAttribute('role', 'menu');
        list.tabIndex = -1;
        const checks = items.some((it) => it !== '-' && 'checked' in it);
        let armed = keyboard; // a finger that opened it with a long press is lifted over it: that is no choice
        list.addEventListener('pointerdown', () => { armed = true; });
        for (const it of items) {
            const li = el('li');
            if (it === '-') { li.setAttribute('role', 'separator'); li.append(el('hr')); list.append(li); continue; }
            const b = el('button', it.danger ? 'is-danger' : '');
            b.type = 'button';
            b.setAttribute('role', checks ? 'menuitemcheckbox' : 'menuitem');
            if (checks) { b.setAttribute('aria-checked', String(!!it.checked)); b.append(el('i', 'tick', it.checked ? '✓' : '')); }
            b.append(el('span', null, it.label));
            b.disabled = !!it.disabled;
            b.addEventListener('click', (e) => { if (!armed && e.detail) return; closeMenu(true); it.action(); });
            b.addEventListener('pointerenter', () => { if (!b.disabled) b.focus({ preventScroll: true }); });
            li.append(b);
            list.append(li);
        }
        list.addEventListener('keydown', (e) => {
            const bs = [...list.querySelectorAll('button:not(:disabled)')], i = bs.indexOf(document.activeElement), n = bs.length;
            if (e.key === 'Escape' || e.key === 'Tab') { e.preventDefault(); closeMenu(true); return; }
            if ((e.key === 'ArrowDown' || e.key === 'ArrowUp') && n) { e.preventDefault(); bs[e.key === 'ArrowDown' ? (i + 1) % n : i <= 0 ? n - 1 : i - 1].focus(); }
        });
        document.body.append(list);
        const w = list.offsetWidth, h = list.offsetHeight;
        list.style.left = Math.max(4, Math.min(x, innerWidth - w - 4)) + 'px';
        list.style.top = (y + h > innerHeight - 4 ? Math.max(4, y - h) : y) + 'px';
        menuBox = list;
        (keyboard && list.querySelector('button:not(:disabled)') || list).focus({ preventScroll: true });
    }
    document.addEventListener('pointerdown', (e) => { if (menuBox && !menuBox.contains(e.target)) closeMenu(); }, true);
    document.addEventListener('scroll', (e) => { if (menuBox && !menuBox.contains(e.target)) closeMenu(); }, true);
    addEventListener('blur', () => closeMenu());
    addEventListener('resize', () => closeMenu());
    /** fn(element, x, y) on a right click, or a long press of a finger (an iPhone gives no contextmenu for it) */
    function onMenu(box, sel, fn) {
        let timer = null, x0 = 0, y0 = 0, done = 0;
        box.addEventListener('contextmenu', (e) => {
            const t = e.target.closest(sel);
            if (!t || !box.contains(t)) return;
            e.preventDefault();
            if (Date.now() - done < 900) return; // the long press opened it already
            done = Date.now();
            fn(t, e.clientX, e.clientY);
        });
        const stop = () => clearTimeout(timer);
        box.addEventListener('pointerdown', (e) => {
            if (e.pointerType !== 'touch') return;
            const t = e.target.closest(sel);
            if (!t || !box.contains(t)) return;
            x0 = e.clientX;
            y0 = e.clientY;
            stop();
            timer = setTimeout(() => { if (Date.now() - done < 900) return; done = Date.now(); fn(t, x0, y0); }, 520);
        });
        box.addEventListener('pointermove', (e) => { if (Math.hypot(e.clientX - x0, e.clientY - y0) > 10) stop(); });
        box.addEventListener('pointerup', stop);
        box.addEventListener('pointercancel', stop);
        box.addEventListener('click', (e) => { if (Date.now() - done < 900 && e.target.closest(sel)) { e.stopPropagation(); e.preventDefault(); } }, true);
    }

    onMenu(main, '.tile', (b, x, y) => {
        const p = photo(b);
        if (!p) return;
        pick(p.id);
        const i = shown.findIndex((q) => q.id === p.id);
        popMenu(x, y, [
            { label: T('open'), action: () => openViewer(shown, i) },
            { label: T('slideshowFrom'), action: () => startShow(shown, i) },
            '-',
            { label: isFav(p) ? T('unfav') : T('fav'), action: () => toggleFav(p) },
            { label: T('info.title'), action: () => showInfo(p) },
        ]);
    });
    onMenu($('#side'), '.folder', (b, x, y) => {
        const f = data.folders.find((v) => v.id === +b.dataset.folder);
        if (!f) return;
        popMenu(x, y, [
            { label: T('refresh'), action: loadLibrary },
            { label: T('removeFolderItem'), danger: true, action: () => removeFolder(f) },
        ]);
    });

    // ── Folders ──────────────────────────────────────────────────────────────────────────────────────────
    async function addFolderAsk() {
        let got;
        try { got = await gleam.files.openFolder({ types: TYPES }); } catch (e) { gleam.ui.toast(e.message); return; }
        if (!got) return;
        const key = await gleam.files.remember(got);
        addFolder(got, key);
        if (got.truncated) gleam.ui.toast(T('truncated', { name: got.name }));
        if (!got.files.some(isPic)) gleam.ui.toast(T('noPhotosIn', { name: got.name }));
        save(true);
        setView('folder', got.id);
        readAll();
    }
    async function removeFolder(f) {
        if (!(await gleam.ui.confirm(T('removeFolder', { name: f.name })))) return;
        data.folders = data.folders.filter((x) => x.id !== f.id);
        save(true);
        if (view === 'folder' && arg === f.id) { view = 'all'; arg = null; }
        await loadLibrary();
    }

    // ── Controls ─────────────────────────────────────────────────────────────────────────────────────────
    const actions = {
        add: addFolderAsk,
        refresh: loadLibrary,
        'v-all': () => setView('all'),
        'v-favs': () => setView('favs'),
        slideshow: () => startShow(),
        bigger: () => { data.tile = Math.min(260, data.tile + 30); drawTile(); save(); },
        smaller: () => { data.tile = Math.max(80, data.tile - 30); drawTile(); save(); },
        'v-prev': () => go(-1),
        'v-next': () => go(1),
        'v-close': closeViewer,
        'v-fav': () => toggleFav(vlist[vi]),
        'v-info': toggleInfo,
        'v-show': () => { if (showTimer) stopShow(); else startShow(vlist, vi); },
        'info-close': () => infoDlg.close(),
        'info-open': () => { const p = infoFor; infoDlg.close(); const i = shown.findIndex((q) => q.id === p?.id); if (i >= 0) openViewer(shown, i); else if (p) openViewer([p], 0); },
    };
    document.addEventListener('click', (e) => {
        const b = e.target.closest('[data-act]');
        if (b) { actions[b.dataset.act]?.(); return; }
        const v = e.target.closest('#side [data-view]');
        if (v) { setView(v.dataset.view); return; }
        const f = e.target.closest('#side .folder');
        if (f) setView('folder', +f.dataset.folder);
    });
    gleam.on('menu', (a) => actions[a]?.());
    let typing = null;
    $('#q').addEventListener('input', () => { clearTimeout(typing); typing = setTimeout(() => render(), 200); });
    phone.addEventListener('change', () => render(true));

    // ── Starting ─────────────────────────────────────────────────────────────────────────────────────────
    const launched = gleam.launch?.file; // opened from Files: that photo, big
    await loadLibrary();
    if (launched && isPic(launched)) {
        const p = photos.get(launched.id) || photoOf(launched, null);
        openViewer([p], 0);
    }
})();
]]></script>
</gleam-app>
