# Bluegleam apps

Games, apps and themes for **Bluegleam**, the desktop in the browser: each app a **Dotgleam**, a single `.gleam` file you
install in a few seconds, each theme a folder — and an example to learn from.

| | App | What it is |
|---|---|---|
| 🃏 | [`games/solitaire.gleam`](games/solitaire.gleam) | **Solitaire** (Klondike): drag or tap, undo, draw one or three, finishes by itself when every card is face up, best scores by time and by moves |
| 💣 | [`games/mines.gleam`](games/mines.gleam) | **Loose Mine** («Mina Vagante»): find the mines under the meadow — three levels, a safe first square, flags by right click or long press, best times per level |
| 🎨 | [`apps/paint.gleam`](apps/paint.gleam) | **Paint** («Disegno»): pencil, brush, eraser, lines, rectangles, ellipses, fill and colour picker, with undo; opens your pictures and saves them in your files — the example of `gleam.files` |
| 🕓 | [`apps/clock.gleam`](apps/clock.gleam) | **Clock** («Orologio»): a clock for the desktop, with hands or with digits — a click changes the face, each clock remembers its own. An app made **only of widgets**, and the example of them |
| 📝 | [`apps/notes.gleam`](apps/notes.gleam) | **Notes**: a tiny list of notes, and the smallest complete example of the format (menu, shortcuts, an asset, a data migration) |
| 📖 | [`apps/books.gleam`](apps/books.gleam) | **Books** («Libri»): reads your ePub books, turning the pages or scrolling, with the contents on the side and notes over the page; A− A+ (or a pinch) for the size, *Night* for a dark page, the font you like; highlights, listed next to the contents; remembers where you are in each book, from any computer, and a tap on a book of the library opens it there. Opens the zip in the browser and shows each chapter cleaned (no scripts, nothing that leaves the page) |
| 📔 | [`apps/daybook.gleam`](apps/daybook.gleam) | **Diary** («Diario»): a page a day, with the month beside it — the days you wrote stand out, the week of the year at the foot; several diaries, find as you type (the days with the words around them), print, export to Markdown or text, a zen mode with only the page (F9). Its own menu bar, with hot keys and the F keys, drawn in the look of your theme. Your pages stay in one file of your Files, `Journal.diary`: the app asks for it the first time, then opens it by itself |
| 🎵 | [`apps/gleamp.gleam`](apps/gleamp.gleam) | **Gleamp**: your music and the radio stations of the world, in one player. Give it folders of your Files: it reads the tags of the songs and lays them out by song and by album, with their covers; a long recording (a radio show, an audiobook) starts at once, jumps anywhere and picks up where you left it, with −30, +30 and the speed. A playlist you fill by dragging songs onto it or with a right click: it plays from the top, and each song leaves it once played. A right click on the titles of the columns chooses which ones show. The radio comes from Radio Browser, a free directory of stations (only those on https): search them, keep your favourites with ☆ (or a right click), or add one by its address. A right click on the bar of what plays puts it on top or at the bottom; when the window is low it becomes a mini player, always the same block, only smaller. The example of `<permissions>`: folders to read, and some sites of the web |
| 🖼️ | [`apps/gallery.gleam`](apps/gallery.gleam) | **Gallery** («Galleria»): your photos, small and by month — or folder by folder — from the thumbnails Files already keeps, so a thousand show at once; open one to see it big on a dark background, with the ones around it in a strip, its date, camera and size; ★ for your favourites, a slideshow, a double click to look closer. The date a photo was taken and its camera come from the photo itself (EXIF). The example of `gleam.files.thumbs` |

Every app speaks English and Italian, follows the light and dark themes of the desktop, and works on phones too.

| | Theme | What it is |
|---|---|---|
| 🌐 | [`themes/universe/`](themes/universe/) | **Universe**: white and silver, icons as channel tiles that light up sky blue, round pill buttons, a soft round bar; charcoal by night. Commented line by line: the example of how a theme is made ([the guide](themes/README.md)) |
| 🌊 | [`themes/bay-area/`](themes/bay-area/) | **Bay Area**: a modern, fresh theme. |

## Install one

1. Download the `.gleam` file (open it on GitHub, then *Download raw file*).
2. In Bluegleam open **Install apps › Add an app** and drop the file on *Upload a .gleam file*. (Bluegleam ships
   these apps too: they are the **Dotgleam apps** of *Install apps*, one click away.)
3. It appears on the desktop and in the Start menu. To update it later, upload a newer version: its data are kept.
   An app made only of widgets (Clock) is not on the desktop: add it with a right click on the desktop › *Add a widget…*.

## What an app can reach

A `.gleam` app runs closed in its window: it can't reach the internet, other apps or your messages. It keeps its own
data, encrypted on the server like everything else in Bluegleam.

An app can ask for more, and only in two ways: whole **folders** of your files, to read, and **some sites of the web**,
named one by one (or all of them). You see what it asks for before you install it (*The app asks to: …*), and later
on its page and in its settings; an update that asks for more asks you first. Gleamp asks for both: the folders of
music you give it, and the Radio Browser directory with the stations' streams.

