<?xml version="1.0" encoding="UTF-8"?>
<!--
  books.gleam — read your ePub books, a page at a time, and pick up where you left off.
  An ePub is a zip of web pages: the app opens it in the browser (DecompressionStream, no library), reads its
  package (title, author, cover, the order of the chapters, the contents) and shows one chapter at a time, cleaned:
  only the elements and attributes a book needs pass (no scripts, no event handlers, no links that leave the page),
  inside a shadow root that keeps the book's own style away from the app's. Pictures become blob: URLs, fonts and
  colours of the book are left out: the page is light or dark as the desktop's theme (or as the reader chooses),
  with the reader's size and font. The place reached in each book, a small cover and the reader's choices are kept
  with gleam.data; the books themselves stay in Files, given to the app one at a time (Open, or Files › Open with…).
-->
<gleam-app id="net.bluegleam.books" version="1.2.0" author="Bluegleam">

  <translations>
    <lang code="en" default="true"><![CDATA[{
      "name": "Books",
      "description": "Read your ePub books, a page at a time, and pick up where you left off.",
      "info": "Open an ePub from your files (or from Files › Open with…) and read it turning the pages, or scrolling.\nBooks remembers where you are in each book: tap it in the library and it starts from there, from any computer.\nSelect some text to highlight it; the highlights are listed beside the contents.\nThe text grows and shrinks (A− A+, or pinch the page), changes font, and the page is light or dark as your theme (Night switches it).\nOnly books without DRM. Books sees only the books you open with it, and never goes on the internet.",
      "file": "File", "view": "View",
      "open": "Open a book…", "library": "Library", "contents": "Contents", "textPanel": "Text and page…", "newWindow": "New window",
      "smallerShort": "A−", "biggerShort": "A+", "night": "Night",
      "bigger": "Bigger text", "smaller": "Smaller text",
      "serif": "Font with serifs", "sans": "Font without serifs",
      "pageTheme": "Page as the theme", "pageLight": "Light page", "pageDark": "Dark page",
      "paged": "Turn the pages", "scrolled": "Scroll",
      "size": "Size", "font": "Font", "serifShort": "Serif", "sansShort": "Sans serif",
      "page": "Page", "theme": "Theme", "light": "Light", "dark": "Dark",
      "reading": "Reading", "pagesShort": "Pages", "scrollShort": "Scroll",
      "yourBooks": "Your books",
      "emptyTitle": "No books yet",
      "emptyText": "Open an ePub from your files: Books remembers where you are in it.",
      "resumeHint": "To go on with a book, open it again from your files: it starts where you left off.",
      "resumeTap": "Tap a book to go on from where you left off.",
      "gone": "«{name}» is no longer among your files (or no longer yours to open): choose it again.",
      "highlight": "Highlight", "unhighlight": "Remove the highlight", "marksTab": "Highlights",
      "noMarks": "Nothing highlighted yet: select some text and choose «Highlight».",
      "markGone": "Passage not found: has the book changed?", "removeMark": "Remove",
      "tooManyMarks": "This book has {n} highlights already: remove some first.",
      "backTo": "Back to the book",
      "forget": "Take off the list",
      "readPct": "{n}% read", "finished": "Finished", "justOpened": "Just opened",
      "loading": "Opening the book…",
      "notEpub": "This file is not an ePub book that Books can open.",
      "drm": "This book is protected (DRM): it opens only with the app of the shop that sold it.",
      "broken": "This ePub is damaged: a part of it is missing ({name}).",
      "noRead": "The book could not be read: {error}",
      "externalTitle": "A link out of the book",
      "externalText": "Books doesn't open web pages: copy the address and open it in the browser.",
      "note": "Note", "goToNote": "Go to the note", "close": "Close",
      "pageOf": "{page} of {pages}",
      "prevPage": "Previous page", "nextPage": "Next page",
      "prevChapter": "Previous chapter", "nextChapter": "Next chapter",
      "theEnd": "The end of the book.",
      "untitled": "Untitled",
      "noContents": "This book has no contents."
    }]]></lang>
    <lang code="it"><![CDATA[{
      "name": "Libri",
      "description": "Leggi i tuoi libri ePub, una pagina alla volta, e riprendi da dove eri.",
      "info": "Apri un ePub dai tuoi file (o da File › Apri con…) e leggilo sfogliando le pagine, o scorrendo.\nLibri si ricorda a che punto sei in ogni libro: toccalo nella libreria e riparte da lì, anche da un altro computer.\nSeleziona un pezzo di testo per evidenziarlo; gli evidenziati sono elencati accanto all'indice.\nIl testo si ingrandisce e si rimpicciolisce (A− A+, o pizzicando la pagina), cambia carattere, e la pagina è chiara o scura come il tuo tema (Notte la cambia).\nSolo libri senza DRM. Libri vede solo i libri che apri con lui, e non va mai su internet.",
      "file": "File", "view": "Visualizza",
      "open": "Apri un libro…", "library": "Libreria", "contents": "Indice", "textPanel": "Testo e pagina…", "newWindow": "Nuova finestra",
      "smallerShort": "A−", "biggerShort": "A+", "night": "Notte",
      "bigger": "Testo più grande", "smaller": "Testo più piccolo",
      "serif": "Carattere con grazie", "sans": "Carattere senza grazie",
      "pageTheme": "Pagina come il tema", "pageLight": "Pagina chiara", "pageDark": "Pagina scura",
      "paged": "Sfoglia le pagine", "scrolled": "Scorri",
      "size": "Grandezza", "font": "Carattere", "serifShort": "Con grazie", "sansShort": "Senza grazie",
      "page": "Pagina", "theme": "Tema", "light": "Chiara", "dark": "Scura",
      "reading": "Lettura", "pagesShort": "Pagine", "scrollShort": "Scorrendo",
      "yourBooks": "I tuoi libri",
      "emptyTitle": "Ancora nessun libro",
      "emptyText": "Apri un ePub dai tuoi file: Libri si ricorda a che punto sei.",
      "resumeHint": "Per continuare un libro, aprilo di nuovo dai tuoi file: riparte da dove eri.",
      "resumeTap": "Tocca un libro per riprenderlo da dove eri.",
      "gone": "«{name}» non è più tra i tuoi file (o non puoi più aprirlo): sceglilo di nuovo.",
      "highlight": "Evidenzia", "unhighlight": "Togli l'evidenziazione", "marksTab": "Evidenziati",
      "noMarks": "Ancora niente di evidenziato: seleziona un pezzo di testo e scegli «Evidenzia».",
      "markGone": "Passo non trovato: il libro è cambiato?", "removeMark": "Togli",
      "tooManyMarks": "Questo libro ha già {n} evidenziazioni: togline qualcuna prima.",
      "backTo": "Torna al libro",
      "forget": "Togli dalla lista",
      "readPct": "Al {n}%", "finished": "Finito", "justOpened": "Appena aperto",
      "loading": "Apro il libro…",
      "notEpub": "Questo file non è un libro ePub che Libri sa aprire.",
      "drm": "Questo libro è protetto (DRM): si apre solo con l'app del negozio che l'ha venduto.",
      "broken": "Questo ePub è danneggiato: ne manca una parte ({name}).",
      "noRead": "Non sono riuscito a leggere il libro: {error}",
      "externalTitle": "Un collegamento fuori dal libro",
      "externalText": "Libri non apre le pagine web: copia l'indirizzo e aprilo nel browser.",
      "note": "Nota", "goToNote": "Vai alla nota", "close": "Chiudi",
      "pageOf": "{page} di {pages}",
      "prevPage": "Pagina precedente", "nextPage": "Pagina successiva",
      "prevChapter": "Capitolo precedente", "nextChapter": "Capitolo successivo",
      "theEnd": "Fine del libro.",
      "untitled": "Senza titolo",
      "noContents": "Questo libro non ha un indice."
    }]]></lang>
  </translations>

  <icon><![CDATA[<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 48 48"><defs><linearGradient id="v" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#a8e0bb"/><stop offset=".55" stop-color="#4ea576"/><stop offset="1" stop-color="#2d7753"/></linearGradient><linearGradient id="s" x1="0" x2="1"><stop offset="0" stop-color="#2d7753" stop-opacity=".9"/><stop offset=".75" stop-color="#2d7753" stop-opacity=".35"/><stop offset="1" stop-color="#2d7753" stop-opacity="0"/></linearGradient><linearGradient id="g" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff" stop-opacity=".75"/><stop offset="1" stop-color="#fff" stop-opacity=".04"/></linearGradient><radialGradient id="b" cx=".5" cy="1" r=".6"><stop offset="0" stop-color="#fff" stop-opacity=".3"/><stop offset="1" stop-color="#fff" stop-opacity="0"/></radialGradient><linearGradient id="p" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#ffffff"/><stop offset="1" stop-color="#e9e5db"/></linearGradient><linearGradient id="w" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#ffffff"/><stop offset="1" stop-color="#eef3ef"/></linearGradient><linearGradient id="r" x1="0" x2="1"><stop offset="0" stop-color="#f6dd92"/><stop offset=".55" stop-color="#e2b547"/><stop offset="1" stop-color="#b8871f"/></linearGradient></defs><rect x="7" y="6" width="37" height="38" rx="3" fill="url(#p)" stroke="#c8c0b0" stroke-width=".8"/><path d="M9 41.6h33.4M9 42.9h33.4M42.3 8.5v31.6M43.4 8.5v31.6" stroke="#d9d2c4" stroke-width=".55"/><rect x="4" y="4" width="37" height="36" rx="3.2" fill="url(#v)" stroke="#246240" stroke-width=".9"/><rect x="4" y="4" width="7" height="36" rx="3.2" fill="url(#s)"/><path d="M11.2 4.6v34.8" stroke="#fff" stroke-opacity=".28" stroke-width=".8"/><path d="M10.4 4.6v34.8" stroke="#246240" stroke-opacity=".5" stroke-width=".7"/><rect x="6.6" y="6.4" width="32" height="31.2" rx="2" fill="none" stroke="#fff" stroke-opacity=".5" stroke-width=".75" stroke-dasharray="1.5 1.3"/><rect x="4" y="24" width="37" height="16" rx="3.2" fill="url(#b)"/><path d="M5.2 7.3a2.8 2.8 0 0 1 2.8-2.8h29.4a2.8 2.8 0 0 1 2.8 2.8v8.4C30.5 12 15 12.4 5.2 18Z" fill="url(#g)"/><circle cx="25.5" cy="21.5" r="10.2" fill="url(#w)" stroke="#246240" stroke-opacity=".25" stroke-width=".6"/><g transform="translate(25.5 20.9)" fill="#3a8d63"><path d="M0-2.7C-2.1-4.6-4.8-5-7.3-4.4V4.6C-4.8 4-2.1 4.4 0 6.2Z"/><path d="M0-2.7C2.1-4.6 4.8-5 7.3-4.4V4.6C4.8 4 2.1 4.4 0 6.2Z"/></g><path d="M13.4 38.6h4.6v8.2l-2.3-1.9-2.3 1.9Z" fill="url(#r)" stroke="#9a7016" stroke-width=".7" stroke-linejoin="round"/><path d="M14.2 39.4h1.1v5.8l-1.1.9Z" fill="#fff" opacity=".45"/></svg>]]></icon>

  <window width="920" height="680"/>

  <opens types=".epub application/epub+zip"/>

  <!-- ☰: the first menu is its first level, View › the second -->
  <menu>
    <menu label="file">
      <item label="open" action="open" shortcut="Ctrl+O" icon="open"/>
      <item label="library" action="library" icon="home"/>
      <item label="contents" action="contents" icon="list"/>
      <item label="textPanel" action="text" icon="text"/>
      <separator/>
      <item label="newWindow" action="" target="window" icon="new-window"/>
    </menu>
    <menu label="view" icon="view">
      <item label="bigger" action="bigger"/>
      <item label="smaller" action="smaller"/>
      <separator/>
      <item label="serif" action="serif"/>
      <item label="sans" action="sans"/>
      <separator/>
      <item label="pageTheme" action="page-theme"/>
      <item label="pageLight" action="page-light"/>
      <item label="pageDark" action="page-dark"/>
      <separator/>
      <item label="paged" action="flow-paged"/>
      <item label="scrolled" action="flow-scrolled"/>
    </menu>
  </menu>

  <!-- the same actions as View › bigger and smaller: gleam.ui.state() greys both at the ends -->
  <bar>
    <item label="contents" action="contents" icon="list"/>
    <item label="smallerShort" action="smaller" icon="zoom-out"/>
    <item label="biggerShort" action="bigger" icon="zoom-in"/>
    <item label="night" action="night" icon="moon"/>
  </bar>

  <asset name="book.svg" type="image/svg+xml"><![CDATA[<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 48 48"><defs><linearGradient id="v" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#a8e0bb"/><stop offset=".55" stop-color="#4ea576"/><stop offset="1" stop-color="#2d7753"/></linearGradient><linearGradient id="s" x1="0" x2="1"><stop offset="0" stop-color="#2d7753" stop-opacity=".9"/><stop offset=".75" stop-color="#2d7753" stop-opacity=".35"/><stop offset="1" stop-color="#2d7753" stop-opacity="0"/></linearGradient><linearGradient id="g" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff" stop-opacity=".75"/><stop offset="1" stop-color="#fff" stop-opacity=".04"/></linearGradient><radialGradient id="b" cx=".5" cy="1" r=".6"><stop offset="0" stop-color="#fff" stop-opacity=".3"/><stop offset="1" stop-color="#fff" stop-opacity="0"/></radialGradient><linearGradient id="p" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#ffffff"/><stop offset="1" stop-color="#e9e5db"/></linearGradient><linearGradient id="w" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#ffffff"/><stop offset="1" stop-color="#eef3ef"/></linearGradient><linearGradient id="r" x1="0" x2="1"><stop offset="0" stop-color="#f6dd92"/><stop offset=".55" stop-color="#e2b547"/><stop offset="1" stop-color="#b8871f"/></linearGradient></defs><rect x="7" y="6" width="37" height="38" rx="3" fill="url(#p)" stroke="#c8c0b0" stroke-width=".8"/><path d="M9 41.6h33.4M9 42.9h33.4M42.3 8.5v31.6M43.4 8.5v31.6" stroke="#d9d2c4" stroke-width=".55"/><rect x="4" y="4" width="37" height="36" rx="3.2" fill="url(#v)" stroke="#246240" stroke-width=".9"/><rect x="4" y="4" width="7" height="36" rx="3.2" fill="url(#s)"/><path d="M11.2 4.6v34.8" stroke="#fff" stroke-opacity=".28" stroke-width=".8"/><path d="M10.4 4.6v34.8" stroke="#246240" stroke-opacity=".5" stroke-width=".7"/><rect x="6.6" y="6.4" width="32" height="31.2" rx="2" fill="none" stroke="#fff" stroke-opacity=".5" stroke-width=".75" stroke-dasharray="1.5 1.3"/><rect x="4" y="24" width="37" height="16" rx="3.2" fill="url(#b)"/><path d="M5.2 7.3a2.8 2.8 0 0 1 2.8-2.8h29.4a2.8 2.8 0 0 1 2.8 2.8v8.4C30.5 12 15 12.4 5.2 18Z" fill="url(#g)"/><circle cx="25.5" cy="21.5" r="10.2" fill="url(#w)" stroke="#246240" stroke-opacity=".25" stroke-width=".6"/><g transform="translate(25.5 20.9)" fill="#3a8d63"><path d="M0-2.7C-2.1-4.6-4.8-5-7.3-4.4V4.6C-4.8 4-2.1 4.4 0 6.2Z"/><path d="M0-2.7C2.1-4.6 4.8-5 7.3-4.4V4.6C4.8 4 2.1 4.4 0 6.2Z"/></g><path d="M13.4 38.6h4.6v8.2l-2.3-1.9-2.3 1.9Z" fill="url(#r)" stroke="#9a7016" stroke-width=".7" stroke-linejoin="round"/><path d="M14.2 39.4h1.1v5.8l-1.1.9Z" fill="#fff" opacity=".45"/></svg>]]></asset>

  <style><![CDATA[
    body { overflow: hidden; }
    [hidden] { display: none !important; }
    #app { position: absolute; inset: 0; }

    /* ── The library ── */
    #library { position: absolute; inset: 0; overflow: auto; padding: 22px clamp(14px, 4vw, 40px) 32px; box-sizing: border-box; }
    .lib-head { display: flex; align-items: center; justify-content: space-between; gap: 12px; flex-wrap: wrap; max-width: 980px; margin: 0 auto 6px; }
    .lib-head h1 { margin: 0; font-size: 20px; font-weight: 600; }
    .lib-hint { max-width: 980px; margin: 0 auto 18px; color: var(--gleam-muted); font-size: 13px; }
    #shelf { list-style: none; margin: 0 auto; padding: 0; max-width: 980px; display: grid; grid-template-columns: repeat(auto-fill, minmax(min(300px, 100%), 1fr)); gap: 12px; }
    .shelf-item { position: relative; }
    .shelf-open { display: flex; gap: 14px; width: 100%; padding: 12px; text-align: start; color: inherit; font: inherit; background: var(--gleam-surface); border: 1px solid var(--gleam-border); border-radius: var(--gleam-radius); cursor: pointer; box-sizing: border-box; }
    .shelf-open:hover { background: var(--gleam-hover); }
    .shelf-open:focus-visible { outline: none; box-shadow: var(--gleam-focus); }
    .shelf-item.is-open .shelf-open { border-color: var(--gleam-accent); }
    .cover { flex: none; width: 64px; height: 96px; border-radius: 3px; overflow: hidden; box-shadow: 0 1px 3px rgba(0, 0, 0, .3); background: var(--gleam-sunken); }
    .cover img { display: block; width: 100%; height: 100%; object-fit: cover; }
    .cover.is-blank { display: grid; place-items: center; padding: 6px 5px; box-sizing: border-box; color: #fff; font: 600 10px/1.25 Georgia, serif; text-align: center; text-shadow: 0 1px 1px rgba(0, 0, 0, .35); hyphens: auto; overflow-wrap: break-word; }
    .cover.is-blank span { display: -webkit-box; -webkit-line-clamp: 6; -webkit-box-orient: vertical; overflow: hidden; }
    .shelf-meta { display: flex; flex-direction: column; gap: 4px; min-width: 0; flex: 1; padding-right: 26px; }
    .shelf-title { font-weight: 600; line-height: 1.3; display: -webkit-box; -webkit-line-clamp: 3; -webkit-box-orient: vertical; overflow: hidden; }
    .shelf-author { color: var(--gleam-muted); font-size: 13px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .shelf-bar { height: 4px; margin-top: auto; border-radius: 2px; background: var(--gleam-border); overflow: hidden; }
    .shelf-bar > span { display: block; height: 100%; background: var(--gleam-accent); }
    .shelf-state { color: var(--gleam-muted); font-size: 12px; }
    .shelf-forget { position: absolute; top: 6px; right: 6px; width: 30px; height: 30px; display: grid; place-items: center; padding: 0; color: var(--gleam-muted); font-size: 18px; line-height: 1; background: none; border: 0; border-radius: 50%; cursor: pointer; }
    .shelf-forget:hover { background: var(--gleam-hover); color: var(--gleam-text); }
    .lib-empty { display: grid; justify-items: center; gap: 10px; max-width: 420px; margin: 8vh auto 0; text-align: center; color: var(--gleam-muted); }
    .lib-empty img { width: 72px; height: 72px; }
    .lib-empty strong { color: var(--gleam-text); font-size: 16px; }
    .lib-empty p { margin: 0 0 6px; text-wrap: pretty; }

    /* ── The reader: contents on the left, the page on the right ── */
    #reader { position: absolute; inset: 0; display: flex; }
    #toc { flex: none; width: 270px; display: flex; flex-direction: column; background: var(--gleam-sunken); border-right: 1px solid var(--gleam-border); }
    .toc-head { display: flex; align-items: center; gap: 8px; padding: 12px 8px 8px 14px; }
    .toc-head strong { flex: 1; min-width: 0; font-size: 13px; line-height: 1.3; overflow: hidden; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; }
    .toc-close { width: 30px; height: 30px; padding: 0; color: var(--gleam-muted); font-size: 18px; background: none; border: 0; border-radius: 50%; cursor: pointer; }
    .toc-close:hover { background: var(--gleam-hover); }
    #toc-list { flex: 1; overflow: auto; padding: 0 6px 12px; }
    #toc-list button { display: block; width: 100%; padding: 7px 8px; color: inherit; font: inherit; font-size: 13px; line-height: 1.35; text-align: start; background: none; border: 0; border-radius: var(--gleam-radius-small); cursor: pointer; }
    #toc-list button:hover { background: var(--gleam-hover); }
    #toc-list button.is-here { background: var(--gleam-selected); font-weight: 600; }
    #toc-list .muted, #marks-list .muted { padding: 8px; color: var(--gleam-muted); font-size: 13px; }
    .side-tabs { display: flex; margin: 0 10px 8px; }
    .side-tabs label { flex: 1; }
    .side-tabs label > span { justify-content: center; padding: 4px 8px; font-size: 12.5px; }
    #marks-list { flex: 1; overflow: auto; padding: 0 6px 12px; }
    .mark-item { position: relative; display: block; width: 100%; padding: 8px 30px 8px 8px; color: inherit; font: inherit; font-size: 13px; text-align: start; background: none; border: 0; border-radius: var(--gleam-radius-small); cursor: pointer; }
    .mark-item:hover { background: var(--gleam-hover); }
    .mark-item small { display: block; margin-bottom: 3px; color: var(--gleam-muted); font-size: 11.5px; }
    .mark-item q { display: -webkit-box; -webkit-line-clamp: 4; -webkit-box-orient: vertical; overflow: hidden; quotes: none; line-height: 1.4; }
    .mark-item q::before { content: ""; }
    .mark-item q span { background: color-mix(in srgb, #ffd200 38%, transparent); border-radius: 2px; }
    .mark-item.is-gone q { color: var(--gleam-muted); font-style: italic; }
    .mark-item .mark-off { position: absolute; top: 6px; right: 4px; width: 24px; height: 24px; padding: 0; color: var(--gleam-muted); font-size: 16px; line-height: 1; background: none; border: 0; border-radius: 50%; cursor: pointer; }
    .mark-item .mark-off:hover { color: var(--gleam-text); background: var(--gleam-hover); }
    #mark-pop { position: absolute; z-index: 18; display: flex; padding: 3px; color: var(--gleam-text); background: var(--gleam-surface); border: 1px solid var(--gleam-border); border-radius: 999px; box-shadow: 0 6px 18px rgba(0, 0, 0, .22); transform: translateX(-50%); }
    #mark-pop button { display: flex; align-items: center; gap: 6px; padding: 6px 12px; color: inherit; font: 600 13px/1 var(--gleam-font); white-space: nowrap; background: none; border: 0; border-radius: 999px; cursor: pointer; }
    #mark-pop button:hover { background: var(--gleam-hover); }
    #mark-pop button::before { content: ""; width: 12px; height: 12px; border-radius: 3px; background: #ffd200; box-shadow: inset 0 0 0 1px rgba(0, 0, 0, .15); }
    #mark-pop button.is-off::before { background: none; box-shadow: inset 0 0 0 1.5px currentColor; }

    /* the page: light or dark as the theme (or as chosen), never the theme's other colours */
    #stage { --bk-bg: #fbfaf6; --bk-fg: #24221e; --bk-muted: #7b776f; --bk-link: #2b62a3; --bk-line: rgba(0, 0, 0, .1); --bk-mark: rgba(255, 210, 0, .42);
      flex: 1; min-width: 0; position: relative; display: flex; flex-direction: column; color: var(--bk-fg); background: var(--bk-bg); }
    :root[data-scheme="dark"] #stage:not([data-page="light"]), #stage[data-page="dark"] {
      --bk-bg: #1c1d1f; --bk-fg: #d9d5cc; --bk-muted: #8f8b83; --bk-link: #91b9ea; --bk-line: rgba(255, 255, 255, .12); --bk-mark: rgba(255, 186, 60, .3); }
    #view { flex: 1; min-height: 0; position: relative; outline: none; }
    #clip:focus { outline: none; }
    #clip { position: absolute; overflow: hidden; overflow: clip; }
    #view.is-paged { touch-action: none; cursor: default; }
    #view.is-scrolled #clip { inset: 0; overflow: auto; overscroll-behavior: contain; touch-action: pan-y; }
    #page { box-sizing: border-box; }
    #view.is-paged #page { will-change: transform; }
    #view.is-scrolled #page { max-width: calc(var(--bk-size) * 36); margin: 0 auto; padding: 28px clamp(16px, 5vw, 48px) 12px; }
    .chapter-nav { display: flex; justify-content: space-between; gap: 10px; max-width: calc(var(--bk-size) * 36); margin: 0 auto; padding: 8px clamp(16px, 5vw, 48px) 40px; box-sizing: border-box; }
    #view.is-paged .chapter-nav { display: none; }
    .chapter-nav button { padding: 8px 14px; color: var(--bk-link); font: inherit; font-size: 14px; background: none; border: 1px solid var(--bk-line); border-radius: 999px; cursor: pointer; }
    .chapter-nav button:disabled { visibility: hidden; }
    #status { flex: none; display: flex; align-items: center; gap: 4px; padding: 2px 6px 4px; color: var(--bk-muted); font: 12px/1.2 var(--gleam-font); }
    #status .where { flex: 1; min-width: 0; text-align: center; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    #status .where b { font-weight: 500; }
    .turn { flex: none; width: 34px; height: 30px; padding: 0; color: var(--bk-muted); font: 20px/1 var(--gleam-font); background: none; border: 0; border-radius: 6px; cursor: pointer; }
    .turn:hover { color: var(--bk-fg); background: var(--bk-line); }
    .turn:disabled { opacity: .3; cursor: default; background: none; }

    /* ── Text (Aa), a note, a link: small panels over the page ── */
    .pop { position: absolute; z-index: 20; box-sizing: border-box; color: var(--gleam-text); background: var(--gleam-surface); border: 1px solid var(--gleam-border); border-radius: var(--gleam-radius); box-shadow: var(--gleam-shadow), 0 10px 30px rgba(0, 0, 0, .25); }
    #textbox { top: 8px; right: 8px; width: min(340px, calc(100% - 16px)); padding: 14px; display: grid; gap: 12px; }
    #textbox .row { display: flex; align-items: center; justify-content: space-between; gap: 10px; flex-wrap: wrap; }
    #textbox .row > span:first-child { color: var(--gleam-muted); font-size: 13px; }
    .sizes { display: flex; align-items: center; gap: 6px; }
    .sizes output { min-width: 46px; text-align: center; font-variant-numeric: tabular-nums; }
    .sizes .btn { min-width: 36px; font-size: 16px; }
    #note { left: 50%; bottom: 44px; transform: translateX(-50%); width: min(560px, calc(100% - 20px)); max-height: min(60%, 420px); display: flex; flex-direction: column; }
    .note-head { display: flex; align-items: center; gap: 8px; padding: 10px 10px 4px 16px; }
    .note-head strong { flex: 1; }
    .note-body { overflow: auto; padding: 4px 16px 10px; font-family: var(--bk-font); font-size: 15px; line-height: 1.55; }
    .note-body p { margin: 0 0 .6em; }
    .note-body li { list-style: none; }
    .note-body img { max-width: 100%; height: auto; }
    .note-body input { width: 100%; box-sizing: border-box; }
    .note-actions { display: flex; justify-content: flex-end; gap: 8px; padding: 6px 12px 12px; }

    #zoom { position: absolute; left: 50%; top: 42%; z-index: 15; transform: translate(-50%, -50%); padding: 8px 16px; color: #fff; font: 600 18px/1 var(--gleam-font); font-variant-numeric: tabular-nums; background: rgba(0, 0, 0, .62); border-radius: 999px; pointer-events: none; opacity: 0; transition: opacity .25s; }
    #zoom.is-on { opacity: 1; transition: none; }
    #loading { position: absolute; inset: 0; z-index: 30; display: grid; place-content: center; justify-items: center; gap: 12px; color: var(--gleam-muted); background: color-mix(in srgb, var(--gleam-bg, #fff) 70%, transparent); }
    .spinner { width: 30px; height: 30px; border: 3px solid var(--gleam-border); border-top-color: var(--gleam-accent); border-radius: 50%; animation: spin .8s linear infinite; }
    :root[data-motion="reduced"] .spinner { animation-duration: 2.4s; }
    @keyframes spin { to { transform: rotate(1turn); } }

    @media (max-width: 700px) {
      #toc { position: absolute; inset: 0; z-index: 10; width: auto; border-right: 0; }
      .shelf-forget { opacity: 1; }
    }
  ]]></style>

  <body><![CDATA[
    <div id="app">
      <section id="library">
        <div class="lib-head"><h1 id="lib-title"></h1><button type="button" class="btn is-primary" id="lib-open"></button></div>
        <p class="lib-hint" id="lib-hint"></p>
        <ul id="shelf"></ul>
        <div class="lib-empty" id="lib-empty" hidden><img id="lib-icon" alt=""><strong id="empty-title"></strong><p id="empty-text"></p><button type="button" class="btn is-primary" id="empty-open"></button></div>
      </section>

      <section id="reader" hidden>
        <aside id="toc" hidden><div class="toc-head"><strong id="toc-title"></strong><button type="button" class="toc-close" id="toc-close">×</button></div>
          <div class="segmented side-tabs"><label><input type="radio" name="side" value="toc" checked><span data-t="contents"></span></label><label><input type="radio" name="side" value="marks"><span id="marks-tab"></span></label></div>
          <nav id="toc-list"></nav><div id="marks-list" hidden></div></aside>
        <div id="stage" data-page="theme">
          <div id="view" tabindex="-1">
            <div id="clip" tabindex="-1">
              <div id="page"></div>
              <div class="chapter-nav"><button type="button" id="ch-prev"></button><button type="button" id="ch-next"></button></div>
            </div>
          </div>
          <footer id="status"><button type="button" class="turn" id="turn-prev">‹</button><span class="where" id="where"></span><button type="button" class="turn" id="turn-next">›</button></footer>
          <div id="textbox" class="pop" hidden>
            <div class="row"><span data-t="size"></span><span class="sizes"><button type="button" class="btn" id="size-down">−</button><output id="size-out"></output><button type="button" class="btn" id="size-up">+</button></span></div>
            <div class="row"><span data-t="font"></span><span class="segmented" id="seg-font"><label><input type="radio" name="font" value="serif"><span data-t="serifShort"></span></label><label><input type="radio" name="font" value="sans"><span data-t="sansShort"></span></label></span></div>
            <div class="row"><span data-t="page"></span><span class="segmented" id="seg-page"><label><input type="radio" name="page" value="theme"><span data-t="theme"></span></label><label><input type="radio" name="page" value="light"><span data-t="light"></span></label><label><input type="radio" name="page" value="dark"><span data-t="dark"></span></label></span></div>
            <div class="row"><span data-t="reading"></span><span class="segmented" id="seg-flow"><label><input type="radio" name="flow" value="paged"><span data-t="pagesShort"></span></label><label><input type="radio" name="flow" value="scrolled"><span data-t="scrollShort"></span></label></span></div>
          </div>
          <div id="zoom" aria-live="polite"></div>
          <div id="mark-pop" hidden><button type="button" id="mark-do"></button></div>
          <div id="note" class="pop" hidden><div class="note-head"><strong id="note-title"></strong><button type="button" class="toc-close" id="note-close">×</button></div><div class="note-body" id="note-body"></div><div class="note-actions" id="note-actions"></div></div>
        </div>
      </section>

      <div id="loading" hidden><div class="spinner"></div><span id="loading-text"></span></div>
    </div>
  ]]></body>

  <script><![CDATA[(() => {
    'use strict';

    const t = (key, params) => gleam.t(key, params);
    const $ = (id) => document.getElementById(id);
    const NS = { svg: 'http://www.w3.org/2000/svg', xlink: 'http://www.w3.org/1999/xlink', ops: 'http://www.idpf.org/2007/ops', math: 'http://www.w3.org/1998/Math/MathML' };
    const utf8 = new TextDecoder('utf-8');
    const SIZES = [80, 90, 100, 110, 120, 135, 150, 175, 200];
    const MAX_BOOKS = 40;
    const FONTS = {
      serif: "Georgia, 'Iowan Old Style', 'Palatino Linotype', Palatino, 'Book Antiqua', 'Times New Roman', serif",
      sans: "-apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif",
    };
    const fail = (key, params) => Object.assign(new Error(key), { key, params });
    const sleep = (ms) => new Promise((ok) => setTimeout(ok, ms));
    const words = (s) => String(s || '').replace(/\s+/g, ' ').trim();

    // ── What is kept: the reader's choices and, for each book, where it is ─────────────────────────────────────
    let data = { prefs: {}, books: [] };
    const prefs = { size: 100, font: 'serif', page: 'theme', flow: 'paged', toc: false };
    let prefsChanged = false;

    // ── The zip: the central directory at the end, then each file where its local header says ─────────────────
    async function inflate(bytes) {
      const stream = new Blob([bytes]).stream().pipeThrough(new DecompressionStream('deflate-raw'));
      return new Uint8Array(await new Response(stream).arrayBuffer());
    }

    function readZip(buffer) {
      const u8 = new Uint8Array(buffer);
      const dv = new DataView(buffer);
      const u16 = (o) => dv.getUint16(o, true);
      const u32 = (o) => dv.getUint32(o, true);
      const u64 = (o) => Number(dv.getBigUint64(o, true));
      if (u8.length < 22) throw fail('notEpub');
      let end = -1;
      for (let i = u8.length - 22; i >= Math.max(0, u8.length - 65557); i--) if (u32(i) === 0x06054b50) { end = i; break; }
      if (end < 0) throw fail('notEpub');
      let count = u16(end + 10);
      let at = u32(end + 16);
      if ((at === 0xffffffff || count === 0xffff) && end >= 20 && u32(end - 20) === 0x07064b50) { // zip64
        const z = u64(end - 12);
        if (z + 56 <= u8.length && u32(z) === 0x06064b50) { count = u64(z + 32); at = u64(z + 48); }
      }
      const entries = new Map();
      const lower = new Map();
      for (let i = 0; i < count && at + 46 <= u8.length && u32(at) === 0x02014b50; i++) {
        const nameLength = u16(at + 28);
        const extraLength = u16(at + 30);
        let csize = u32(at + 20);
        let size = u32(at + 24);
        let offset = u32(at + 42);
        if (csize === 0xffffffff || size === 0xffffffff || offset === 0xffffffff) {
          for (let x = at + 46 + nameLength, stop = x + extraLength; x + 4 <= stop;) {
            const id = u16(x);
            const length = u16(x + 2);
            let y = x + 4;
            if (id === 1) {
              if (size === 0xffffffff) { size = u64(y); y += 8; }
              if (csize === 0xffffffff) { csize = u64(y); y += 8; }
              if (offset === 0xffffffff) offset = u64(y);
            }
            x += 4 + length;
          }
        }
        const entry = { flags: u16(at + 8), method: u16(at + 10), csize, size, offset };
        const name = utf8.decode(u8.subarray(at + 46, at + 46 + nameLength));
        entries.set(name, entry);
        lower.set(name.toLowerCase(), entry);
        at += 46 + nameLength + extraLength + u16(at + 32);
      }
      const find = (name) => entries.get(name) || lower.get(String(name).toLowerCase()) || null;
      const bytes = async (name) => {
        const e = find(name);
        if (!e) throw fail('broken', { name });
        if (e.flags & 1) throw fail('drm');
        if (e.offset + 30 > u8.length || u32(e.offset) !== 0x04034b50) throw fail('broken', { name });
        const start = e.offset + 30 + u16(e.offset + 26) + u16(e.offset + 28);
        const raw = u8.subarray(start, start + e.csize);
        if (e.method === 0) return raw.slice();
        if (e.method !== 8) throw fail('broken', { name });
        try { return await inflate(raw); } catch { throw fail('broken', { name }); }
      };
      return { has: (name) => !!find(name), size: (name) => find(name)?.size || 0, bytes, text: async (name) => utf8.decode(await bytes(name)) };
    }

    // ── Paths inside the book: relative to the file that names them, %-escaped as in an address ───────────────
    const unescape = (s) => { try { return decodeURIComponent(s); } catch { return s; } };
    const external = (href) => /^[a-z][a-z0-9+.-]*:/i.test(href);
    function resolve(base, href) {
      const hash = href.indexOf('#');
      const file = hash < 0 ? href : href.slice(0, hash);
      const frag = hash < 0 ? '' : unescape(href.slice(hash + 1));
      if (!file) return { path: base, frag };
      const parts = file.startsWith('/') ? [] : base.split('/').slice(0, -1);
      for (const seg of unescape(file.split('?')[0]).split('/')) {
        if (seg === '..') parts.pop();
        else if (seg && seg !== '.') parts.push(seg);
      }
      return { path: parts.join('/'), frag };
    }

    // ── XML and pages ─────────────────────────────────────────────────────────────────────────────────────────
    const parseXml = (text) => {
      const doc = new DOMParser().parseFromString(text, 'application/xml');
      return doc.getElementsByTagName('parsererror').length ? null : doc;
    };
    // a chapter is XHTML; one that isn't well formed (an entity of HTML, a tag left open) is read as HTML
    const parsePage = (text) => parseXml(text) || new DOMParser().parseFromString(text, 'text/html');
    const all = (node, name) => [...node.getElementsByTagNameNS('*', name)];
    const one = (node, name) => node.getElementsByTagNameNS('*', name)[0] || null;
    const kids = (node, ...names) => [...node.children].filter((c) => names.includes(c.localName));
    const epubType = (el) => (el.getAttributeNS?.(NS.ops, 'type') || el.getAttribute?.('epub:type') || '');

    // ── The book: its package (metadata, manifest, spine), its contents ───────────────────────────────────────
    async function readBook(buffer) {
      const zip = readZip(buffer);
      if (!zip.has('META-INF/container.xml')) throw fail('notEpub');
      if (zip.has('META-INF/encryption.xml')) {
        // fonts hidden by the publisher are fine (the book's fonts are not used); anything else encrypted is DRM
        const enc = parseXml(await zip.text('META-INF/encryption.xml'));
        const fonts = /idpf\.org\/2008\/embedding|ns\.adobe\.com\/pdf\/enc#RC/;
        if (enc && all(enc, 'EncryptedData').some((d) => !fonts.test(one(d, 'EncryptionMethod')?.getAttribute('Algorithm') || ''))) throw fail('drm');
      }
      const container = parseXml(await zip.text('META-INF/container.xml'));
      const opfPath = container && one(container, 'rootfile')?.getAttribute('full-path');
      if (!opfPath || !zip.has(opfPath)) throw fail('notEpub');
      const opf = parseXml(await zip.text(opfPath));
      if (!opf) throw fail('broken', { name: opfPath });
      const pkg = opf.documentElement;
      const items = new Map();
      for (const it of all(opf, 'item')) {
        items.set(it.getAttribute('id'), { path: resolve(opfPath, it.getAttribute('href') || '').path, type: it.getAttribute('media-type') || '', props: it.getAttribute('properties') || '' });
      }
      const spineEl = one(opf, 'spine');
      const spine = all(opf, 'itemref')
        .map((r) => items.get(r.getAttribute('idref')))
        .filter((it) => it && zip.has(it.path) && (!it.type || /html|xml/.test(it.type)))
        .map((it) => ({ path: it.path, size: Math.max(1, zip.size(it.path)) }));
      if (!spine.length) throw fail('notEpub');

      const meta = one(opf, 'metadata') || pkg;
      const metas = all(meta, 'meta');
      const titles = all(meta, 'title');
      const main = titles.find((el) => el.id && metas.some((m) => m.getAttribute('refines') === '#' + el.id && m.getAttribute('property') === 'title-type' && words(m.textContent) === 'main'));
      const title = words((main || titles[0])?.textContent);
      const authors = all(meta, 'creator').map((c) => words(c.textContent)).filter(Boolean);
      const ids = all(meta, 'identifier');
      const uid = pkg.getAttribute('unique-identifier');
      const identifier = words((ids.find((i) => i.getAttribute('id') === uid) || ids[0])?.textContent);
      const list = [...items.values()];
      let cover = list.find((it) => /\bcover-image\b/.test(it.props))?.path;
      if (!cover) {
        const named = metas.find((m) => m.getAttribute('name') === 'cover');
        const it = named && items.get(named.getAttribute('content'));
        if (it && /^image\//.test(it.type)) cover = it.path;
      }
      if (!cover) cover = list.find((it) => /^image\//.test(it.type) && /cover/i.test(it.path))?.path;

      let toc = [];
      const nav = list.find((it) => /\bnav\b/.test(it.props));
      if (nav && zip.has(nav.path)) toc = navContents(parsePage(await zip.text(nav.path)), nav.path);
      if (!toc.length) {
        const ncx = items.get(spineEl?.getAttribute('toc')) || list.find((it) => it.type === 'application/x-dtbncx+xml');
        if (ncx && zip.has(ncx.path)) {
          const doc = parseXml(await zip.text(ncx.path));
          if (doc) toc = ncxContents(doc, ncx.path);
        }
      }
      let total = 0;
      const before = spine.map((s) => { const b = total; total += s.size; return b; });
      return {
        zip, title, authors, identifier, cover, spine, toc, before, total,
        types: new Map(list.map((it) => [it.path, it.type])),
        urls: new Map(), css: new Map(), docs: new Map(),
      };
    }

    function navContents(doc, base) {
      const navs = all(doc, 'nav');
      const nav = navs.find((n) => /\btoc\b/.test(epubType(n))) || navs[0];
      const out = [];
      const walk = (list, depth) => {
        for (const li of kids(list, 'li')) {
          const a = kids(li, 'a', 'span')[0];
          const href = a?.getAttribute('href');
          if (a && words(a.textContent)) out.push({ label: words(a.textContent), depth, ...(href ? resolve(base, href) : { path: null, frag: '' }) });
          const sub = kids(li, 'ol', 'ul')[0];
          if (sub) walk(sub, depth + 1);
        }
      };
      const top = nav && (kids(nav, 'ol', 'ul')[0] || one(nav, 'ol'));
      if (top) walk(top, 0);
      return out;
    }

    function ncxContents(doc, base) {
      const out = [];
      const walk = (parent, depth) => {
        for (const point of kids(parent, 'navPoint')) {
          const label = words(one(kids(point, 'navLabel')[0] || point, 'text')?.textContent);
          const src = kids(point, 'content')[0]?.getAttribute('src');
          if (label) out.push({ label, depth, ...(src ? resolve(base, src) : { path: null, frag: '' }) });
          walk(point, depth + 1);
        }
      };
      const map = one(doc, 'navMap');
      if (map) walk(map, 0);
      return out;
    }

    // ── Cleaning a chapter: a list of what may pass, everything else left out ─────────────────────────────────
    const HTML_TAGS = new Set(('a abbr address article aside b bdi bdo big blockquote br caption center cite code col colgroup dd del details dfn div dl dt em '
      + 'figcaption figure footer h1 h2 h3 h4 h5 h6 header hgroup hr i img ins kbd li main mark nav ol p pre q rp rt rtc ruby s samp section small span strong '
      + 'sub summary sup table tbody td tfoot th thead tr tt u ul var wbr').split(' '));
    const SKIP = new Set(('script style link meta title base head iframe frame frameset object embed applet form input button select textarea option optgroup '
      + 'datalist output audio video source track canvas template noscript dialog portal slot').split(' '));
    const ATTRS = new Set('id class title lang dir alt width height colspan rowspan span start reversed value type align valign headers scope abbr datetime'.split(' '));
    const SVG_TAGS = new Set('svg g image rect circle ellipse line polyline polygon path text tspan defs lineargradient radialgradient stop clippath mask pattern use symbol title desc'.split(' '));
    const SVG_ATTRS = new Set(('viewbox width height preserveaspectratio x y x1 y1 x2 y2 cx cy r rx ry fx fy dx dy points d fill stroke stroke-width stroke-linecap stroke-linejoin '
      + 'stroke-dasharray transform opacity fill-opacity stroke-opacity fill-rule clip-rule font-size font-family font-weight font-style text-anchor dominant-baseline '
      + 'offset stop-color stop-opacity gradientunits gradienttransform spreadmethod clip-path mask patternunits patterncontentunits version').split(' '));
    const MATH_TAGS = new Set(('math mi mn mo ms mtext mspace mrow mfrac msqrt mroot mstyle merror mpadded mphantom menclose msub msup msubsup munder mover '
      + 'munderover mmultiscripts mprescripts none mtable mtr mtd semantics').split(' '));
    const MATH_ATTRS = new Set('display mathvariant displaystyle scriptlevel stretchy fence separator lspace rspace accent accentunder columnalign rowalign linethickness notation width height depth'.split(' '));

    // the book's style, without what would fight the reader's choices: colours, backgrounds, fonts (but monospace),
    // fixed positions, columns, page breaks, anything fetched (url())
    const DROP_PROP = /^(color|background|background-.*|-webkit-text-fill-color|-webkit-text-stroke.*|text-shadow|caret-color|columns?|column-.*|-webkit-column-.*|page-break-.*|break-before|break-after|cursor|pointer-events|user-select|-webkit-user-select|content-visibility|transition.*|animation.*)$/;
    const BODY_PROP = /^(width|height|min-height|max-height|min-width|max-width|position|overflow.*|margin.*|padding.*|font-size|line-height)$/;
    function declarations(style, isBody) {
      const out = [];
      for (let i = 0; i < style.length; i++) {
        const prop = style[i];
        let value = style.getPropertyValue(prop);
        if (DROP_PROP.test(prop) || /url\(|\d(vh|vw|vmin|vmax|dvh|svh|lvh)\b/i.test(value)) continue;
        if (isBody && BODY_PROP.test(prop)) continue;
        if (prop === 'font-family' && !/mono|courier|consolas|menlo/i.test(value)) continue;
        if (prop === 'position' && /fixed|sticky/.test(value)) continue;
        if (prop === 'line-height' && /px|pt/.test(value)) continue;
        if (prop === 'font-size') value = value.replace(/(-?[\d.]+)(px|pt|rem)\b/g, (m, n, unit) => +(Number(n) / (unit === 'pt' ? 12 : unit === 'px' ? 16 : 1)).toFixed(3) + 'em');
        out.push(prop + ':' + value + (style.getPropertyPriority(prop) ? '!important' : ''));
      }
      return out.join(';');
    }
    const scratch = document.createElement('div');
    const cleanStyle = (text) => { scratch.removeAttribute('style'); scratch.style.cssText = text; return declarations(scratch.style, false); };

    const ROOT_SEL = /(^|[\s>+~,(])(html|body|:root)(?=$|[\s>+~,.:#[)])/gi;
    function cleanRules(list) {
      let out = '';
      for (const rule of list) {
        if (rule.type === 1) { // a style rule: html and body are the wrappers of the chapter
          const isBody = /(^|[\s>+~,(])(html|body|:root)(?=$|[\s>+~,.:#[)])/i.test(rule.selectorText);
          const decl = declarations(rule.style, isBody);
          if (decl) out += rule.selectorText.replace(ROOT_SEL, (m, before, which) => before + (which.toLowerCase() === 'body' ? '.bk-body' : '.bk-html')) + '{' + decl + '}\n';
        } else if (rule.type === 4) {
          const inner = cleanRules(rule.cssRules);
          if (inner) out += '@media ' + rule.media.mediaText + '{' + inner + '}\n';
        } else if (rule.type === 12) {
          const inner = cleanRules(rule.cssRules);
          if (inner) out += '@supports ' + rule.conditionText + '{' + inner + '}\n';
        } // @font-face, @import, @page, @keyframes: left out
      }
      return out;
    }
    function cleanCss(text) {
      const sheet = new CSSStyleSheet();
      try {
        sheet.replaceSync(String(text)
          .replace(/@import[^;]*;/gi, '')
          .replace(/@namespace[^;]*;/gi, '')
          .replace(/\[\s*epub\s*(\\:|\|)\s*type/gi, '[data-epub-type')
          .replace(/:(link|visited)\b/g, '[data-href]'));
      } catch {
        return '';
      }
      return cleanRules(sheet.cssRules);
    }
    async function bookCss(path) {
      if (!B.css.has(path)) B.css.set(path, B.zip.text(path).then(cleanCss).catch(() => ''));
      return B.css.get(path);
    }

    const MIME = { jpg: 'image/jpeg', jpeg: 'image/jpeg', png: 'image/png', gif: 'image/gif', svg: 'image/svg+xml', webp: 'image/webp', avif: 'image/avif', bmp: 'image/bmp' };
    function blobUrl(path) {
      if (!B.urls.has(path)) {
        B.urls.set(path, B.zip.bytes(path).then((bytes) => {
          const type = B.types.get(path) || MIME[path.split('.').pop().toLowerCase()] || 'application/octet-stream';
          return URL.createObjectURL(new Blob([bytes], { type }));
        }));
      }
      return B.urls.get(path);
    }

    /** a node of the book → a node of ours (or null): only what is listed passes, pictures wait in ctx.images */
    function build(src, base, ctx) {
      if (src.nodeType === 3 || src.nodeType === 4) return document.createTextNode(src.data);
      if (src.nodeType !== 1) return null;
      const name = src.localName.toLowerCase();
      if (SKIP.has(name)) return null;
      const ns = src.namespaceURI;
      let el;
      if (ns === NS.svg) {
        if (!SVG_TAGS.has(name)) return name === 'a' || name === 'switch' ? unwrap(src, base, ctx) : null;
        el = document.createElementNS(NS.svg, src.localName);
        for (const a of src.attributes) {
          const n = a.localName.toLowerCase();
          if (n === 'href' && (name === 'image' || name === 'use')) {
            if (name === 'use') { if (a.value.startsWith('#')) el.setAttribute('href', a.value); }
            else if (!external(a.value)) ctx.images.push([el, resolve(base, a.value).path, 'href']);
          } else if (n === 'style') { const s = cleanStyle(a.value); if (s) el.setAttribute('style', s); }
          else if (n === 'id' || n === 'class' || (SVG_ATTRS.has(n) && !a.name.includes(':'))) el.setAttribute(a.localName, a.value);
        }
      } else if (ns === NS.math) {
        if (!MATH_TAGS.has(name)) return unwrap(src, base, ctx);
        el = document.createElementNS(NS.math, name);
        for (const a of src.attributes) if (MATH_ATTRS.has(a.localName) || a.localName === 'class' || a.localName === 'id') el.setAttribute(a.localName, a.value);
      } else {
        if (!HTML_TAGS.has(name)) return unwrap(src, base, ctx);
        if (name === 'img' && (!src.getAttribute('src') || external(src.getAttribute('src')))) return null; // only the book's own pictures
        el = document.createElement(name);
        for (const a of src.attributes) {
          const n = a.localName.toLowerCase();
          const full = a.name.toLowerCase();
          if (full === 'epub:type' || (a.namespaceURI === NS.ops && n === 'type')) el.dataset.epubType = a.value;
          else if (n === 'lang') el.setAttribute('lang', a.value);
          else if (n === 'role') el.setAttribute('role', a.value);
          else if (n === 'style') { const s = cleanStyle(a.value); if (s) el.setAttribute('style', s); }
          else if (n === 'href' && name === 'a') el.dataset.href = a.value; // never a real href: nothing can leave the page
          else if (n === 'name' && name === 'a' && !src.getAttribute('id')) el.id = a.value; // old books' anchors
          else if (n === 'src' && name === 'img') ctx.images.push([el, resolve(base, a.value).path, 'src']);
          else if (ATTRS.has(n) && !full.includes(':') && !(n === 'type' && name !== 'ol')) el.setAttribute(n, a.value);
        }
      }
      for (const child of src.childNodes) {
        const node = build(child, base, ctx);
        if (node) el.append(node);
      }
      return el;
    }
    function unwrap(src, base, ctx) {
      const fragment = document.createDocumentFragment();
      for (const child of src.childNodes) { const node = build(child, base, ctx); if (node) fragment.append(node); }
      return fragment;
    }
    async function pictures(ctx) {
      await Promise.all(ctx.images.map(async ([el, path, attr]) => {
        try {
          const url = await blobUrl(path);
          if (attr === 'href') { el.setAttribute('href', url); el.setAttributeNS(NS.xlink, 'xlink:href', url); } else el.src = url;
        } catch {
          el.remove();
        }
      }));
    }

    async function chapterDoc(index) {
      const path = B.spine[index].path;
      if (!B.docs.has(path)) B.docs.set(path, B.zip.text(path).then(parsePage));
      return B.docs.get(path);
    }

    /** chapter index → { root (the cleaned chapter, in .bk-html › .bk-body), css } */
    async function chapter(index) {
      const path = B.spine[index].path;
      const doc = await chapterDoc(index);
      const css = [];
      for (const link of all(doc, 'link')) {
        const href = link.getAttribute('href');
        if (/stylesheet/i.test(link.getAttribute('rel') || '') && href && !external(href)) css.push(await bookCss(resolve(path, href).path));
      }
      for (const style of all(doc, 'style')) css.push(cleanCss(style.textContent));
      const ctx = { images: [] };
      const htmlEl = doc.documentElement;
      const body = one(doc, 'body');
      const root = document.createElement('div');
      root.className = 'bk-html';
      const inner = document.createElement('div');
      inner.className = 'bk-body';
      for (const from of [htmlEl, body]) {
        if (!from || from.localName !== 'html' && from.localName !== 'body') continue;
        const cls = from.getAttribute('class');
        if (cls) (from === body ? inner : root).classList.add(...cls.split(/\s+/).filter(Boolean));
        const lang = from.getAttribute('xml:lang') || from.getAttribute('lang') || from.getAttributeNS?.('http://www.w3.org/XML/1998/namespace', 'lang');
        if (lang) inner.lang = lang;
        if (from.getAttribute('dir')) inner.dir = from.getAttribute('dir');
        if (from === body) {
          if (body.getAttribute('id')) inner.id = body.getAttribute('id');
          if (epubType(body)) inner.dataset.epubType = epubType(body);
        }
      }
      if (body) { for (const child of body.childNodes) { const node = build(child, path, ctx); if (node) inner.append(node); } }
      else { const node = build(htmlEl, path, ctx); if (node) inner.append(node); } // a chapter that is a picture (SVG)
      const end = document.createElement('div');
      end.className = 'bk-end';
      inner.append(end);
      root.append(inner);
      await pictures(ctx);
      return { root, css: css.join('\n') };
    }

    // the reader's own rules, after the book's: they win where both speak
    const BASE_CSS = `
      :host { display: block; }
      .bk-html, .bk-body { margin: 0; padding: 0; background: none; }
      .bk-body { font-family: var(--bk-font); font-size: var(--bk-size); line-height: 1.6; color: var(--bk-fg); overflow-wrap: break-word; hyphens: auto; orphans: 2; widows: 2; }
      .bk-body a[data-href] { color: var(--bk-link); cursor: pointer; text-decoration: underline; text-decoration-thickness: from-font; text-underline-offset: .15em; }
      .bk-body a[data-href]:is([data-epub-type~="noteref"], [role="doc-noteref"]) { text-decoration: none; }
      .bk-body :is(img, svg, video, table, pre, figure, div) { max-width: 100%; }
      .bk-body :is(img, svg) { height: auto; }
      .bk-body pre { white-space: pre-wrap; }
      .bk-body hr { border: 0; border-top: 1px solid currentColor; opacity: .25; }
      .bk-body table { border-collapse: collapse; }
      :host(.paged) .bk-body :is(img, svg) { max-height: var(--page-h); object-fit: contain; break-inside: avoid; }
      :host(.paged) .bk-body :is(figure, h1, h2, h3, h4) { break-inside: avoid; }
      :host(.paged) .bk-body :is(h1, h2, h3, h4, h5, h6) { break-after: avoid; }
      .bk-end { height: 0; margin: 0; padding: 0; break-before: avoid; }
      .bk-flash { animation: flash 1.6s ease-out; border-radius: 3px; }
      .bk-body mark.bk-mark { color: inherit; background: var(--bk-mark); border-radius: 2px; cursor: pointer; -webkit-box-decoration-break: clone; box-decoration-break: clone; }
      @keyframes flash { from { background: color-mix(in srgb, var(--bk-link) 30%, transparent); } }
    `;

    // ── The page on screen ──────────────────────────────────────────────────────────────────────────────────
    const view = $('view');
    const clip = $('clip');
    const host = $('page');
    const shadow = host.attachShadow({ mode: 'open' });
    let B = null;     // the open book (readBook()), with .rec (what is kept of it) and .file
    let current = { index: 0, page: 0, pages: 1 };
    let L = { step: 1 }; // the layout of the pages: the width of one turn of page
    let loadToken = 0;

    const fontPx = () => Math.round((innerWidth < 600 ? 17 : 18) * prefs.size / 100);

    /** the page is dark now: chosen so, or following a dark theme */
    const darkPage = () => prefs.page === 'dark' || (prefs.page === 'theme' && document.documentElement.dataset.scheme === 'dark');

    function applyPrefs() {
      host.style.setProperty('--bk-size', fontPx() + 'px');
      host.style.setProperty('--bk-font', FONTS[prefs.font] || FONTS.serif);
      $('stage').style.setProperty('--bk-size', fontPx() + 'px');
      $('stage').style.setProperty('--bk-font', FONTS[prefs.font] || FONTS.serif);
      $('stage').dataset.page = prefs.page;
      view.classList.toggle('is-paged', prefs.flow === 'paged');
      view.classList.toggle('is-scrolled', prefs.flow !== 'paged');
      host.classList.toggle('paged', prefs.flow === 'paged');
      $('size-out').textContent = prefs.size + '%';
      for (const [name, value] of [['font', prefs.font], ['page', prefs.page], ['flow', prefs.flow]]) {
        for (const input of document.querySelectorAll(`input[name="${name}"]`)) input.checked = input.value === value;
      }
      gleam.ui.state('serif', { checked: prefs.font === 'serif' });
      gleam.ui.state('sans', { checked: prefs.font === 'sans' });
      gleam.ui.state('page-theme', { checked: prefs.page === 'theme' });
      gleam.ui.state('page-light', { checked: prefs.page === 'light' });
      gleam.ui.state('page-dark', { checked: prefs.page === 'dark' });
      gleam.ui.state('night', { checked: darkPage() });
      gleam.ui.state('flow-paged', { checked: prefs.flow === 'paged' });
      gleam.ui.state('flow-scrolled', { checked: prefs.flow !== 'paged' });
      gleam.ui.state('bigger', { disabled: prefs.size >= SIZES[SIZES.length - 1] });
      gleam.ui.state('smaller', { disabled: prefs.size <= SIZES[0] });
    }

    /** sizes the page: columns as wide as a page (two side by side when the window has room), turned with a translation */
    function measure() {
      const A = view.clientWidth;
      const H = view.clientHeight;
      if (prefs.flow !== 'paged') {
        Object.assign(clip.style, { left: '', top: '', width: '', height: '' });
        Object.assign(host.style, { width: '', height: '', columnWidth: '', columnGap: '', columnCount: '', transform: '' });
        L = { step: 1 };
        return;
      }
      const fs = fontPx();
      const M = Math.round(Math.max(18, Math.min(56, A * 0.06)));
      const pad = Math.round(Math.max(16, Math.min(36, H * 0.045)));
      const G = 2 * M;
      const k = A - 2 * M >= 2 * fs * 25 + G ? 2 : 1;
      const V = Math.max(120, Math.min(A - 2 * M, k * fs * 34 + (k - 1) * G));
      const h = Math.max(120, H - 2 * pad);
      Object.assign(clip.style, { left: Math.round((A - V) / 2) + 'px', top: pad + 'px', width: V + 'px', height: h + 'px' });
      Object.assign(host.style, { width: V + 'px', height: h + 'px', columnCount: String(k), columnWidth: Math.floor((V - (k - 1) * G) / k) + 'px', columnGap: G + 'px', columnFill: 'auto' });
      host.style.setProperty('--page-h', (h - 4) + 'px');
      L = { step: V + G };
    }

    const offsetX = (el) => el.getBoundingClientRect().left - host.getBoundingClientRect().left;
    const offsetY = (el) => el.getBoundingClientRect().top - host.getBoundingClientRect().top;
    function countPages() {
      const end = shadow.querySelector('.bk-end');
      current.pages = prefs.flow === 'paged' && end ? Math.max(1, Math.floor((offsetX(end) + 2) / L.step) + 1) : 1;
    }
    const pageOf = (el) => Math.max(0, Math.min(current.pages - 1, Math.floor((offsetX(el) + 2) / L.step)));

    function setPage(page) {
      if (current.page !== page) hidePop();
      current.page = Math.max(0, Math.min(current.pages - 1, page));
      host.style.transform = `translateX(${-current.page * L.step}px)`;
      after();
    }
    /** where the reader is in the chapter, 0 to 1 */
    function fraction() {
      if (prefs.flow === 'paged') return current.pages > 1 ? current.page / current.pages : 0;
      const room = clip.scrollHeight;
      return room > 0 ? clip.scrollTop / room : 0;
    }
    function setFraction(f) {
      if (prefs.flow === 'paged') setPage(Math.floor(f * current.pages + 1e-6));
      else { clip.scrollTop = f * clip.scrollHeight; after(); }
    }
    function goToElement(el) {
      if (prefs.flow === 'paged') setPage(pageOf(el));
      else { clip.scrollTop = Math.max(0, offsetY(el) + host.offsetTop - 16); after(); }
      el.classList.add('bk-flash');
      setTimeout(() => el.classList.remove('bk-flash'), 1700);
    }
    /** the first thing on the page now: kept in sight when the page is laid out again (size, font, window) */
    function anchor() {
      if (!B) return null;
      const els = shadow.querySelectorAll('.bk-body *');
      if (prefs.flow === 'paged') {
        const from = current.page * L.step - 2;
        for (const el of els) { const x = offsetX(el); if (x >= from && el.getClientRects().length) return el; }
      } else {
        const top = clip.scrollTop - host.offsetTop;
        for (const el of els) { if (offsetY(el) >= top - 2 && el.getClientRects().length) return el; }
      }
      return null;
    }
    async function settle() {
      const imgs = [...shadow.querySelectorAll('img')];
      await Promise.race([Promise.all(imgs.map((img) => img.decode().catch(() => {}))), sleep(1500)]);
      await new Promise((ok) => requestAnimationFrame(() => requestAnimationFrame(ok)));
    }
    async function relayout() {
      if (!B || $('reader').hidden) return;
      const keep = anchor();
      const f = fraction();
      applyPrefs();
      measure();
      await new Promise((ok) => requestAnimationFrame(ok));
      countPages();
      if (keep) {
        if (prefs.flow === 'paged') setPage(pageOf(keep));
        else { clip.scrollTop = Math.max(0, offsetY(keep) + host.offsetTop); after(); }
      } else setFraction(f);
    }

    /** shows chapter `index`: at its first page, its last ({ page: 'last' }), a fraction ({ frac }) or an element ({ id }) */
    async function show(index, where = {}) {
      if (!B) return;
      const token = ++loadToken;
      index = Math.max(0, Math.min(B.spine.length - 1, index));
      let built;
      try {
        built = await chapter(index);
      } catch (error) {
        if (token === loadToken) gleam.ui.toast(error.key ? t(error.key, error.params) : t('noRead', { error: error.message }));
        return;
      }
      if (token !== loadToken) return;
      const style = document.createElement('style');
      style.textContent = built.css;
      const base = document.createElement('style');
      base.textContent = BASE_CSS;
      host.style.transform = '';
      clip.scrollTop = 0;
      shadow.replaceChildren(style, base, built.root);
      current = { index, page: 0, pages: 1 };
      paintMarks();
      applyPrefs();
      measure();
      await settle();
      if (token !== loadToken) return;
      countPages();
      const target = where.mark ? shadow.querySelector(`mark[data-mark="${where.mark}"]`) : where.id ? shadow.getElementById(where.id) : null;
      if (target) goToElement(target);
      else if (where.page === 'last') { if (prefs.flow === 'paged') setPage(current.pages - 1); else { clip.scrollTop = clip.scrollHeight; after(); } }
      else if (where.frac) setFraction(where.frac);
      else setPage(0);
      if (prefs.flow !== 'paged') clip.focus({ preventScroll: true });
    }

    async function next() {
      if (!B) return;
      if (prefs.flow === 'paged' && current.page < current.pages - 1) return setPage(current.page + 1);
      if (current.index < B.spine.length - 1) return show(current.index + 1);
      gleam.ui.toast(t('theEnd'));
    }
    async function prev() {
      if (!B) return;
      if (prefs.flow === 'paged' && current.page > 0) return setPage(current.page - 1);
      if (current.index > 0) return show(current.index - 1, { page: 'last' });
    }

    // ── The contents and the line under the page ──────────────────────────────────────────────────────────
    /** the entry of the contents for the place on screen: the last one of this chapter whose anchor is at or before it */
    function here() {
      if (!B) return null;
      const path = B.spine[current.index].path;
      const mine = B.toc.filter((e) => e.path === path);
      let found = mine[0] || null;
      for (const e of mine) {
        if (!e.frag) continue;
        const el = shadow.getElementById(e.frag);
        if (!el) continue;
        const before = prefs.flow === 'paged' ? pageOf(el) <= current.page : offsetY(el) + host.offsetTop <= clip.scrollTop + 40;
        if (before) found = e;
      }
      if (found) return found;
      for (let i = current.index - 1; i >= 0; i--) { // a chapter without an entry: the one of the chapters before it
        const e = [...B.toc].reverse().find((x) => x.path === B.spine[i].path);
        if (e) return e;
      }
      return null;
    }
    function percent() {
      const s = B.spine[current.index];
      const within = prefs.flow === 'paged' ? (current.page + 1) / current.pages : Math.min(1, (clip.scrollTop + clip.clientHeight) / Math.max(1, clip.scrollHeight));
      return Math.max(0, Math.min(100, Math.round((B.before[current.index] + within * s.size) / B.total * 100)));
    }
    function after() {
      if (!B) return;
      const entry = here();
      const where = $('where');
      where.replaceChildren();
      const label = document.createElement('b');
      label.textContent = entry?.label || B.title || t('untitled');
      where.append(label);
      const pct = percent();
      where.append(' · ' + (prefs.flow === 'paged' ? t('pageOf', { page: current.page + 1, pages: current.pages }) + ' · ' : '') + pct + '%');
      const first = current.index === 0 && (prefs.flow !== 'paged' || current.page === 0);
      const last = current.index === B.spine.length - 1 && (prefs.flow !== 'paged' || current.page === current.pages - 1);
      $('turn-prev').disabled = prefs.flow === 'paged' ? first : current.index === 0;
      $('turn-next').disabled = prefs.flow === 'paged' ? last : current.index === B.spine.length - 1;
      $('turn-prev').title = t(prefs.flow === 'paged' ? 'prevPage' : 'prevChapter');
      $('turn-next').title = t(prefs.flow === 'paged' ? 'nextPage' : 'nextChapter');
      $('ch-prev').disabled = current.index === 0;
      $('ch-next').disabled = current.index === B.spine.length - 1;
      for (const b of $('toc-list').querySelectorAll('button')) b.classList.toggle('is-here', b.entry === entry);
      B.rec.spine = current.index;
      B.rec.frac = fraction();
      B.rec.pct = pct;
      remember();
    }

    function drawContents() {
      $('toc-title').textContent = B.title || t('untitled');
      document.querySelector('input[name="side"][value="toc"]').checked = true;
      $('toc-list').hidden = false;
      $('marks-list').hidden = true;
      drawMarks();
      const list = $('toc-list');
      list.replaceChildren();
      if (!B.toc.length) {
        const p = document.createElement('p');
        p.className = 'muted';
        p.textContent = t('noContents');
        list.append(p);
        return;
      }
      for (const entry of B.toc) {
        const b = document.createElement('button');
        b.type = 'button';
        b.textContent = entry.label;
        b.style.paddingInlineStart = (8 + Math.min(entry.depth, 4) * 14) + 'px';
        b.entry = entry;
        b.disabled = !entry.path;
        b.addEventListener('click', () => {
          const index = B.spine.findIndex((s) => s.path === entry.path);
          if (index >= 0) show(index, { id: entry.frag });
          if (innerWidth <= 700) toggleContents(false);
        });
        list.append(b);
      }
    }
    function toggleContents(on = $('toc').hidden) {
      $('toc').hidden = !on;
      if (innerWidth > 700) { prefs.toc = on; prefsChanged = true; remember(); }
      if (on) $('toc-list').querySelector('.is-here')?.scrollIntoView({ block: 'center' });
    }

    // ── Highlights: where they are in the chapter's text (from its start, so no page, size or font changes them),
    //    with a print of the words to find them again if the book changed (and never to mark the wrong ones) ──
    const MAX_MARKS = 2000;
    const bodyEl = () => shadow.querySelector('.bk-body');
    /** a print of a piece of text: 32 bits, the same arithmetic as the search of locate() (rolling) */
    const hashOf = (text) => {
      let h = 0;
      for (let i = 0; i < text.length; i++) h = (Math.imul(h, 31) + text.charCodeAt(i)) | 0;
      return (h >>> 0).toString(36);
    };
    /** where a highlight is in a chapter's text now: at its place, or nearest to it with the same words; -1 if gone */
    function locate(text, m) {
      if (m.s + m.l <= text.length && hashOf(text.slice(m.s, m.s + m.l)) === m.h) return m.s;
      const l = m.l;
      if (!l || l > text.length) return -1;
      const target = parseInt(m.h, 36);
      let pow = 1;
      for (let i = 1; i < l; i++) pow = Math.imul(pow, 31);
      let h = 0;
      for (let i = 0; i < l; i++) h = (Math.imul(h, 31) + text.charCodeAt(i)) | 0;
      let best = -1;
      for (let i = 0; ; i++) {
        if ((h >>> 0) === target && (best < 0 || Math.abs(i - m.s) < Math.abs(best - m.s)) && hashOf(text.slice(i, i + l)) === m.h) best = i;
        if (i + l >= text.length) break;
        h = (Math.imul(h - Math.imul(text.charCodeAt(i), pow), 31) + text.charCodeAt(i + l)) | 0;
      }
      return best;
    }
    function textOffset(node, offset) {
      const r = document.createRange();
      r.setStart(bodyEl(), 0);
      r.setEnd(node, offset);
      return r.toString().length;
    }
    function rangeAt(start, end) {
      const walker = document.createTreeWalker(bodyEl(), NodeFilter.SHOW_TEXT);
      const range = document.createRange();
      let pos = 0;
      let started = false;
      for (let n = walker.nextNode(); n; n = walker.nextNode()) {
        const len = n.data.length;
        if (!started && start < pos + len) { range.setStart(n, start - pos); started = true; }
        if (started && end <= pos + len) { range.setEnd(n, end - pos); return range; }
        pos += len;
      }
      return null;
    }
    /** a highlight drawn: its text wrapped in <mark>, piece by piece (inline, no padding: the pages don't move) */
    function wrap(range, id) {
      const root = range.commonAncestorContainer.nodeType === 3 ? range.commonAncestorContainer.parentNode : range.commonAncestorContainer;
      const walker = document.createTreeWalker(root, NodeFilter.SHOW_TEXT);
      const nodes = [];
      for (let n = walker.nextNode(); n; n = walker.nextNode()) if (range.intersectsNode(n)) nodes.push(n);
      for (let node of nodes) {
        const from = node === range.startContainer ? range.startOffset : 0;
        const to = node === range.endContainer ? range.endOffset : node.data.length;
        if (to <= from || !node.data.slice(from, to).trim()) continue;
        if (to < node.data.length) node.splitText(to);
        if (from > 0) node = node.splitText(from);
        const mark = document.createElement('mark');
        mark.className = 'bk-mark';
        mark.dataset.mark = String(id);
        node.replaceWith(mark);
        mark.append(node);
      }
    }
    function unwrap(id) {
      for (const mark of shadow.querySelectorAll(`mark[data-mark="${id}"]`)) mark.replaceWith(...mark.childNodes);
      bodyEl()?.normalize();
    }
    const marksOf = () => (B.rec.marks ||= []);
    /** the highlights of the chapter on screen, drawn (one found a little further, after a change of the book: kept there) */
    function paintMarks() {
      const body = bodyEl();
      if (!B || !body) return;
      const text = body.textContent;
      for (const m of marksOf().filter((x) => x.c === current.index)) {
        const at = locate(text, m);
        if (at < 0) continue;
        m.s = at;
        const r = rangeAt(at, at + m.l);
        if (r) wrap(r, m.at);
      }
    }

    /** the selection in the book (inside the shadow: each browser hands it over its own way), or null */
    function bookRange() {
      const sel = document.getSelection();
      if (!sel || sel.isCollapsed || !sel.rangeCount) return null;
      let r = null;
      if (sel.getComposedRanges) {
        let rs;
        try { rs = sel.getComposedRanges({ shadowRoots: [shadow] }); } catch { rs = sel.getComposedRanges(shadow); }
        if (rs?.[0] && !rs[0].collapsed) { r = document.createRange(); r.setStart(rs[0].startContainer, rs[0].startOffset); r.setEnd(rs[0].endContainer, rs[0].endOffset); }
      }
      if (!r && shadow.getSelection) { const ss = shadow.getSelection(); if (ss && !ss.isCollapsed && ss.rangeCount) r = ss.getRangeAt(0); }
      if (!r) r = sel.getRangeAt(0);
      const body = bodyEl();
      return body && body.contains(r.startContainer) && body.contains(r.endContainer) && r.toString().trim() ? r : null;
    }
    const pop = $('mark-pop');
    let popFor = null; // { range } for a new one, { id } for one to take away
    function showPop(rect, what) {
      const st = $('stage').getBoundingClientRect();
      popFor = what;
      $('mark-do').textContent = t(what.id ? 'unhighlight' : 'highlight');
      $('mark-do').classList.toggle('is-off', !!what.id);
      pop.hidden = false;
      const above = rect.top - st.top - pop.offsetHeight - 8;
      pop.style.top = Math.max(6, above >= 6 ? above : rect.bottom - st.top + 8) + 'px';
      pop.style.left = Math.min(st.width - pop.offsetWidth / 2 - 6, Math.max(pop.offsetWidth / 2 + 6, rect.left - st.left + rect.width / 2)) + 'px';
    }
    const hidePop = () => { pop.hidden = true; popFor = null; };
    let selTimer = 0;
    document.addEventListener('selectionchange', () => {
      clearTimeout(selTimer);
      selTimer = setTimeout(() => {
        if (!B || $('reader').hidden) return;
        const r = bookRange();
        if (r) showPop(r.getBoundingClientRect(), { range: r });
        else if (popFor?.range) hidePop();
      }, 220);
    });
    function addMark(range) {
      const body = bodyEl();
      if (!body) return;
      let start = textOffset(range.startContainer, range.startOffset);
      let end = textOffset(range.endContainer, range.endOffset);
      const text = body.textContent;
      while (start < end && /\s/.test(text[start])) start++;
      while (end > start && /\s/.test(text[end - 1])) end--;
      if (end <= start) return;
      const marks = marksOf();
      // over others of the same chapter: one highlight from the first start to the last end
      for (const m of marks.filter((x) => x.c === current.index && x.s < end && x.s + x.l > start)) {
        start = Math.min(start, m.s);
        end = Math.max(end, m.s + m.l);
        unwrap(m.at);
        marks.splice(marks.indexOf(m), 1);
      }
      if (marks.length >= MAX_MARKS) { gleam.ui.toast(t('tooManyMarks', { n: MAX_MARKS })); return; }
      const m = { c: current.index, s: start, l: end - start, h: hashOf(text.slice(start, end)), at: Date.now() };
      marks.push(m);
      marks.sort((a, b) => a.c - b.c || a.s - b.s);
      const r = rangeAt(start, end);
      if (r) wrap(r, m.at);
      document.getSelection()?.removeAllRanges();
      drawMarks();
      remember(true);
    }
    function dropMark(id) {
      const marks = marksOf();
      const i = marks.findIndex((m) => m.at === id);
      if (i < 0) return;
      marks.splice(i, 1);
      unwrap(id);
      drawMarks();
      remember(true);
    }
    $('mark-do').addEventListener('pointerdown', (e) => e.preventDefault()); // the selection stays while the button is pressed
    $('mark-do').addEventListener('click', () => {
      const what = popFor;
      hidePop();
      if (what?.range) addMark(bookRange() || what.range);
      else if (what?.id) dropMark(what.id);
    });

    /** a chapter's text as the reader shows it (cleaned): for the list of highlights, without drawing the chapter */
    async function chapterText(index) {
      if (index === current.index && bodyEl()) return bodyEl().textContent;
      B.texts ||= new Map();
      if (!B.texts.has(index)) {
        B.texts.set(index, chapterDoc(index).then((doc) => {
          const body = one(doc, 'body');
          const el = document.createElement('div');
          for (const child of body ? body.childNodes : []) { const node = build(child, B.spine[index].path, { images: [] }); if (node) el.append(node); }
          return el.textContent;
        }).catch(() => ''));
      }
      return B.texts.get(index);
    }
    const labelOf = (index) => {
      const e = B.toc.find((x) => x.path === B.spine[index].path);
      if (e) return e.label;
      for (let i = index - 1; i >= 0; i--) { const p = B.toc.find((x) => x.path === B.spine[i].path); if (p) return p.label; }
      return B.title || t('untitled');
    };
    let marksToken = 0;
    async function drawMarks() {
      const marks = marksOf();
      $('marks-tab').textContent = t('marksTab') + (marks.length ? ' · ' + marks.length : '');
      const list = $('marks-list');
      if (list.hidden) return;
      const token = ++marksToken;
      const items = [];
      for (const m of marks) {
        const text = await chapterText(m.c);
        if (token !== marksToken) return;
        const at = locate(text, m);
        items.push([m, at < 0 ? null : text.slice(at, at + m.l)]);
      }
      list.replaceChildren();
      if (!items.length) {
        const p = document.createElement('p');
        p.className = 'muted';
        p.textContent = t('noMarks');
        list.append(p);
        return;
      }
      for (const [m, words] of items) {
        const b = document.createElement('div');
        b.className = 'mark-item' + (words === null ? ' is-gone' : '');
        b.tabIndex = 0;
        b.setAttribute('role', 'button');
        const where = document.createElement('small');
        where.textContent = labelOf(m.c);
        const q = document.createElement('q');
        const span = document.createElement('span');
        span.textContent = words === null ? t('markGone') : words.length > 240 ? words.slice(0, 240) + '…' : words;
        q.append(span);
        const off = document.createElement('button');
        off.type = 'button';
        off.className = 'mark-off';
        off.textContent = '×';
        off.title = t('removeMark');
        off.setAttribute('aria-label', t('removeMark'));
        off.addEventListener('click', (e) => { e.stopPropagation(); dropMark(m.at); });
        b.append(where, q, off);
        const go = () => { if (words === null) return; show(m.c, { mark: m.at }); if (innerWidth <= 700) toggleContents(false); };
        b.addEventListener('click', go);
        b.addEventListener('keydown', (e) => { if (e.key === 'Enter') go(); });
        list.append(b);
      }
    }
    for (const input of document.querySelectorAll('input[name="side"]')) {
      input.addEventListener('change', () => {
        $('toc-list').hidden = input.value !== 'toc';
        $('marks-list').hidden = input.value !== 'marks';
        if (input.value === 'marks') drawMarks();
      });
    }

    // ── Links and notes ──────────────────────────────────────────────────────────────────────────────────────
    const isNote = (el) => /\b(footnote|endnote|rearnote|note)\b/.test(el.dataset?.epubType || epubType(el)) || /doc-(foot|end)note/.test(el.getAttribute?.('role') || '');
    async function follow(link) {
      const href = link.dataset.href || '';
      if (!href) return;
      if (external(href)) return /^(https?|mailto|ftp):/i.test(href) ? showExternal(href) : undefined; // javascript:, data:…: nothing
      const target = resolve(B.spine[current.index].path, href);
      const index = B.spine.findIndex((s) => s.path === target.path);
      if (index < 0) return;
      const noteRef = /\bnoteref\b/.test(link.dataset.epubType || '') || link.getAttribute('role') === 'doc-noteref';
      if (target.frag && (noteRef || index === current.index)) {
        // a note: shown over the page, without leaving it
        let el = index === current.index ? shadow.getElementById(target.frag) : null;
        if (!el) {
          const doc = await chapterDoc(index);
          const found = doc.getElementById?.(target.frag) || all(doc, '*').find((n) => n.getAttribute('id') === target.frag);
          if (found && (noteRef || isNote(found))) {
            const ctx = { images: [] };
            el = build(found, target.path, ctx);
            await pictures(ctx);
          }
        }
        if (el && (noteRef || isNote(el))) return showNote(el, index, target.frag);
        if (el && index === current.index) return goToElement(el);
      }
      show(index, { id: target.frag });
    }
    function openPop(title) {
      $('textbox').hidden = true;
      $('note-title').textContent = title;
      $('note-body').replaceChildren();
      $('note-actions').replaceChildren();
      $('note').hidden = false;
    }
    function action(label, run, primary) {
      const b = document.createElement('button');
      b.type = 'button';
      b.className = 'btn' + (primary ? ' is-primary' : '');
      b.textContent = label;
      b.addEventListener('click', run);
      $('note-actions').append(b);
    }
    function showNote(el, index, id) {
      openPop(t('note'));
      const copy = el.cloneNode(true);
      copy.removeAttribute('id');
      for (const x of copy.querySelectorAll('[data-epub-type~="backlink"], [role="doc-backlink"]')) x.remove();
      for (const x of copy.querySelectorAll('[id]')) x.removeAttribute('id');
      for (const x of copy.querySelectorAll('a[data-href]')) x.replaceWith(...x.childNodes);
      $('note-body').append(copy);
      action(t('goToNote'), () => { closePop(); show(index, { id }); });
      action(t('close'), closePop, true);
    }
    function showExternal(href) {
      openPop(t('externalTitle'));
      const p = document.createElement('p');
      p.textContent = t('externalText');
      const field = document.createElement('input');
      field.readOnly = true;
      field.value = href;
      field.addEventListener('focus', () => field.select());
      $('note-body').append(p, field);
      action(t('close'), closePop, true);
      setTimeout(() => { field.focus(); field.select(); }, 30);
    }
    const closePop = () => { $('note').hidden = true; };

    // ── Opening a book, and the library ───────────────────────────────────────────────────────────────────
    function loading(on) {
      $('loading').hidden = !on;
      $('loading-text').textContent = t('loading');
    }
    async function thumbnail(path) {
      if (!path) return null;
      try {
        const img = new Image();
        img.src = await blobUrl(path);
        await img.decode();
        const canvas = document.createElement('canvas');
        canvas.width = 96;
        canvas.height = 144;
        const scale = Math.max(96 / img.naturalWidth, 144 / img.naturalHeight);
        const w = img.naturalWidth * scale;
        const h = img.naturalHeight * scale;
        const g = canvas.getContext('2d');
        g.fillStyle = '#fff';
        g.fillRect(0, 0, 96, 144);
        g.drawImage(img, (96 - w) / 2, (144 - h) / 2, w, h);
        const webp = canvas.toDataURL('image/webp', 0.6);
        return webp.startsWith('data:image/webp') ? webp : canvas.toDataURL('image/jpeg', 0.7);
      } catch {
        return null;
      }
    }
    function closeBook() {
      if (!B) return;
      for (const p of B.urls.values()) p.then((u) => URL.revokeObjectURL(u)).catch(() => {});
      B = null;
      shadow.replaceChildren();
    }
    async function openBook(file) {
      if (!file) return;
      closePop();
      loading(true);
      try {
        const buffer = await gleam.files.read(file, 'arrayBuffer');
        const book = await readBook(buffer);
        await save(true); // the place in the book open before, kept now
        closeBook();
        B = book;
        B.file = { id: file.id, name: file.name };
        const key = B.identifier ? 'id:' + B.identifier : 'file:' + file.id;
        const known = data.books.find((b) => b.key === key) || data.books.find((b) => b.file?.id === file.id && b.title === B.title);
        B.rec = known ? { ...known, key } : { key, spine: 0, frac: 0, pct: 0 };
        if (gleam.files.remember) { // a key to open it again from the library, another day (Bluegleam 1.0.0 of December 2026 on)
          try { B.file.key = await gleam.files.remember(file); } catch { /* without: chosen again, as before */ }
        }
        Object.assign(B.rec, {
          title: B.title || file.name.replace(/\.epub$/i, ''), author: B.authors.slice(0, 2).join(', '), file: B.file, at: Date.now(),
          cover: B.rec.cover && B.rec.cover.length < 7000 ? B.rec.cover : await thumbnail(B.cover) || B.rec.cover || null,
        });
        B.title = B.rec.title;
        drawContents();
        showReader();
        await show(Math.min(B.rec.spine || 0, B.spine.length - 1), { frac: B.rec.frac || 0 });
        $('toc-list').querySelector('.is-here')?.scrollIntoView({ block: 'center' });
        remember(true);
      } catch (error) {
        gleam.ui.toast(error.key ? t(error.key, error.params) : t('noRead', { error: error.message }));
        if (!B) showLibrary();
      } finally {
        loading(false);
      }
    }
    /** a book of the library: opened again with its key; chosen in Bluegleam's Open window when it has none or is gone */
    async function resume(book) {
      if (book.file?.key && gleam.files.reopen) {
        let file = null;
        loading(true);
        try {
          file = await gleam.files.reopen(book.file.key);
        } catch {
          gleam.ui.toast(t('gone', { name: book.file.name || book.title || '' }));
        } finally {
          loading(false);
        }
        if (file) return openBook(file);
      }
      return choose();
    }
    async function choose() {
      try {
        const file = await gleam.files.open({ types: ['.epub', 'application/epub+zip'] });
        if (file) await openBook(file);
      } catch (error) {
        if (error.code !== 'busy') gleam.ui.toast(error.message);
      }
    }

    const READER_ONLY = ['contents', 'text', 'bigger', 'smaller', 'night']; // in ☰ and in the bar, while a book is open

    function showReader() {
      $('library').hidden = true;
      $('reader').hidden = false;
      $('toc').hidden = !(prefs.toc && innerWidth > 700);
      gleam.ui.title(B.title || t('untitled'));
      for (const a of READER_ONLY) gleam.ui.state(a, { hidden: false });
      applyPrefs();
    }
    function showLibrary() {
      save(true);
      closePop();
      $('textbox').hidden = true;
      $('reader').hidden = true;
      $('library').hidden = false;
      gleam.ui.title('');
      for (const a of READER_ONLY) gleam.ui.state(a, { hidden: true });
      drawLibrary();
    }

    const blankCover = (title) => {
      let h = 0;
      for (const c of title) h = (h * 31 + c.codePointAt(0)) % 360;
      return `linear-gradient(160deg, hsl(${h} 45% 52%), hsl(${(h + 30) % 360} 50% 34%))`;
    };
    const day = (ms) => new Intl.DateTimeFormat(gleam.lang, { day: 'numeric', month: 'short', year: new Date(ms).getFullYear() === new Date().getFullYear() ? undefined : 'numeric' }).format(ms);
    function drawLibrary() {
      const books = data.books || [];
      $('lib-hint').hidden = !books.length;
      $('shelf').hidden = !books.length;
      $('lib-empty').hidden = !!books.length;
      $('lib-open').hidden = !books.length;
      const shelf = $('shelf');
      shelf.replaceChildren();
      for (const book of books) {
        const li = document.createElement('li');
        li.className = 'shelf-item' + (B && B.rec.key === book.key ? ' is-open' : '');
        const open = document.createElement('button');
        open.type = 'button';
        open.className = 'shelf-open';
        const cover = document.createElement('span');
        cover.className = 'cover';
        if (book.cover) { const img = document.createElement('img'); img.src = book.cover; img.alt = ''; cover.append(img); }
        else { cover.classList.add('is-blank'); cover.style.background = blankCover(book.title || '?'); const name = document.createElement('span'); name.textContent = book.title || ''; cover.append(name); }
        const meta = document.createElement('span');
        meta.className = 'shelf-meta';
        const title = document.createElement('span');
        title.className = 'shelf-title';
        title.textContent = book.title || t('untitled');
        const author = document.createElement('span');
        author.className = 'shelf-author';
        author.textContent = book.author || '';
        const bar = document.createElement('span');
        bar.className = 'shelf-bar';
        const fill = document.createElement('span');
        fill.style.width = (book.pct || 0) + '%';
        bar.append(fill);
        const state = document.createElement('span');
        state.className = 'shelf-state';
        const done = B && B.rec.key === book.key ? t('backTo') + ' · ' + (B.rec.pct || 0) + '%' : book.pct >= 100 ? t('finished') : book.pct > 0 ? t('readPct', { n: book.pct }) : t('justOpened');
        state.textContent = done + (book.at ? ' · ' + day(book.at) : '');
        meta.append(title, author, bar, state);
        open.append(cover, meta);
        open.title = book.file?.name || '';
        // the open book comes back at once; another one is given again by the user (the app keeps no file)
        open.addEventListener('click', () => (B && B.rec.key === book.key ? (showReader(), relayout()) : resume(book)));
        const forget = document.createElement('button');
        forget.type = 'button';
        forget.className = 'shelf-forget';
        forget.textContent = '×';
        forget.title = t('forget');
        forget.setAttribute('aria-label', t('forget'));
        forget.addEventListener('click', () => { data.books = data.books.filter((b) => b.key !== book.key); persist({ drop: book.key }); drawLibrary(); });
        li.append(open, forget);
        shelf.append(li);
      }
    }

    // ── Keeping: one request, soon after a turn of page (a window closed right after loses little). What other
    //    windows save comes in with gleam.on('data'), so each window writes over the others only its own book ──
    let timer = 0;
    let chain = Promise.resolve();
    function remember(soon) {
      clearTimeout(timer);
      timer = setTimeout(() => save(), soon ? 50 : 700);
    }
    function save(now) {
      clearTimeout(timer);
      if (!B && !prefsChanged) return chain;
      return persist({ book: B ? { ...B.rec } : null }, now);
    }
    function persist(change) {
      chain = chain.then(async () => {
        let books = Array.isArray(data.books) ? data.books : [];
        if (change.drop) books = books.filter((b) => b.key !== change.drop);
        if (change.book) books = [change.book, ...books.filter((b) => b.key !== change.book.key)].slice(0, MAX_BOOKS);
        data = { ...data, books };
        if (prefsChanged) { data.prefs = { ...prefs }; prefsChanged = false; }
        try {
          await gleam.data.set(data, { force: true });
        } catch {
          // no connection now: the next turn of page tries again
        }
      });
      return chain;
    }

    // ── The reader's choices ───────────────────────────────────────────────────────────────────────────────
    let zoomTimer = 0;
    function choosePref(name, value) {
      if (prefs[name] === value) return;
      prefs[name] = value;
      prefsChanged = true;
      if (name === 'size' && !$('reader').hidden) { // the new size, a moment in the middle of the page
        $('zoom').textContent = value + '%';
        $('zoom').classList.add('is-on');
        clearTimeout(zoomTimer);
        zoomTimer = setTimeout(() => $('zoom').classList.remove('is-on'), 700);
      }
      if (B && !$('reader').hidden) {
        if (name === 'flow') show(current.index, { frac: fraction() });
        else relayout();
      } else applyPrefs();
      remember();
    }
    const sizeIndex = () => { const i = SIZES.indexOf(prefs.size); return i < 0 ? 2 : i; };
    const toSize = (i) => choosePref('size', SIZES[Math.max(0, Math.min(SIZES.length - 1, i))]);
    const resize = (step) => toSize(sizeIndex() + step);
    /** Night: the page the other way (light ↔ dark); back to «as the theme» when that is what the theme gives */
    function night() {
      const want = !darkPage();
      choosePref('page', want === (document.documentElement.dataset.scheme === 'dark') ? 'theme' : want ? 'dark' : 'light');
    }

    // ── Hands: taps, swipes, the wheel, the keyboard ──────────────────────────────────────────────────────
    // two fingers apart or together: a step of size each time the distance grows or shrinks by a sixth
    const STEP = Math.log(1.18);
    const fingers = new Map();
    let pinch = null;
    let pinchedAt = 0;
    const spread = () => { const [a, b] = [...fingers.values()]; return Math.hypot(a.x - b.x, a.y - b.y); };
    view.addEventListener('pointerdown', (e) => {
      if (e.pointerType !== 'touch') return;
      fingers.set(e.pointerId, { x: e.clientX, y: e.clientY });
      if (fingers.size === 2) { pinch = { d0: spread(), i0: sizeIndex() }; pinchedAt = Date.now(); }
    });
    view.addEventListener('pointermove', (e) => {
      if (!fingers.has(e.pointerId)) return;
      fingers.set(e.pointerId, { x: e.clientX, y: e.clientY });
      if (pinch && fingers.size === 2 && pinch.d0 > 0) {
        pinchedAt = Date.now();
        const step = Math.round(Math.log(spread() / pinch.d0) / STEP);
        if (SIZES[Math.max(0, Math.min(SIZES.length - 1, pinch.i0 + step))] !== prefs.size) toSize(pinch.i0 + step);
      }
    });
    const lift = (e) => {
      fingers.delete(e.pointerId);
      if (fingers.size < 2 && pinch) { pinch = null; pinchedAt = Date.now(); }
    };
    view.addEventListener('pointercancel', lift);
    const pinchedNow = () => !!pinch || Date.now() - pinchedAt < 450; // the fingers lifted after a pinch: no tap, no swipe

    let down = null;
    let swiped = false;
    view.addEventListener('pointerdown', (e) => { down = { x: e.clientX, y: e.clientY }; swiped = false; });
    view.addEventListener('pointerup', (e) => {
      lift(e);
      if (!down || pinchedNow()) { swiped = true; return; }
      const dx = e.clientX - down.x;
      const dy = e.clientY - down.y;
      down.moved = Math.hypot(dx, dy) > 8;
      if (prefs.flow === 'paged' && e.pointerType !== 'mouse' && Math.abs(dx) > 40 && Math.abs(dx) > Math.abs(dy) * 1.4) {
        swiped = true;
        if (dx < 0) next(); else prev();
      }
    });
    const selected = () => { const s = shadow.getSelection ? shadow.getSelection() : document.getSelection(); return !!(s && !s.isCollapsed && String(s).trim()); };
    view.addEventListener('click', (e) => {
      $('textbox').hidden = true;
      const mark = !selected() && e.composedPath().find((n) => n instanceof Element && n.matches('mark.bk-mark'));
      if (mark) { showPop(mark.getBoundingClientRect(), { id: Number(mark.dataset.mark) }); return; }
      if (popFor?.id) hidePop();
      const link = e.composedPath().find((n) => n instanceof Element && n.hasAttribute('data-href'));
      if (link) { e.preventDefault(); follow(link); return; }
      if (swiped || down?.moved || pinchedNow() || prefs.flow !== 'paged' || selected()) return;
      const r = view.getBoundingClientRect();
      const x = (e.clientX - r.left) / r.width;
      if (x < 0.3) prev(); else if (x > 0.7) next();
    });
    let wheelLock = false;
    let wheelTimer = 0;
    let zoomWheel = 0;
    let zoomWheelTimer = 0;
    let gesture = null; // Safari's pinch of the trackpad (gesture events, not wheel)
    view.addEventListener('wheel', (e) => {
      if (e.ctrlKey) { // the trackpad's pinch (Chrome, Firefox) or Ctrl + wheel: the size, not the zoom of the browser
        e.preventDefault();
        if (gesture) return;
        zoomWheel -= e.deltaY * (e.deltaMode === 1 ? 33 : 1);
        clearTimeout(zoomWheelTimer);
        zoomWheelTimer = setTimeout(() => { zoomWheel = 0; }, 300);
        if (Math.abs(zoomWheel) >= 50) { resize(zoomWheel > 0 ? 1 : -1); zoomWheel = 0; }
        return;
      }
      if (prefs.flow !== 'paged') return;
      e.preventDefault();
      const d = Math.abs(e.deltaY) > Math.abs(e.deltaX) ? e.deltaY : e.deltaX;
      clearTimeout(wheelTimer);
      wheelTimer = setTimeout(() => { wheelLock = false; }, 220); // one gesture of the trackpad, one page
      if (wheelLock || Math.abs(d) < 4) return;
      wheelLock = true;
      if (d > 0) next(); else prev();
    }, { passive: false });
    view.addEventListener('gesturestart', (e) => { e.preventDefault(); if (!fingers.size) gesture = { i0: sizeIndex() }; });
    view.addEventListener('gesturechange', (e) => {
      e.preventDefault();
      if (!gesture || fingers.size || !e.scale) return;
      const i = gesture.i0 + Math.round(Math.log(e.scale) / STEP);
      if (SIZES[Math.max(0, Math.min(SIZES.length - 1, i))] !== prefs.size) toSize(i);
    });
    view.addEventListener('gestureend', (e) => { e.preventDefault(); gesture = null; });
    clip.addEventListener('scroll', () => { if (prefs.flow !== 'paged' && B) { cancelAnimationFrame(clip.raf); clip.raf = requestAnimationFrame(after); } });

    document.addEventListener('keydown', (e) => {
      if (e.key === 'Escape') {
        if (!$('note').hidden) closePop();
        else if (!$('textbox').hidden) $('textbox').hidden = true;
        else if (!$('toc').hidden && innerWidth <= 700) toggleContents(false);
        return;
      }
      if (!B || $('reader').hidden || e.ctrlKey || e.metaKey || e.altKey || /^(INPUT|TEXTAREA|SELECT)$/.test(e.target.tagName)) return;
      const paged = prefs.flow === 'paged';
      if (['ArrowRight', 'PageDown'].includes(e.key) || (paged && (e.key === ' ' && !e.shiftKey || e.key === 'ArrowDown'))) {
        e.preventDefault();
        if (paged) next(); else if (e.key === 'ArrowRight') show(current.index + 1); else return;
      } else if (['ArrowLeft', 'PageUp'].includes(e.key) || (paged && (e.key === ' ' && e.shiftKey || e.key === 'ArrowUp'))) {
        e.preventDefault();
        if (paged) prev(); else if (e.key === 'ArrowLeft') show(current.index - 1); else return;
      } else if (e.key === '+' || e.key === '=') resize(1);
      else if (e.key === '-') resize(-1);
    });

    $('turn-prev').addEventListener('click', () => (prefs.flow === 'paged' ? prev() : show(current.index - 1)));
    $('turn-next').addEventListener('click', () => (prefs.flow === 'paged' ? next() : show(current.index + 1)));
    $('ch-prev').addEventListener('click', () => show(current.index - 1, { page: 'last' }));
    $('ch-next').addEventListener('click', () => show(current.index + 1));
    $('toc-close').addEventListener('click', () => toggleContents(false));
    $('note-close').addEventListener('click', closePop);
    $('lib-open').addEventListener('click', choose);
    $('empty-open').addEventListener('click', choose);
    $('size-down').addEventListener('click', () => resize(-1));
    $('size-up').addEventListener('click', () => resize(1));
    for (const input of document.querySelectorAll('#textbox input[type="radio"]')) input.addEventListener('change', () => choosePref(input.name, input.value));
    document.addEventListener('pointerdown', (e) => {
      const box = $('textbox');
      if (!box.hidden && !box.contains(e.target)) box.hidden = true;
    });

    let resizeFrame = 0;
    new ResizeObserver(() => { cancelAnimationFrame(resizeFrame); resizeFrame = requestAnimationFrame(relayout); }).observe(view);
    addEventListener('pagehide', () => save(true));
    document.addEventListener('visibilitychange', () => { if (document.visibilityState === 'hidden') save(true); });

    gleam.on('menu', (name) => {
      switch (name) {
        case 'open': return choose();
        case 'library': return showLibrary();
        case 'contents': return B && !$('reader').hidden && toggleContents();
        case 'text': if (B && !$('reader').hidden) { closePop(); setTimeout(() => { $('textbox').hidden = !$('textbox').hidden; }, 0); } return;
        case 'night': return night();
        case 'bigger': return resize(1);
        case 'smaller': return resize(-1);
        case 'serif': case 'sans': return choosePref('font', name);
        case 'page-theme': case 'page-light': case 'page-dark': return choosePref('page', name.slice(5));
        case 'flow-paged': case 'flow-scrolled': return choosePref('flow', name.slice(5));
      }
    });
    gleam.on('theme', () => applyPrefs()); // the colours follow by themselves (CSS); Night's ✓ is told here

    gleam.on('data', async () => { // another window saved: its books join ours (ours, open here, stays as it is here)
      const fresh = await gleam.data.get().catch(() => null);
      if (!fresh || !Array.isArray(fresh.books)) return;
      data = { ...fresh, books: B ? [B.rec, ...fresh.books.filter((b) => b.key !== B.rec.key)] : fresh.books };
      if (!$('library').hidden) drawLibrary();
    });

    // ── Start ────────────────────────────────────────────────────────────────────────────────────────────────
    for (const el of document.querySelectorAll('[data-t]')) el.textContent = t(el.dataset.t);
    $('lib-title').textContent = t('yourBooks');
    $('lib-hint').textContent = t(gleam.files.reopen ? 'resumeTap' : 'resumeHint');
    $('lib-open').textContent = t('open');
    $('empty-open').textContent = t('open');
    $('empty-title').textContent = t('emptyTitle');
    $('empty-text').textContent = t('emptyText');
    $('ch-prev').textContent = '‹ ' + t('prevChapter');
    $('ch-next').textContent = t('nextChapter') + ' ›';
    $('toc-close').title = t('close');
    $('note-close').title = t('close');
    $('lib-icon').src = gleam.asset('book.svg');

    (async () => {
      try {
        const saved = await gleam.data.get();
        if (saved && typeof saved === 'object') {
          data = { prefs: saved.prefs || {}, books: Array.isArray(saved.books) ? saved.books : [] };
          Object.assign(prefs, data.prefs);
        }
      } catch {
        // the first time, or offline: the defaults
      }
      if (!SIZES.includes(prefs.size)) prefs.size = 100;
      applyPrefs();
      showLibrary();
      if (gleam.launch.file) await openBook(gleam.launch.file);
      else if (gleam.launch.action === 'open') await choose();
    })();
  })();]]></script>
</gleam-app>