Your files stay closed to it too, except the ones you give it yourself: a file you choose in Bluegleam's own Open
window, one you open with the app from **Files › Open with…**, or one you save in Bluegleam's Save as window. Those
windows belong to Bluegleam, not to the app, so the app can't choose for you or look around. Paint, for instance,
sees only the pictures you open in it and the drawings you save.

## Install a theme

Zip the theme's folder (`themes/universe/` → a `.zip` holding `universe/manifest.json`, `universe/theme.css`…), then
in Bluegleam **Administration › Themes › Upload**, turn it on, and choose it in **Settings › Appearance › Theme**.
Universe already comes with Bluegleam: this copy is here to be read and copied. How a theme is made:
[themes/README.md](themes/README.md).

## On phones

All of them are made to be played and used with a finger:

- **Solitaire**: a tap sends a card where it fits (the double click of the mouse); cards are dragged with a short
  slack so that taps stay taps; the cards shrink with the screen, down to a 360 px wide phone.
- **Loose Mine**: a tap uncovers a square, a long press (or the 🚩 button, which turns taps into flags) marks a mine;
  squares never get smaller than 26 px; the expert level (30 × 16) scrolls sideways on a narrow screen.
- **Paint**: draw with a finger or a pen; the tools are one row that scrolls sideways, the picture takes the rest
  of the screen.
- **Notes**: one column; the field stays at the top, above the keyboard.
- **Books**: a tap on the right or left of the page turns it, a swipe too; two fingers apart or together make the
  text bigger or smaller; the contents cover the page and close when a chapter is chosen; a long press selects a
  passage to highlight.
- **Diary**: one column, the page under Bluegleam's bar; a tap on the date (or on ▾) shows the month, a tap on a day writes on it;
  the menus are in ☰. In zen mode the arrows for the day before and after sit at the bottom, away from the text.
- **Gleamp**: three tabs at the bottom, Library, Radio and Search; what plays sits just above them (a swipe sideways
  goes to the song before or after), a tap opens the player over the whole screen, a swipe down closes it. A phone
  turned sideways shows the whole app, as a computer does. A long press on a song, an album or a station opens its menu
  (play, add to the playlist, favourites, edit a station).
- **Gallery**: four photos a row, the library and the folders as a row of buttons on top; a tap opens a photo, a swipe
  sideways goes to the next one, a swipe down closes it; a long press shows its menu.

The general rules for phones are in the guide below, under *Phones and tablets*.

## Make your own

The whole format follows: the same guide Bluegleam gives in *Install apps › Add an app*. Pull requests with new
apps are welcome — one `.gleam` file per app, in `games/` or `apps/`, with English and Italian texts.

---

# The .gleam format

**Bluegleam** is a desktop that runs in the browser. A Bluegleam app made by its users is called a **Dotgleam**:
**one XML file** with the extension `.gleam`: its texts, icon, menu, style, HTML and JavaScript all live in that file. The user uploads it in
*Install apps › Add an app*; from then on it has its own icon and window, and the same bar as every other app of
the desktop: ☰ with its menu, its buttons, ⚙ (its title is on the window).

This guide is complete: an app written by following it, part by part, works the first time. It describes the
format, what an app can do, the `gleam` object it talks to the desktop with, the rules for phones, a complete
example and a checklist.

## What an app can and cannot do

The app runs in a sandboxed window: a page with no cookies, no network and no access to the site — beyond what it
asks for in `<permissions>` (folders of files, some sites of the web), which the user sees before installing it.

- **It can**
  - draw its interface with HTML, CSS and plain JavaScript (no build step, no frameworks, no modules);
  - keep **one JSON document** per user, saved encrypted on the server (`gleam.data`);
  - **open, read and save the user's files — only those the user chooses for it** in Bluegleam's own Open and
    Save as windows, or opens with it from Files (`gleam.files`, see *Files* below); with
    `<permissions><files folders="read"/>`, whole **folders** the user chooses, to read;
  - play sounds and videos and show pictures **of the user's files** (`gleam.files.url`), a piece at a time, and
    show the thumbnails Files keeps of the pictures given to it (`gleam.files.thumbs`);
  - with `<permissions><web …/>`, **reach the sites it declares** (see *Permissions*);
  - show toasts and confirmations, set its title, fill ☰ and the bar of its window, open another window of itself;
  - ask its own question before its window closes, with OK and Cancel (`gleam.ui.confirmClose(text)`);
  - offer **widgets** for the desktop, small views of itself (see *Widgets*);
  - use its own pictures, sounds and fonts (assets) and texts (translations);
  - follow the desktop's theme, light and dark.
- **It cannot**
  - reach the network beyond the sites it declared: `fetch`, `XMLHttpRequest`, WebSocket, WebRTC, external scripts,
    fonts or images are all blocked (scripts and fonts from outside always are);
  - read cookies or the storage of the site: `localStorage`, `sessionStorage` and IndexedDB are not available
    (use `gleam.data`);
  - open popups or leave its page (loading another page stops the app);
  - send a `<form>`: it never submits, so handle the button's `click` (and Enter in its fields) in the script;
  - see any file the user did not give it, other apps, messages, or anything else of the user.

## The file

```xml
<?xml version="1.0" encoding="UTF-8"?>
<gleam-app id="it.yourname.appname" version="1.0.0" author="Your name">
  <translations>
    <lang code="en" default="true"><![CDATA[{ "name": "…", "description": "…", "info": "…", "…": "…" }]]></lang>
    <lang code="it"><![CDATA[{ "name": "…", "description": "…" }]]></lang>
  </translations>
  <icon><![CDATA[<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 48 48">…</svg>]]></icon>
  <window width="640" height="480"/>
  <opens types=".png .jpg image/png image/jpeg"/>
  <permissions>
    <files folders="read"/>
    <web connect="api.example.org" media="*"/>
  </permissions>
  <menu>
    <menu label="file">
      <item label="new" action="new" icon="new"/>
      <item label="open" action="open" shortcut="Ctrl+O" icon="open"/>
      <separator/>
      <item label="newWindow" action="" target="window" icon="new-window"/>
    </menu>
    <menu label="edit" icon="edit">
      <item label="clear" action="clear"/>
    </menu>
  </menu>
  <bar>
    <item label="save" action="save" icon="save" primary="true"/>
  </bar>
  <style><![CDATA[ /* CSS */ ]]></style>
  <body><![CDATA[ <!-- HTML that goes inside <body> --> ]]></body>
  <script><![CDATA[ // JavaScript, run after the body ]]></script>
  <widget kind="today" label="todayName" description="todayAbout" width="220" height="160"/>
  <asset name="logo.svg" type="image/svg+xml"><![CDATA[<svg …>…</svg>]]></asset>
  <asset name="beep.mp3" type="audio/mpeg" encoding="base64">SUQz…</asset>
  <migrate from="1.0.0"><![CDATA[ (data) => ({ ...data, items: data.items ?? [] }) ]]></migrate>
</gleam-app>
```

The parts, in any order inside `<gleam-app>`:

| Part | Required | What it is |
|---|---|---|
| `id` | yes | Reverse domain, lowercase letters and digits: `it.mario.pomodoro`. It identifies the app forever: keep it the same in every version. |
| `version` | yes | `major.minor.patch`, numbers only (`1.0.0`). To update an installed app, upload a **higher** version: its data are kept. The same version is refused. |
| `author` | no | Shown in the details of the app. |
| `kind` | no | `app` (the default) or `widget`: an app made only of widgets, not on the desktop nor in the Start menu (see *Widgets*). |
| `<translations>` | yes | One `<lang code="xx">` per language, each a JSON object of texts. One has `default="true"`: it is used when a text is missing in the user's language. Keys **`name`** and **`description`** are required; **`info`** is the longer text of the details and of the "About" box (`\n` for new lines). Every other key is yours: menu labels, buttons, messages. At least `en`; `it` is welcome. |
| `<icon>` | yes | One inline **SVG**, square `viewBox` (48×48 works well), up to 64 KB. Colourful, glossy, simple; readable at 24 px. |
| `<window>` | no | Starting size in pixels: width 240–1600, height 160–1200 (default 640×480). `bar="none"`: no bar of Bluegleam on a computer (see *The bar*). |
| `<opens>` | no | The files the app can open from Files, in `types`, separated by spaces: extensions (`.png`) and types (`image/png`, `image/*`). The app is then offered in **Files › Open with…** for those files (a double click keeps opening them with the desktop's own app). See *Files*. |
| `<permissions>` | no | What the app asks for beyond its window, shown to the user before it is installed and in its settings: `<files folders="read"/>` (it may be given whole folders) and `<web connect="…" media="…"/>` (the sites it reaches). See *Permissions*. |
| `<menu>` | no | What ☰ shows (see *The bar*): `<menu label="…">` holding `<item>` and `<separator/>`. The items of the **first** menu are the first level of ☰; each **other** menu is one entry of the first level (with its `icon`) that opens its items. `label` attributes are **translation keys**. An `<item>` has an `action` (a word your script receives), an optional `shortcut` (`F2`, `Ctrl+Z`, `Ctrl+Shift+S`…), an optional `icon` (shown on the first level only), and `target="window"` to run the action in a **new window** of the app (which receives it as `gleam.launch.action`). Up to 8 menus of 30 items. |
| `<bar>` | no | Buttons of the window's bar, on its right before ⚙: up to 6 `<item>` like those of a menu, plus `primary="true"` for the main one (at most one: Save, Send…). Each has an `icon`: the bar shows the words on a computer and the icon on a phone. |
| `<style>` | no | CSS for the app. |
| `<body>` | one of the two | HTML placed in `<body>`. |
| `<script>` | one of the two | JavaScript placed at the end of `<body>`. A classic script, not a module. |
| `<widget>` | no | A widget the app offers for the desktop (see *Widgets*): `kind` (lowercase letters, digits, dashes), `label` and `description` (translation keys), `width` 160–480 and `height` 120–480 in pixels, `refresh` in seconds (drawn again that often; 0, the default: never). Up to 6. |
| `<asset>` | no | A picture, sound or font: `name` (letters, digits, `.`, `-`, `_`), `type` (`image/…`, `audio/…`, `font/…`); SVG as text in CDATA, anything else with `encoding="base64"`. Get it with `gleam.asset(name)`. |
| `<migrate from="x.y.z">` | no | A JavaScript arrow function `(data) => newData`. When this version reads data saved by version `x.y.z` (or a later one older than this), the function changes them to the new shape, once. |

Write no `<!DOCTYPE>` and no entities. Keep code inside `<![CDATA[ … ]]>`; if the code ever contains the
characters `]]>`, write them as `]]]]><![CDATA[>`. The whole file stays under 2 MB, the saved data under 1 MB.

## The `gleam` object

The app's script finds `window.gleam`. Every call that talks to the desktop returns a promise; when it fails, the
promise rejects with an `Error` whose `message` is ready to show and whose `code` (when there is one) tells why.

```js
gleam.t('key', { n: 3 })        // a text of <translations> in the user's language: "{n} items" → "3 items"
gleam.lang                      // the user's language: "it", "en"…
gleam.asset('logo.svg')         // a data: URL for <img src>, CSS url(…), new Audio(…)
gleam.launch.action             // the action this window was opened with (menu item target="window"), or ""
gleam.launch.file               // the file this window was opened with (Files › Open with…), or null

const data = await gleam.data.get()          // the app's JSON document, or null the first time
await gleam.data.set(data)                   // saves the whole document (under 1 MB)
await gleam.data.set(data, { force: true })  // saves even if another window of the app saved meanwhile

const file = await gleam.files.open({ types: ['image/*'] })        // Bluegleam's Open window: a file, or null
const blob = await gleam.files.read(file)                          // its content: a Blob…
const text = await gleam.files.read(file, 'text')                  // …or "text", "arrayBuffer", "dataURL"
const same = await gleam.files.write(file, blob)                   // saves over it (a Blob, a string or an ArrayBuffer)
const made = await gleam.files.saveAs(blob, { name: 'Drawing.png', types: ['image/*'] }) // Save as: a new file, or null
const key = await gleam.files.remember(file)                       // a key to open that file again another day (keep it in gleam.data)
const again = await gleam.files.reopen(key)                        // that file, given to this window again (code "denied": gone)
const head = await gleam.files.read(file, 'arrayBuffer', { start: 0, end: 65536 }) // only those bytes (the tags of a song)
const src = await gleam.files.url(file)                            // an address for <audio>, <video>, <img>: read a piece at a time
const small = await gleam.files.thumbs(pictures)                   // { id: data URL of the thumbnail, or null }: the ones in sight
const dir = await gleam.files.openFolder({ types: ['audio/*'] })   // with <files folders="read">: a folder and its files, or null

gleam.on('menu', (action) => { … })          // an item of ☰, a button of the bar or a shortcut was used
gleam.on('theme', (scheme) => { … })         // the user switched light/dark: "light" | "dark"
gleam.on('data', () => { … })                 // another window or widget of the app saved its data: read them again

gleam.launch.widget                           // drawing a widget on the desktop: its kind ("today"); null in a window
const mine = await gleam.widget.config.get()  // what this one widget keeps for itself (null the first time)
await gleam.widget.config.set({ city: 'Rome' })  // saves it: a small JSON object, up to 16 KB

await gleam.ui.title('Report.txt')           // the title of the window (document.title is not shown)
await gleam.ui.dirty(true)                   // unsaved changes: «•» before the title, closing asks first; false when saved
await gleam.ui.confirmClose(gleam.t('leave'))  // closing the window asks this instead, with OK and Cancel; null: no more
await gleam.ui.state('undo', { disabled: true })  // an item of ☰ and of the bar: disabled, checked (✓), hidden
await gleam.ui.toast('Saved')                // a short message at the bottom
const yes = await gleam.ui.confirm('Delete everything?')   // true or false
await gleam.ui.open('new')                   // a new window of this app, with gleam.launch.action = "new"
await gleam.ui.close()                       // closes this window
```

`gleam.ui.dirty()` asks a question of Bluegleam's own («There are unsaved changes…»). With `gleam.ui.confirmClose(text)`
the app chooses the words: the desktop shows them with OK and Cancel whenever the window is about to close (its ✕,
«Close all», signing out), and the window stays open on Cancel. Set it when there is something to lose, take it
away with `gleam.ui.confirmClose(null)` once it is safe; `gleam.ui.close()` closes without asking.

`gleam.data.set()` without `force` is refused (`code === "conflict"`) when another window of the same app saved
after this one read the data: read again with `gleam.data.get()`, merge, save. For simple apps
`{ force: true }` (the last save wins) is fine.

## Permissions

An app asks for what it needs beyond its window in `<permissions>`; the user sees it in the window that installs the
app (*The app asks to: …*), on its page and in its settings. An update that asks for more says so before it is
installed. Ask only for what the app uses.

```xml
<permissions>
  <files folders="read"/>
  <web connect="*.api.radio-browser.info" media="*"/>
</permissions>
```

| Element | What it allows |
|---|---|
| `<files folders="read"/>` | `gleam.files.openFolder()`: the user may give the app whole folders, to read (see *Files*). Without it the app gets single files only. |
| `<web connect="…"/>` | `fetch` and `XMLHttpRequest` to those sites, to ask for data (an API). |
| `<web media="…"/>` | `<audio>`, `<video>` and `<img>` from those sites (a radio's stream, a station's logo). Nothing else: no scripts, no styles, no fonts. |

Sites are written by name and separated by spaces: `api.example.org` (that one), `*.example.org` (every site under
it), or `*` (any site). Only `https`. The requests leave from the user's browser, without cookies: an API must allow
requests from other sites (CORS), as the open ones do. The administrator of a site can turn the web off for every
Dotgleam (`GLEAM_WEB=false`): the app then works as if it had no `<web>` — keep working without it.

## The bar

Every window has the same bar, drawn by Bluegleam, not by the app:

```
[☰]  ………………………………  [buttons of <bar>]  [⚙]        (the title is on the window)
```

- **☰**, always first, opens the app's menu: the items of the first `<menu>`, then the other menus as entries
  that open their own items (*Edit ›*), then *About* (with `name`, `description`, `info`). On a phone, buttons of
  the bar that have no room go into ☰ too.
- **The title** is the app's name until `gleam.ui.title()` changes it (the name of the open file, for instance); it is
  shown on the window, not repeated in the bar, and `gleam.ui.dirty(true)` puts «•» before it.
- **The buttons** of `<bar>`: words on a computer, only the icon on a phone. Without an `icon` a button can't
  shrink, so it is the first to go into ☰.
- **⚙** opens the app's page in Applications: its details, where it shows, what it may do.

Do not draw another menu bar inside the app. A row of the app's own tools (brushes, colours…) under the bar is
fine: it is part of the content.

An app that is a program of its own, with its own menu bar (one in the look of an old DOS program, say), takes the
whole window with `<window … bar="none"/>`: on a computer Bluegleam draws no bar, so no ☰ and no ⚙ (the app's settings stay
in Applications and in the right click on its icon). The shortcuts of `<menu>` keep working. On a phone the bar stays:
there it is the only way to ☰, so keep the `<menu>` complete.

Keep the state honest: `gleam.ui.state('redo', { disabled: true })` when there is nothing to redo,
`{ checked: true }` on the choice in use (a level, a view), `{ hidden: true }` for what makes no sense now (Save
with nothing to save). It applies to the item of ☰ and to the button of the bar with that `action`.

**Icons** (for `icon="…"`): `new`, `open`, `save`, `save-as`, `print`, `download`, `upload`, `new-window`,
`folder-plus`, `plus`, `edit`, `trash`, `archive`, `undo`, `redo`, `eraser`, `refresh`, `search`, `bold`, `italic`, `align-left`, `align-center`, `align-right`, `text-color`, `fill-color`, `function`, `share`, `send`, `copy`, `people`,
`star`, `flag`, `play`, `check`, `close`, `info`, `help`, `settings`, `view`, `list`, `grid`, `details`, `month`,
`agenda`, `day`, `today`, `image`, `camera`, `rotate`, `text`, `palette`, `link`, `mail`, `home`, `sidebar`, `back`, `forward`, `up`, `zoom-in`, `zoom-out`, `moon`,
`news`, `podcast`, `feeds`, `lines`, `clock`, `tag`, `clip`, `checklist`, `activity`, `bell`, `lock`, `key`, `cloud`, and for writing `underline`, `strike`,
`highlight`, `h1`, `h2`, `paragraph`, `numbers`, `quote`, `chain` (a link in a text). An unknown name shows no icon.

## Files

The app never looks into the user's files. It works only on the files the user **gives** it, in one of three ways:

1. **Open**: `gleam.files.open()` shows Bluegleam's own Open window (not the app's: the app can't draw it, change it
   or see into it). The user chooses one file; the app gets that one.
2. **Open with**: the user opens a file with the app from Files (*Open with…*, for the types in `<opens>`). The
   window starts with it in `gleam.launch.file`.
3. **Save as**: `gleam.files.saveAs(content, options)` shows Bluegleam's Save as window, with `options.name`
   proposed. The user chooses the folder and the name; a new file is made there (or, if the user picks an existing
   one and confirms, it is replaced, the old content kept among its versions). The app gets that file.

What the app gets is a plain object, the same in the three cases:

```js
{ id: 42, name: 'Holiday.png', type: 'image/png', size: 183245, revision: 7, editable: true }
```

Then, **for as long as that window is open**:

- `gleam.files.read(file, as)` reads it: a `Blob` (default), or `'text'`, `'arrayBuffer'`, `'dataURL'`.
- `gleam.files.write(file, content, { force })` saves over it, when `editable` is true (a file shared with the user
  read only is not). It returns the file brought up to date (new `size` and `revision`): keep that one. The old
  content stays among the file's versions, in Files.

A new window of the app starts with no files (except `gleam.launch.file`). Keep in `gleam.data` what the app wants to
remember (tools, settings), not the files' contents. To open a file again another day without asking for it (the book
being read, the last drawing), keep a **key** to it:

- `gleam.files.remember(file)` gives the key of a file given to this window (a short string: keep it in `gleam.data`);
- `gleam.files.reopen(key)` gives that file to the window again, as long as the user can still read it; when it is gone
  (deleted, in the trash, no longer shared) it rejects with `code === "denied"`: ask for it with `open()`.

A key opens that one file only, for that user and that app; it can't be made up, and uninstalling the app voids them.

**A piece of a file.** `gleam.files.read(file, as, { start, end })` reads only the bytes from `start` to `end` (`end`
excluded, as `Blob.slice`; a negative `start` counts from the end of the file): the tags at the head of a song, the
last bytes of a recording. The file is never sent whole for that.

**Sounds, videos and pictures.** `gleam.files.url(file)` gives an address of a file given to the window, for
`<audio>`, `<video>` or `<img>` (also with `crossorigin="anonymous"`, to read the sound in Web Audio). The browser
reads it a piece at a time, as it plays: a recording of three hours starts at once and jumps anywhere without
waiting. The address works for 12 hours, only for that file and that app; ask for a new one when it fails
(`error` on the element).

**Thumbnails.** `gleam.files.thumbs(files)` gives the small pictures Files keeps of pictures (JPEG, PNG, GIF, WebP,
AVIF, BMP): 256 px on the longer side, turned upright, as `{ id: data URL }` — `null` for a file with none. A
gallery shows those, and asks for the whole picture (`gleam.files.url`) only for the one opened. Ask for the ones in
sight, a screenful at a time (up to 600 in one call): the first time a thumbnail is made it takes a moment.

**Folders** (only with `<permissions><files folders="read"/>`): `gleam.files.openFolder({ types })` shows Bluegleam's
window to choose a folder. It resolves to the folder, or `null`:

```js
{ id: 7, name: 'Music', folder: true, truncated: false,
  files: [{ id: 42, name: '01 Song.mp3', path: 'Album/01 Song.mp3', type: 'audio/mpeg', size: 4182733, revision: 3, editable: false,
           modified: '2026-12-11T10:04:00+01:00' }, …] }
```

`files` holds every file of those `types` in the folder and in the folders inside it (12 levels; at most 5000 files,
`truncated` says when there were more), each with its `path` in the folder. They are given to the window, to read
(`editable` is false: an app with folders writes only the files given one by one, or made with Save as).
`gleam.files.remember(folder)` gives a key to the folder, and `gleam.files.reopen(key, { types })` gives it again
**with what is in it now** — the songs added since, without the ones deleted.

The options of `open` and `saveAs`:

| Option | Of | What it does |
|---|---|---|
| `types` | `open`, `saveAs` | Which files: extensions (`'.png'`) and types (`'image/png'`, `'image/*'`), an array or a string with spaces. `open` shows only those; `saveAs` shows the others faded. None: every file. |
| `name` | `saveAs` | The name proposed, extension included (`'Drawing.png'`). If the user writes a name without extension, this one's is added. |
| `type` | `saveAs` | The type of the content, when it is not a `Blob` with its own type (`'text/plain'`). |

When something goes wrong, the promise rejects with one of these `code`s:

| `code` | When |
|---|---|
| `"denied"` | The file was not given to the app (or is no longer there). |
| `"readonly"` | `write` on a file the user may not change: offer `saveAs` instead. |
| `"conflict"` | `write`, but the file changed elsewhere after it was read: ask the user, then `write(file, content, { force: true })`. |
| `"busy"` | An Open or Save as window of this app is already open. |
| `"denied"` (`openFolder`) | The app did not ask for folders in `<permissions>`. |
| none | Anything else (no room left, a file too big — 5 MB by default — a network error): show `error.message`. |

`open` and `saveAs` resolve to `null` when the user closes the window without choosing: that is not an error.

```js
// open a picture, draw it, save it back (or as a new file when it came from nowhere)
async function openPicture() {
  const file = await gleam.files.open({ types: ['image/*'] });
  if (!file) return;
  const picture = await createImageBitmap(await gleam.files.read(file));
  canvas.width = picture.width;
  canvas.height = picture.height;
  canvas.getContext('2d').drawImage(picture, 0, 0);
  current = file;
}
async function save() {
  const blob = await new Promise((done) => canvas.toBlob(done, 'image/png'));
  if (!current || !current.editable) {
    current = (await gleam.files.saveAs(blob, { name: gleam.t('untitled') + '.png', types: ['image/png'] })) || current;
    return;
  }
  try {
    current = await gleam.files.write(current, blob);
  } catch (error) {
    if (error.code !== 'conflict' || !(await gleam.ui.confirm(gleam.t('changedElsewhere')))) throw error;
    current = await gleam.files.write(current, blob, { force: true });
  }
}
```

## Widgets

An app can offer **widgets**: small frames on the desktop (a clock, a counter, today's list), each a little view of
the app. Declare each with `<widget>`; the user adds it from the desktop's right click, **Add a widget…**, moves it
by its top edge and removes it with its «×».

```xml
<widget kind="today" label="todayName" description="todayAbout" width="220" height="160"/>
```

A widget is **the same app**: the same `.gleam`, the same `<style>`, `<body>` and `<script>`, in the same sandbox,
with the same data. It knows it is drawing a widget from `gleam.launch.widget` (the `kind`), and shows something
else then:

```js
if (gleam.launch.widget === 'today') {
  document.body.classList.add('is-widget');      // its own small layout, in <style>
  showToday(await gleam.data.get());
  gleam.on('data', async () => showToday(await gleam.data.get()));  // a window of the app saved: draw again
} else {
  startTheApp();
}
```

- **The look**: the page is transparent and the desktop draws the theme's glass around it. Write on it with
  `var(--widget-text)` and `var(--widget-muted)` (already the colour of the page), tiles with `var(--widget-tile)`;
  keep the top 14 px and the top right corner free: the user drags the widget from there, and its «×» sits there.
- **Its own settings**: each copy of a widget keeps a small JSON object of its own with `gleam.widget.config`
  (a city, a colour), apart from the app's data, which every window and widget share.
- **Opening the app**: `gleam.ui.open('action')` opens a window of the app with `gleam.launch.action`. Toasts and
  `gleam.ui.confirm()` work too. A widget has no menu, no bar, no title and no files: `gleam.files.*` is refused.
- **Phones**: widgets stand two in a row at the bottom, about 160–200 px wide: draw for that too.
- **Refresh**: a widget that shows time-bound things can ask to be drawn again every `refresh` seconds (60 or more);
  a clock is better kept by its own `setInterval`.
- **Only widgets**: `<gleam-app … kind="widget">` makes an app of widgets alone: it does not appear on the desktop
  nor in the Start menu (it is still in **Applications**, and `gleam.ui.open()` opens its window, which can be its
  settings or its help). It still needs a `<body>` or a `<script>`: the widgets are drawn by it.

See [`apps/clock.gleam`](apps/clock.gleam): a clock that is only a widget, in a few lines.

## Looking like the rest of the desktop

The desktop's stylesheet is already loaded in the app's page. Use its colours, so the app follows every theme,
light and dark:

- Colours: `var(--gleam-text)`, `--gleam-muted`, `--gleam-bg` (the page), `--gleam-surface` (panels, fields),
  `--gleam-sunken`, `--gleam-border`, `--gleam-accent`, `--gleam-accent-soft`, `--gleam-hover`, `--gleam-selected`,
  `--gleam-danger`, `--gleam-ok`.
- Shapes and fonts: `var(--gleam-radius)`, `--gleam-radius-small`, `--gleam-shadow`, `--gleam-font`, `--gleam-mono`.
- Ready-made classes: `.btn` (with `.is-primary`, `.is-danger`, `.is-small`, `.is-ghost`), `.icon-btn`,
  `.toolbar`, `.box`, `.form`, `.field` (`<label class="field"><span>Label</span><input></label>`), `.row`,
  `.check`, `.switch`, `.segmented`, `.table`, `.muted`, `.empty`, `.badge`, `.meter`.
- Fields (`input`, `select`, `textarea`) are already styled. The body has no margin and fills the window.
- `document.documentElement.dataset.scheme` is `"light"` or `"dark"` now; `gleam.on('theme', …)` tells when it changes
  (to redraw a canvas, for instance).

## Good habits

- Wrap the whole script in `(() => { … })();`: names like `top`, `name`, `status`, `history`, `parent`, `length`
  belong to the browser, and declaring them at the top level stops the script.
- Declare functions and constants **before** the code that uses them runs: a `const` used too early (in an
  event listener added before its line, for instance) stops the whole script with no visible error.
- Build the interface with the DOM (`document.createElement`, `textContent`); when you write HTML strings, never
  put user text in them without escaping.
- Load data with `gleam.data.get()` at start, save after each change (wait a moment when changes are fast).
- Every visible text comes from `gleam.t()`: no text written in the code.
- Shortcuts: the browser keeps `Ctrl+N`, `Ctrl+T`, `Ctrl+W` and `Ctrl+Tab` for itself; choose others.
- Make it work in a small window and on a phone (the window can be 360 px wide).
- Keep everything in one file: no external URLs anywhere.

## Phones and tablets

On a phone every window takes the whole screen (often 360–430 px wide) and there is no mouse. Plan for it from the
start; if something can't work on a small screen, say so in `info` rather than breaking.

- **Size**: measure the window (`innerWidth`, `ResizeObserver`, `addEventListener('resize', …)`) and lay out from that,
  never from a fixed width. Let wide content scroll (`overflow: auto`) instead of shrinking it below use. A row of
  many tools can scroll sideways (`overflow-x: auto` with `flex: none` on its items).
- **Fingers**: anything tappable at least about 32 px; keep 4–6 px between targets.
- **No double click, no right click, no hover**: a single tap must be enough (use `pointerdown`/`pointerup` and
  `e.pointerType === 'touch'`); offer a long press (about 400 ms) or a visible toggle for what a right click does;
  never hide anything behind `:hover` only.
- **Dragging and drawing**: use Pointer Events with `touch-action: none` on what is dragged or drawn on, and a few
  pixels of slack before a drag starts, so that a tap stays a tap. `setPointerCapture()` can fail: wrap it in
  `try`.
- **The keyboard** covers half the screen: keep the field being typed in near the top, or scroll it into view.
- **Dialogs**: `gleam.ui.confirm` works everywhere; for your own dialogs draw them inside the app (an overlay with a
  box), sized with `min(…, 100%)`. The browser's `prompt()` is not available in the sandbox.
- **Animations**: `document.documentElement.dataset.motion === 'reduced'` means the user turned animations off
  (slower devices): skip or shorten them.

## A complete example

```xml
<?xml version="1.0" encoding="UTF-8"?>
<gleam-app id="it.example.counter" version="1.0.0" author="Example">
  <translations>
    <lang code="en" default="true"><![CDATA[{
      "name": "Counter", "description": "Counts things, and remembers.",
      "info": "Press + and − to count.\nThe count is kept in your account.",
      "edit": "Edit", "reset": "Reset", "count": "Count: {n}"
    }]]></lang>
    <lang code="it"><![CDATA[{
      "name": "Contatore", "description": "Conta le cose, e se le ricorda.",
      "info": "Premi + e − per contare.\nIl conteggio resta nel tuo account.",
      "edit": "Modifica", "reset": "Azzera", "count": "Conteggio: {n}"
    }]]></lang>
  </translations>
  <icon><![CDATA[<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 48 48"><rect x="6" y="6" width="36" height="36" rx="9" fill="#3b8de0"/><text x="24" y="32" font-size="20" font-family="Arial" font-weight="700" fill="#fff" text-anchor="middle">42</text></svg>]]></icon>
  <window width="320" height="260"/>
  <menu>
    <menu label="edit"><item label="reset" action="reset" shortcut="Ctrl+R" icon="refresh"/></menu>
  </menu>
  <style><![CDATA[
    body { display: grid; place-content: center; gap: 14px; text-align: center; }
    #n { font-size: 48px; font-weight: 300; color: var(--gleam-accent); }
  ]]></style>
  <body><![CDATA[
    <div id="n">0</div>
    <div><button class="btn" id="minus">−</button> <button class="btn is-primary" id="plus">+</button></div>
  ]]></body>
  <script><![CDATA[(() => {
    let data = { n: 0 };
    const show = () => { document.getElementById('n').textContent = data.n; gleam.ui.title(gleam.t('count', { n: data.n })); };
    const change = (d) => { data.n += d; show(); gleam.data.set(data, { force: true }); };
    document.getElementById('plus').onclick = () => change(1);
    document.getElementById('minus').onclick = () => change(-1);
    gleam.on('menu', (action) => { if (action === 'reset') change(-data.n); });
    gleam.data.get().then((saved) => { data = saved || data; show(); });
  })();]]></script>
</gleam-app>
```

A bigger example, with files: **Paint** (`paint.gleam`, among the *Dotgleam apps* of *Install apps*) opens pictures
with `gleam.files.open()`, is offered by Files thanks to `<opens>`, starts from `gleam.launch.file`, saves with
`gleam.files.write()` and `gleam.files.saveAs()`, and remembers its tools with `gleam.data`. Its *Undo*, *Redo* and *Save*
are buttons of the bar (`<bar>`), kept up to date with `gleam.ui.state()` and `gleam.ui.dirty()`.

## Checklist

1. The root is `<gleam-app>` with `id` (reverse domain, lowercase) and `version` (`x.y.z`).
2. `<translations>` has a default language with `name` and `description` (and `info` if there is a menu).
3. `<icon>` is one inline `<svg>` with a square `viewBox`.
4. Every text on screen comes from `gleam.t()`, every menu and bar `label` is a translation key.
5. No menu bar of its own: commands go in `<menu>` (☰) and `<bar>`, with icons on the first level and on every
   button; their state follows `gleam.ui.state()`, unsaved work `gleam.ui.dirty()`.
6. No network but the sites declared in `<permissions><web>`, no external scripts, no `localStorage`, no modules, no
   frameworks.
7. It works with a finger on a 360 px wide screen (a tap instead of a double click, a long press instead of a right
   click).
8. Data are read with `gleam.data.get()` and saved with `gleam.data.set()`.
9. Files come only from `gleam.files.open()`, `gleam.files.openFolder()` (with `folders="read"`), `gleam.launch.file`, `gleam.files.saveAs()` and `gleam.files.reopen()` (with a key
   the app kept); `null` (the user gave up)
   and the error codes are handled; `write` is used only when `file.editable` is true.
10. If the app opens files from Files, `<opens types="…">` lists their extensions and types.
11. Colours use the `--gleam-*` variables, so the app works in light and dark themes.
12. To update an existing app: same `id`, higher `version`, and a `<migrate from="…">` if the shape of the data
    changed.

## License

[GNU General Public License v3.0](LICENSE) — the apps in this repository, and what you build from them if you share it.
The Universe theme carries the Nunito font (The Nunito Project Authors), under the
[SIL Open Font License 1.1](themes/universe/nunito-OFL.txt).
The Bay Area theme carries the Inter font (The Inter Project Authors), under the
[SIL Open Font License 1.1](themes/bay-area/inter-OFL.txt).
