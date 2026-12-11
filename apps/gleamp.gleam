<?xml version="1.0" encoding="UTF-8"?>
<!--
  gleamp.gleam — Gleamp: your music and the radio stations of the world, in a player of glass.
  Music: the folders of Files the user gives it (gleam.files.openFolder, remembered with gleam.files.remember and
  opened again with reopen). Each song's tags are read from its first bytes (gleam.files.read with a range) and kept
  in the app's data; a song plays from a signed address (gleam.files.url), a piece at a time, so a three-hour
  recording starts at once, jumps anywhere and picks up where it was left. Radio: Radio Browser, a free directory of
  stations (only those on https, that the browser plays). It follows the desktop's theme, with round glass keys; on a
  computer a side column with the keys, what plays at the foot, a mini player when the window is low; on a phone,
  tabs, a bar with what plays and the player over the whole screen.
-->
<gleam-app id="net.bluegleam.gleamp" version="1.0.0" author="Bluegleam">
  <translations>
    <lang code="en" default="true">{
      "name": "Gleamp",
      "description": "Your music and the radio stations of the world, in one player of glass.",
      "info": "Give it the folders of your Files with music in them: Gleamp reads the tags of the songs and lays them out by song and by album, with their covers. A long recording (a radio show, an audiobook) starts at once, jumps anywhere and picks up where you left it, with −30, +30 and the speed. Drag songs into the playlist (or right click › Add to the playlist): it plays from the top, and each song leaves it once played.\n\nThe radio comes from Radio Browser (radio-browser.info), a free directory kept by its listeners: thousands of stations, by country and genre, only those on https. Keep your favourites with ☆.",
      "library": "Library", "radio": "Radio", "folders": "Folders",
      "view.songs": "Songs", "view.albums": "Albums", "view.artists": "Artists", "view.playlist": "Playlist", "view.radio": "Stations", "view.favs": "Favourites",
      "addFolder": "Add a folder…", "refresh": "Read the folders again",
      "prev": "Previous", "play": "Play", "pause": "Pause", "playPause": "Play / Pause", "next": "Next", "mute": "Mute", "volume": "Volume", "position": "Where it is",
      "back30": "Back 30 seconds", "fwd30": "Forward 30 seconds", "speed": "Speed", "search": "Search", "searchRadio": "Search stations", "country": "Country",
      "shuffle": "Shuffle", "repeat": "Repeat", "repeatOne": "Repeat the song", "close": "Close",
      "colTitle": "Name", "colTime": "Time", "colArtist": "Artist", "colAlbum": "Album", "colAlbums": "Albums", "colSongs": "Songs",
      "colStation": "Station", "colGenre": "Genre", "colCountry": "Country", "colFormat": "Format",
      "unknownArtist": "Unknown artist", "unknownAlbum": "Unknown album", "variousArtists": "Various artists",
      "songs": "{n} songs", "oneSong": "1 song", "albumsCount": "{n} albums", "artistsCount": "{n} artists", "stations": "{n} stations", "oneStation": "1 station",
      "hours": "{h} h {m} min", "minutes": "{m} min",
      "reading": "Reading the tags… {n} of {total}", "loading": "Opening the folders…", "noSongs": "No song here.",
      "playAll": "Play", "resumeAt": "Starts again at {at} of {of}", "live": "Live", "tagline": "Music and radio",
      "fav": "Add to favourites", "unfav": "Remove from favourites", "favsEmpty": "No favourite yet: ☆ next to a station keeps it here.",
      "allCountries": "All countries", "allGenres": "All", "radioSearching": "Looking for stations…", "radioNone": "No station found.",
      "radioHidden": "{n} hidden (this browser doesn't play them)", "radioError": "Radio Browser doesn't answer: try again in a while.", "retry": "Try again",
      "radioSource": "Stations from radio-browser.info",
      "welcomeTitle": "Your music, here", "welcomeText": "Choose a folder of your Files with songs in it: Gleamp lays them out by song and by album.", "orRadio": "Or listen to the radio",
      "missingFolder": "This folder is no longer there: remove it, or give it again.", "removeFolderShort": "Remove from Gleamp",
      "removeFolder": "Remove «{name}» from Gleamp? The files stay where they are.",
      "truncated": "«{name}» has a lot in it: only its first 5000 files are here.", "noAudioIn": "There is no music in «{name}».",
      "cantPlay": "This browser doesn't play «{name}».", "streamError": "«{name}» doesn't answer now.",
      "g.pop": "Pop", "g.rock": "Rock", "g.jazz": "Jazz", "g.classical": "Classical", "g.news": "News", "g.talk": "Talk", "g.dance": "Dance", "g.electronic": "Electronic",
      "g.chillout": "Chillout", "g.ambient": "Ambient", "g.lounge": "Lounge", "g.80s": "80s", "g.90s": "90s", "g.oldies": "Oldies", "g.hiphop": "Hip hop",
      "tab.library": "Library", "tab.radio": "Radio", "tab.search": "Search", "view.folders": "Folders", "recent": "Recently added", "explore": "Explore", "back": "Back", "edit": "Edit", "cancel": "Cancel",
      "searchAll": "Songs, albums, stations", "searchHint": "Write a song, an album, an artist or a radio station.",
      "addStation": "Add a station…", "addStationShort": "Add", "stAdd": "Add a station", "stEdit": "Station", "stUrl": "Address of the stream", "stName": "Name",
      "stHint": "The address of the sound itself (MP3, AAC, Ogg or HLS .m3u8), not the station's website. It must answer on https.",
      "stSave": "Save", "stRemove": "Remove", "stTesting": "Trying it…", "stBadUrl": "This is not a web address.",
      "stPlaylist": "This is a playlist (.pls, .m3u): open it and copy the address it holds.", "stNoAnswer": "Nothing plays at this address (on https): check it and try again.",
      "stCustom": "Your address", "stAdded": "«{name}» is among your favourites.", "stRemoveAsk": "Remove «{name}» from your favourites?",
      "upNext": "Up next", "queueEmpty": "Nothing after this one.",
      "plAdd": "Add to the playlist", "plRemove": "Take out of the playlist", "plClear": "Empty the playlist", "plAdded": "In the playlist: {name}",
      "plEmpty": "The playlist is empty. Drag songs here or onto «Playlist», or right click on a song › Add to the playlist. It plays from the top, and each song leaves it once played.",
      "plEmptyPhone": "The playlist is empty. Hold a song down › Add to the playlist. It plays from the top, and each song leaves it once played.",
      "listen": "Listen", "editStation": "Edit…", "barTop": "Bar on top", "barBottom": "Bar at the bottom",
      "m.library": "Library", "m.playback": "Playback", "m.view": "View"
    }</lang>
    <lang code="it">{
      "name": "Gleamp",
      "description": "La tua musica e le radio di tutto il mondo, in un lettore di vetro.",
      "info": "Dagli le cartelle dei tuoi File con dentro la musica: Gleamp legge i tag dei brani e li mette in ordine per brano e per album, con le copertine. Una registrazione lunga (una trasmissione, un audiolibro) parte subito, salta dove vuoi e riprende da dove l'avevi lasciata, con −30, +30 e la velocità. Trascina i brani nella playlist (o tasto destro › Inserisci in playlist): suona dall'alto, e ogni brano ne esce dopo essere stato suonato.\n\nLa radio arriva da Radio Browser (radio-browser.info), un elenco libero tenuto dai suoi ascoltatori: migliaia di stazioni, per paese e genere, solo quelle in https. Le tue preferite le tieni con ☆.",
      "library": "Libreria", "radio": "Radio", "folders": "Cartelle",
      "view.songs": "Brani", "view.albums": "Album", "view.artists": "Artisti", "view.playlist": "Playlist", "view.radio": "Stazioni", "view.favs": "Preferite",
      "addFolder": "Aggiungi una cartella…", "refresh": "Rileggi le cartelle",
      "prev": "Precedente", "play": "Riproduci", "pause": "Pausa", "playPause": "Riproduci / Pausa", "next": "Successivo", "mute": "Muto", "volume": "Volume", "position": "Dove si trova",
      "back30": "Indietro di 30 secondi", "fwd30": "Avanti di 30 secondi", "speed": "Velocità", "search": "Cerca", "searchRadio": "Cerca stazioni", "country": "Paese",
      "shuffle": "Casuale", "repeat": "Ripeti", "repeatOne": "Ripeti il brano", "close": "Chiudi",
      "colTitle": "Titolo", "colTime": "Durata", "colArtist": "Artista", "colAlbum": "Album", "colAlbums": "Album", "colSongs": "Brani",
      "colStation": "Stazione", "colGenre": "Genere", "colCountry": "Paese", "colFormat": "Formato",
      "unknownArtist": "Artista sconosciuto", "unknownAlbum": "Album sconosciuto", "variousArtists": "Artisti vari",
      "songs": "{n} brani", "oneSong": "1 brano", "albumsCount": "{n} album", "artistsCount": "{n} artisti", "stations": "{n} stazioni", "oneStation": "1 stazione",
      "hours": "{h} h {m} min", "minutes": "{m} min",
      "reading": "Leggo i tag… {n} di {total}", "loading": "Apro le cartelle…", "noSongs": "Nessun brano qui.",
      "playAll": "Riproduci", "resumeAt": "Riprende da {at} di {of}", "live": "In diretta", "tagline": "Musica e radio",
      "fav": "Aggiungi alle preferite", "unfav": "Togli dalle preferite", "favsEmpty": "Ancora nessuna preferita: ☆ accanto a una stazione la tiene qui.",
      "allCountries": "Tutti i paesi", "allGenres": "Tutti", "radioSearching": "Cerco le stazioni…", "radioNone": "Nessuna stazione trovata.",
      "radioHidden": "{n} nascoste (questo browser non le riproduce)", "radioError": "Radio Browser non risponde: riprova fra poco.", "retry": "Riprova",
      "radioSource": "Stazioni da radio-browser.info",
      "welcomeTitle": "La tua musica, qui", "welcomeText": "Scegli una cartella dei tuoi File con dentro dei brani: Gleamp li mette in ordine per brano e per album.", "orRadio": "Oppure ascolta la radio",
      "missingFolder": "Questa cartella non c'è più: toglila, o dagliela di nuovo.", "removeFolderShort": "Togli da Gleamp",
      "removeFolder": "Togliere «{name}» da Gleamp? I file restano dove sono.",
      "truncated": "«{name}» contiene molte cose: qui ci sono solo i primi 5000 file.", "noAudioIn": "In «{name}» non c'è musica.",
      "cantPlay": "Questo browser non riproduce «{name}».", "streamError": "«{name}» ora non risponde.",
      "g.pop": "Pop", "g.rock": "Rock", "g.jazz": "Jazz", "g.classical": "Classica", "g.news": "Notizie", "g.talk": "Parlato", "g.dance": "Dance", "g.electronic": "Elettronica",
      "g.chillout": "Chillout", "g.ambient": "Ambient", "g.lounge": "Lounge", "g.80s": "Anni '80", "g.90s": "Anni '90", "g.oldies": "Successi del passato", "g.hiphop": "Hip hop",
      "tab.library": "Libreria", "tab.radio": "Radio", "tab.search": "Cerca", "view.folders": "Cartelle", "recent": "Aggiunti di recente", "explore": "Esplora", "back": "Indietro", "edit": "Modifica", "cancel": "Annulla",
      "searchAll": "Brani, album, stazioni", "searchHint": "Scrivi un brano, un album, un artista o una radio.",
      "addStation": "Aggiungi una stazione…", "addStationShort": "Aggiungi", "stAdd": "Aggiungi una stazione", "stEdit": "Stazione", "stUrl": "Indirizzo del flusso", "stName": "Nome",
      "stHint": "L'indirizzo del suono vero e proprio (MP3, AAC, Ogg o HLS .m3u8), non il sito della radio. Deve rispondere in https.",
      "stSave": "Salva", "stRemove": "Rimuovi", "stTesting": "Provo l'indirizzo…", "stBadUrl": "Questo non è un indirizzo web.",
      "stPlaylist": "Questa è una playlist (.pls, .m3u): aprila e copia l'indirizzo che contiene.", "stNoAnswer": "A questo indirizzo non suona niente (in https): controllalo e riprova.",
      "stCustom": "Indirizzo tuo", "stAdded": "«{name}» è tra le preferite.", "stRemoveAsk": "Togliere «{name}» dalle preferite?",
      "upNext": "A seguire", "queueEmpty": "Dopo questo, niente.",
      "plAdd": "Inserisci in playlist", "plRemove": "Togli dalla playlist", "plClear": "Svuota la playlist", "plAdded": "Nella playlist: {name}",
      "plEmpty": "La playlist è vuota. Trascina i brani qui o su «Playlist», oppure tasto destro su un brano › Inserisci in playlist. Suona dall'alto, e ogni brano ne esce dopo essere stato suonato.",
      "plEmptyPhone": "La playlist è vuota. Tieni premuto un brano › Inserisci in playlist. Suona dall'alto, e ogni brano ne esce dopo essere stato suonato.",
      "listen": "Ascolta", "editStation": "Modifica…", "barTop": "Barra in alto", "barBottom": "Barra in basso",
      "m.library": "Libreria", "m.playback": "Riproduzione", "m.view": "Vista"
    }</lang>
  </translations>
  <icon><![CDATA[<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 96 96">
    <defs>
      <radialGradient id="gp-orb" cx="48" cy="30" r="54" gradientUnits="userSpaceOnUse"><stop offset="0" stop-color="#f2fdff"/><stop offset=".22" stop-color="#8fdcff"/><stop offset=".6" stop-color="#1e8fe6"/><stop offset="1" stop-color="#0a4795"/></radialGradient>
      <linearGradient id="gp-hi" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff" stop-opacity=".96"/><stop offset="1" stop-color="#fff" stop-opacity=".04"/></linearGradient>
      <linearGradient id="gp-leaf" x1="0" y1="0" x2="1" y2=".6"><stop offset="0" stop-color="#e6ff8a"/><stop offset=".45" stop-color="#7ed84a"/><stop offset="1" stop-color="#23902f"/></linearGradient>
      <radialGradient id="gp-floor" cx="48" cy="89" r="32" gradientUnits="userSpaceOnUse"><stop offset="0" stop-color="#0a3a6e" stop-opacity=".38"/><stop offset="1" stop-color="#0a3a6e" stop-opacity="0"/></radialGradient>
      <radialGradient id="gp-glow" cx="48" cy="70" r="30" gradientUnits="userSpaceOnUse"><stop offset="0" stop-color="#a8f4ff" stop-opacity=".75"/><stop offset="1" stop-color="#a8f4ff" stop-opacity="0"/></radialGradient>
    </defs>
    <ellipse cx="48" cy="89" rx="31" ry="5" fill="url(#gp-floor)"/>
    <circle cx="48" cy="46" r="39" fill="url(#gp-orb)" stroke="#08458c" stroke-width="1.6"/>
    <circle cx="48" cy="46" r="39" fill="url(#gp-glow)"/>
    <g transform="translate(1.6 1.8)" fill="#06386e" opacity=".35"><path d="M36 30 63 24v6.6L36 36.6z"/><rect x="36" y="31" width="4.2" height="27"/><rect x="58.8" y="26" width="4.2" height="26"/><ellipse cx="34.4" cy="58.2" rx="7.2" ry="5.6" transform="rotate(-20 34.4 58.2)"/><ellipse cx="57.2" cy="52.2" rx="7.2" ry="5.6" transform="rotate(-20 57.2 52.2)"/></g>
    <g fill="#fff"><path d="M36 30 63 24v6.6L36 36.6z"/><rect x="36" y="31" width="4.2" height="27"/><rect x="58.8" y="26" width="4.2" height="26"/><ellipse cx="34.4" cy="58.2" rx="7.2" ry="5.6" transform="rotate(-20 34.4 58.2)"/><ellipse cx="57.2" cy="52.2" rx="7.2" ry="5.6" transform="rotate(-20 57.2 52.2)"/></g>
    <path d="M10.5 58c7 17 33 27 56 16 9-4.4 15-11 18.5-18.5-8 9.5-24 16.5-42 14.5-15-1.6-26.5-6.4-32.5-12z" fill="url(#gp-leaf)" stroke="#1d7a27" stroke-width=".8"/>
    <path d="M18 63c9 6.5 22 9.5 35 8.6" fill="none" stroke="#f4ffd0" stroke-width="1.4" stroke-linecap="round" opacity=".8"/>
    <ellipse cx="48" cy="24" rx="27" ry="15.5" fill="url(#gp-hi)"/>
    <circle cx="74" cy="19" r="3.2" fill="#fff" opacity=".85"/><circle cx="80" cy="28" r="1.8" fill="#fff" opacity=".7"/>
  </svg>]]></icon>
  <window width="1060" height="680" bar="none"/>
  <opens types=".mp3 .m4a .m4b .aac .flac .ogg .oga .opus .wav audio/*"/>
  <permissions>
    <files folders="read"/>
    <web connect="*.api.radio-browser.info" media="*"/>
  </permissions>
  <menu>
    <menu label="m.library">
      <item label="addFolder" action="add" icon="folder-plus"/>
      <item label="addStation" action="addStation" icon="plus"/>
      <item label="refresh" action="refresh" icon="refresh"/>
    </menu>
    <menu label="m.playback" icon="play">
      <item label="playPause" action="play" icon="play"/>
      <item label="prev" action="prev" icon="back"/>
      <item label="next" action="next" icon="forward"/>
      <separator/>
      <item label="shuffle" action="shuffle"/>
      <item label="repeat" action="repeat"/>
    </menu>
    <menu label="m.view" icon="view">
      <item label="view.songs" action="v-songs"/>
      <item label="view.albums" action="v-albums"/>
      <item label="view.playlist" action="v-playlist"/>
      <item label="view.radio" action="v-radio"/>
      <item label="view.favs" action="v-favs"/>
    </menu>
  </menu>
  <style><![CDATA[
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
[hidden] { display: none !important; }
#app { height: 100%; display: grid; grid-template-columns: 208px minmax(0, 1fr); grid-template-rows: minmax(0, 1fr) auto auto; grid-template-areas: "side main" "side status" "top top"; }

/* ── the glass bar on top: the round keys, the volume, the display, the search ── */
#top { grid-area: top; display: grid; grid-template-columns: auto minmax(260px, 1fr) auto; align-items: center; gap: 16px; padding: 8px 14px; background: var(--top); border-top: 1px solid var(--top-edge); box-shadow: inset 0 1px 0 var(--hi); }
.player-right { display: flex; align-items: center; gap: 10px; }
.player-tools { display: flex; align-items: center; gap: 4px; }
.side-search { margin: 2px 8px 8px; }
.side-search input { height: 28px; }
.transport { display: flex; align-items: center; gap: 6px; }
.orb { position: relative; display: grid; place-items: center; width: 34px; height: 34px; padding: 0; border-radius: 50%; border: 1px solid var(--orb-edge); background: var(--orb); color: var(--orb-ink); box-shadow: 0 1px 2px rgba(0, 0, 0, .16), inset 0 1px 0 var(--orb-hi); }
.orb::before { content: ""; position: absolute; left: 20%; right: 20%; top: 6%; height: 38%; border-radius: 50% 50% 45% 45%; background: linear-gradient(var(--orb-hi), transparent); pointer-events: none; }
.orb svg { position: relative; width: 14px; height: 14px; fill: currentColor; }
.orb:hover { filter: brightness(1.06) saturate(1.1); }
.orb:active { filter: brightness(.92); transform: translateY(1px); }
.orb-play { width: 44px; height: 44px; border-color: var(--play-edge); background: radial-gradient(70% 45% at 50% 100%, rgba(255, 255, 255, .3), transparent), var(--play); color: var(--sel-text); box-shadow: 0 1px 2px rgba(0, 0, 0, .22), 0 0 0 1px rgba(255, 255, 255, .4), inset 0 1px 0 rgba(255, 255, 255, .45); }
.orb-play svg { width: 17px; height: 17px; filter: drop-shadow(0 1px 1px rgba(0, 0, 0, .25)); }
.js-play .i-pause, .js-play.is-playing .i-play { display: none; }
.js-play.is-playing .i-pause { display: block; }
#app.is-playing .orb-play { box-shadow: 0 1px 2px rgba(0, 0, 0, .22), 0 0 0 1px rgba(255, 255, 255, .4), 0 0 10px var(--glow), inset 0 1px 0 rgba(255, 255, 255, .45); }
.volume { display: flex; align-items: center; gap: 6px; }
.vol-ico { width: 22px; height: 22px; padding: 0; border: 0; background: none; color: var(--muted); display: grid; place-items: center; }
.vol-ico svg { width: 16px; height: 16px; fill: currentColor; }
.vol-ico .w2, .vol-ico.is-low .w2, .vol-ico.is-muted .w1, .vol-ico.is-muted .w2 { opacity: 0; }
.vol-ico .w2 { opacity: 1; }
.vol-ico .x { display: none; }
.vol-ico.is-muted .x { display: block; }
input[type=range] { -webkit-appearance: none; appearance: none; flex: 1; min-width: 0; height: 16px; background: none; margin: 0; --at: .5; }
input[type=range]::-webkit-slider-runnable-track { height: 5px; border-radius: 3px; border: 1px solid var(--lcd-edge); background: linear-gradient(90deg, var(--accent) calc(var(--at) * 100%), var(--gleam-sunken) 0); box-shadow: inset 0 1px 2px rgba(0, 0, 0, .2); }
input[type=range]::-webkit-slider-thumb { -webkit-appearance: none; width: 14px; height: 14px; margin-top: -5.5px; border-radius: 50%; border: 1px solid var(--orb-edge); background: var(--orb); box-shadow: 0 1px 2px rgba(0, 0, 0, .3); }
input[type=range]::-moz-range-track { height: 5px; border-radius: 3px; border: 1px solid var(--lcd-edge); background: var(--gleam-sunken); }
input[type=range]::-moz-range-progress { height: 5px; border-radius: 3px; background: var(--accent); }
input[type=range]::-moz-range-thumb { width: 13px; height: 13px; border-radius: 50%; border: 1px solid var(--orb-edge); background: var(--orb); }

/* the display: what plays, its time and where it is; a long recording gets −30, the speed, +30 */
.lcd { position: relative; display: grid; grid-template-columns: auto minmax(0, 1fr) auto; align-items: center; gap: 10px; height: 60px; max-width: 560px; width: 100%; justify-self: center; padding: 4px 12px 4px 5px; border: 1px solid var(--lcd-edge); border-radius: calc(var(--gleam-radius, 8px) + 1px); background: var(--lcd); color: var(--lcd-text); box-shadow: inset 0 1px 3px rgba(0, 40, 80, .18), 0 1px 0 rgba(255, 255, 255, .8); overflow: hidden; }
.lcd::after { content: ""; position: absolute; inset: 0 0 52% 0; background: linear-gradient(var(--hi), transparent); pointer-events: none; border-radius: 8px 8px 50% 50% / 8px 8px 14px 14px; }
.lcd-art { width: 48px; height: 48px; border-radius: var(--corner); }
#app:not(.has-now) .lcd-art { display: none; }
#app:not(.has-now) .lcd { grid-template-columns: minmax(0, 1fr); text-align: center; }
.lcd-body { min-width: 0; text-align: center; }
.lcd-title { font-weight: 600; font-size: 13px; line-height: 1.25; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
#app:not(.has-now) .lcd-title { font-size: 17px; font-weight: 300; letter-spacing: .06em; text-shadow: 0 0 10px var(--glow); }
.lcd-sub { color: var(--lcd-muted); font-size: 11.5px; line-height: 1.25; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
.lcd-time { display: grid; grid-template-columns: minmax(52px, auto) minmax(0, 1fr) minmax(52px, auto); align-items: center; gap: 6px; font-size: 10.5px; color: var(--lcd-muted); font-variant-numeric: tabular-nums; margin-top: 2px; }
.lcd-time .js-cur { text-align: right; }
.lcd-time .js-left { text-align: left; }
#app:not(.has-now) .lcd-time { display: none; }
.seek { --at: 0; position: relative; height: 7px; border-radius: 4px; border: 1px solid var(--lcd-edge); background: var(--gleam-sunken); box-shadow: inset 0 1px 2px rgba(0, 0, 0, .18); cursor: pointer; touch-action: none; }
.seek::before { content: ""; position: absolute; inset: 0 auto 0 0; width: calc(var(--at) * 100%); border-radius: 3px; background: var(--fill); }
.seek i { position: absolute; top: 50%; left: calc(var(--at) * 100%); width: 11px; height: 11px; margin: -5.5px 0 0 -5.5px; border-radius: 50%; border: 1px solid var(--orb-edge); background: var(--orb); box-shadow: 0 1px 2px rgba(0, 0, 0, .3); }
#app.is-live .seek { cursor: default; }
#app.is-live .seek::before { width: 100%; background: repeating-linear-gradient(90deg, color-mix(in srgb, var(--gleam-accent) 50%, transparent) 0 6px, color-mix(in srgb, var(--gleam-accent) 18%, transparent) 6px 12px); }
#app.is-live.is-playing .seek::before { animation: flow 1.2s linear infinite; background-size: 24px 100%; }
#app.is-live .seek i { display: none; }
#app.is-live .js-left { color: #e0453c; font-weight: 600; }
@keyframes flow { to { background-position: 24px 0; } }
.lcd-tools { display: flex; gap: 3px; }
.lcd-btn { position: relative; z-index: 1; min-width: 30px; height: 22px; padding: 0 6px; border: 1px solid var(--chip-edge); border-radius: var(--pill); background: var(--chip); color: var(--lcd-text); font-size: 11px; font-variant-numeric: tabular-nums; }
.long-only, .live-only { display: none; }
#app.is-long .long-only, #app.is-live .live-only { display: inline-block; }
.lcd-btn.is-on, .js-fav.is-on { color: #e8a400; }
.search { position: relative; display: flex; align-items: center; }
.search svg { position: absolute; left: 9px; width: 13px; height: 13px; fill: var(--muted); pointer-events: none; }
.search input { width: 100%; height: 26px; padding: 0 10px 0 28px; border: 1px solid var(--chip-edge); border-radius: var(--pill); background: var(--gleam-surface); color: var(--text); font: inherit; box-shadow: inset 0 1px 2px rgba(0, 0, 0, .15); outline: none; }
:root[data-scheme="dark"] .search input { background: var(--gleam-sunken); }
.search input:focus { border-color: var(--accent); box-shadow: var(--gleam-focus); }

/* ── the side: the library, the radio, the folders; the picture of what plays at its foot ── */
#side { grid-area: side; display: flex; flex-direction: column; min-height: 0; overflow: auto; padding: 8px 0 0; background: var(--side); border-right: 1px solid var(--line); }
#side h3 { margin: 10px 14px 3px; font-size: 10.5px; letter-spacing: .08em; text-transform: uppercase; color: var(--side-head); }
.src { display: flex; align-items: center; gap: 7px; width: calc(100% - 12px); margin: 0 6px; padding: 4px 8px; border: 0; border-radius: var(--corner); background: none; text-align: left; white-space: nowrap; }
.src .label { overflow: hidden; text-overflow: ellipsis; }
.src:hover { background: var(--gleam-hover); }
#side .src.is-on, #side .src.is-on:hover { background: var(--sel); color: var(--sel-text); box-shadow: inset 0 1px 0 var(--hi), 0 1px 1px rgba(0, 40, 90, .25); }
.src.is-missing { opacity: .55; text-decoration: line-through; }
.src.add { color: var(--muted); }
.folder-row { position: relative; }
.folder-x { position: absolute; right: 10px; top: 50%; width: 18px; height: 18px; margin-top: -9px; padding: 0; border: 0; border-radius: 50%; background: rgba(0, 0, 0, .12); color: inherit; line-height: 1; opacity: 0; }
.folder-row:hover .folder-x, .folder-x:focus-visible { opacity: 1; }
.ico { flex: none; width: 16px; height: 16px; border-radius: 4px; background: center / 16px no-repeat; }
.ico-note { background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3E%3Cdefs%3E%3ClinearGradient id='a' x1='0' y1='0' x2='0' y2='1'%3E%3Cstop offset='0' stop-color='%2368c4ff'/%3E%3Cstop offset='1' stop-color='%231a6fd0'/%3E%3C/linearGradient%3E%3C/defs%3E%3Crect width='16' height='16' rx='4' fill='url(%23a)'/%3E%3Cpath d='M6.5 3.5v6.2A2 2 0 1 0 8 11.6V6l3.5-.8V3z' fill='%23fff'/%3E%3C/svg%3E"); }
.ico-album { background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3E%3Cdefs%3E%3CradialGradient id='a' cx='.4' cy='.35' r='.7'%3E%3Cstop offset='0' stop-color='%23fff'/%3E%3Cstop offset='.5' stop-color='%23c9d9e6'/%3E%3Cstop offset='1' stop-color='%23869cb0'/%3E%3C/radialGradient%3E%3C/defs%3E%3Ccircle cx='8' cy='8' r='7.5' fill='url(%23a)'/%3E%3Ccircle cx='8' cy='8' r='2.2' fill='%233d8fe0'/%3E%3Ccircle cx='8' cy='8' r='.8' fill='%23fff'/%3E%3C/svg%3E"); }
.ico-artist { background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3E%3Cdefs%3E%3ClinearGradient id='a' x1='0' y1='0' x2='0' y2='1'%3E%3Cstop offset='0' stop-color='%2394e07a'/%3E%3Cstop offset='1' stop-color='%23329b3e'/%3E%3C/linearGradient%3E%3C/defs%3E%3Crect width='16' height='16' rx='4' fill='url(%23a)'/%3E%3Ccircle cx='8' cy='6' r='2.6' fill='%23fff'/%3E%3Cpath d='M3 14c.6-3 2.6-4.3 5-4.3s4.4 1.3 5 4.3z' fill='%23fff'/%3E%3C/svg%3E"); }
.ico-resume { background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3E%3Cdefs%3E%3ClinearGradient id='a' x1='0' y1='0' x2='0' y2='1'%3E%3Cstop offset='0' stop-color='%23ffd36b'/%3E%3Cstop offset='1' stop-color='%23e08a12'/%3E%3C/linearGradient%3E%3C/defs%3E%3Crect width='16' height='16' rx='4' fill='url(%23a)'/%3E%3Cpath d='M8 3.2A4.8 4.8 0 1 1 3.2 8h1.6A3.2 3.2 0 1 0 8 4.8V6.5L5.3 4 8 1.5z' fill='%23fff'/%3E%3C/svg%3E"); }
.ico-playlist { background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3E%3Cdefs%3E%3ClinearGradient id='a' x1='0' y1='0' x2='0' y2='1'%3E%3Cstop offset='0' stop-color='%23ff9ad5'/%3E%3Cstop offset='1' stop-color='%23b4469a'/%3E%3C/linearGradient%3E%3C/defs%3E%3Crect width='16' height='16' rx='4' fill='url(%23a)'/%3E%3Cpath d='M3.2 4.6h6.6M3.2 7.6h6.6M3.2 10.6h3.8' stroke='%23fff' stroke-width='1.4' stroke-linecap='round'/%3E%3Cpath d='M11.6 6.4v4.3a1.6 1.6 0 1 1-1.1-1.5V5.6l2.6-.7v1.3z' fill='%23fff'/%3E%3C/svg%3E"); }
.ico-radio { background-image: var(--radio-ico); }
.ico-star { background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3E%3Cdefs%3E%3ClinearGradient id='a' x1='0' y1='0' x2='0' y2='1'%3E%3Cstop offset='0' stop-color='%23ffe27a'/%3E%3Cstop offset='1' stop-color='%23f0a300'/%3E%3C/linearGradient%3E%3C/defs%3E%3Cpath d='m8 1 2.1 4.4 4.8.6-3.5 3.3.9 4.7L8 11.7 3.7 14l.9-4.7L1.1 6l4.8-.6z' fill='url(%23a)' stroke='%23b37400' stroke-width='.6'/%3E%3C/svg%3E"); }
.ico-folder { background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3E%3Cdefs%3E%3ClinearGradient id='a' x1='0' y1='0' x2='0' y2='1'%3E%3Cstop offset='0' stop-color='%23ffe59a'/%3E%3Cstop offset='1' stop-color='%23e9b23a'/%3E%3C/linearGradient%3E%3C/defs%3E%3Cpath d='M1 4.5C1 3.7 1.7 3 2.5 3h3.3l1.4 1.5h6.3c.8 0 1.5.7 1.5 1.5v6.5c0 .8-.7 1.5-1.5 1.5h-11C1.7 14 1 13.3 1 12.5z' fill='url(%23a)' stroke='%23c08a1c' stroke-width='.6'/%3E%3C/svg%3E"); }
.ico-plus { background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3E%3Ccircle cx='8' cy='8' r='7' fill='none' stroke='%237b91a6' stroke-width='1.2'/%3E%3Cpath d='M8 4.5v7M4.5 8h7' stroke='%237b91a6' stroke-width='1.4'/%3E%3C/svg%3E"); }
.side-art { margin: auto 10px 10px; width: calc(100% - 20px); aspect-ratio: 1; border-radius: var(--corner); flex: none; -webkit-box-reflect: below 2px linear-gradient(transparent 87%, var(--reflect)); margin-bottom: 16%; }
#app:not(.has-now) .side-art { visibility: hidden; }

/* covers: the picture, or a glass tile in the album's colour */
.cover { --hue: 200; position: relative; display: block; overflow: hidden; background: linear-gradient(140deg, hsl(var(--hue) 75% 72%), hsl(calc(var(--hue) + 35) 70% 42%)); box-shadow: 0 1px 3px rgba(0, 0, 0, .3); }
.cover:not(.has-pic)::before { content: "♫"; position: absolute; inset: 0; display: grid; place-items: center; color: rgba(255, 255, 255, .9); font-size: min(46cqw, 60px); text-shadow: 0 1px 3px rgba(0, 0, 0, .25); container-type: inline-size; }
.cover::after { content: ""; position: absolute; inset: 0 0 50% 0; background: linear-gradient(var(--hi-cover), transparent); pointer-events: none; }
.cover.has-pic::after { opacity: .35; }
.cover img { display: block; width: 100%; height: 100%; object-fit: cover; }
.cover.is-station { background: linear-gradient(140deg, #fff, color-mix(in srgb, #fff 80%, var(--gleam-accent))); }
.cover.is-station:not(.has-pic)::before { content: "📻"; }
.cover.is-station img { object-fit: contain; padding: 8%; }
.lcd-art.cover:not(.has-pic)::before { font-size: 20px; }

/* ── the list: rows drawn as they show ── */
#main { grid-area: main; display: flex; flex-direction: column; min-width: 0; min-height: 0; background: var(--even); }
#tabs, #mini, #sheet { display: none; }
.list { flex: 1; min-height: 0; display: flex; flex-direction: column; }
.table { flex: 1; min-height: 0; display: flex; flex-direction: column; }
.thead, .tr { display: grid; grid-template-columns: 22px minmax(0, 2.2fr) 76px minmax(0, 1.4fr) minmax(0, 1.5fr); align-items: center; }
.is-artists .thead, .is-artists .tr { grid-template-columns: 22px minmax(0, 3fr) 90px 90px; }
.is-radio .thead, .is-radio .tr, .is-favs .thead, .is-favs .tr { grid-template-columns: 30px minmax(0, 2.4fr) minmax(0, 1.6fr) 54px 120px; }
.thead { flex: none; height: 22px; background: var(--head); border-bottom: 1px solid var(--line); color: var(--muted); font-size: 11.5px; }
.th { height: 100%; display: flex; align-items: center; padding: 0 8px; border: 0; border-right: 1px solid var(--line); background: none; text-align: left; white-space: nowrap; overflow: hidden; }
button.th:hover { background: var(--gleam-hover); }
.th[data-dir]::after { content: "▲"; margin-left: auto; font-size: 8px; color: var(--accent); }
.th[data-dir="down"]::after { content: "▼"; }
.th.c-time { justify-content: flex-end; }
.th.c-time[data-dir]::after { margin-left: 4px; }
.rows { position: relative; flex: 1; min-height: 0; overflow: auto; outline: none; }
.spacer { width: 1px; }
.tr { position: absolute; left: 0; right: 0; height: 22px; background: var(--even); cursor: default; user-select: none; }
.tr.odd { background: var(--odd); }
.td { padding: 0 8px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
.td.c-time { text-align: right; font-variant-numeric: tabular-nums; color: var(--muted); }
.td.c-artist, .td.c-album, .td.c-tags, .td.c-cc, .td.c-format { color: var(--muted); }
.tr.is-selected { background: var(--sel-soft); }
.rows:focus .tr.is-selected { background: var(--sel); color: var(--sel-text); }
.rows:focus .tr.is-selected .td { color: inherit; }
.tr.is-now .c-now::before { content: ""; display: block; width: 12px; height: 12px; margin: 0 auto; background: var(--accent); -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 12 12'%3E%3Cpath d='M1 4h2.5L6.5 1v10L3.5 8H1z' fill='%23000'/%3E%3Cpath d='M8 3.5a3.5 3.5 0 0 1 0 5M9.5 2a5.5 5.5 0 0 1 0 8' stroke='%23000' fill='none' stroke-width='1.1'/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 12 12'%3E%3Cpath d='M1 4h2.5L6.5 1v10L3.5 8H1z' fill='%23000'/%3E%3Cpath d='M8 3.5a3.5 3.5 0 0 1 0 5M9.5 2a5.5 5.5 0 0 1 0 8' stroke='%23000' fill='none' stroke-width='1.1'/%3E%3C/svg%3E") center / contain no-repeat; }
.rows:focus .tr.is-selected.is-now .c-now::before { background: var(--sel-text); }
.tr.is-now .c-title { font-weight: 600; }
.tr.has-resume .c-time { color: #d17a00; }
.c-star { display: flex; justify-content: center; }
.star { width: 22px; height: 20px; padding: 0; border: 0; background: none; color: var(--muted); font-size: 14px; line-height: 1; }
.star.is-on { color: #f0a300; text-shadow: 0 0 6px rgba(255, 190, 40, .6); }
.td.c-title { display: flex; align-items: center; gap: 6px; }
.logo { flex: none; width: 16px; height: 16px; border-radius: 3px; overflow: hidden; background: #fff; box-shadow: 0 0 0 1px rgba(0, 0, 0, .08); }
.logo:empty { background: var(--radio-ico) center / 16px no-repeat; box-shadow: none; opacity: .55; }
.logo img { width: 100%; height: 100%; object-fit: contain; display: block; }
.c-title .name { min-width: 0; overflow: hidden; text-overflow: ellipsis; }
.none { padding: 30px 20px; text-align: center; color: var(--muted); }
.crumb { display: flex; align-items: center; gap: 6px; padding: 7px 12px; color: var(--muted); }
.crumb-back { padding: 0; border: 0; background: none; color: var(--accent); }
.crumb strong { color: var(--text); font-weight: 600; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.album-head { flex: none; display: flex; gap: 16px; align-items: flex-end; padding: 14px 16px 22px; background: linear-gradient(var(--odd), var(--even)); border-bottom: 1px solid var(--line); }
.album-head .cover { width: 132px; height: 132px; border-radius: var(--corner); flex: none; -webkit-box-reflect: below 2px linear-gradient(transparent 87%, var(--reflect)); }
.album-head .crumb { padding: 0 0 4px; }
.album-text { min-width: 0; }
.album-text h2 { margin: 0 0 2px; font-size: 20px; font-weight: 600; }
.album-text p { margin: 0 0 2px; }
.muted { color: var(--muted); }
.small { font-size: 11.5px; }
.pill-btn { margin-top: 8px; height: 28px; padding: 0 16px; border: 1px solid var(--play-edge); border-radius: var(--pill); background: var(--gleam-primary); color: var(--sel-text); font-weight: 600; text-shadow: 0 -1px 0 rgba(0, 0, 0, .2); box-shadow: inset 0 1px 0 var(--hi), 0 1px 2px rgba(0, 40, 90, .25); }
.pill-btn:hover { filter: brightness(1.07); }
.link-btn { border: 0; background: none; color: var(--accent); padding: 0; text-decoration: underline; text-underline-offset: 2px; }

/* the albums, as covers with their reflection */
.grid { flex: 1; min-height: 0; overflow: auto; display: grid; grid-template-columns: repeat(auto-fill, minmax(132px, 1fr)); gap: 30px 18px; align-content: start; padding: 18px 18px 40px; }
.album { display: flex; flex-direction: column; gap: 2px; min-width: 0; padding: 0; border: 0; background: none; text-align: center; }
.album .art { width: 100%; aspect-ratio: 1; border-radius: var(--corner); margin-bottom: 15%; -webkit-box-reflect: below 2px linear-gradient(transparent 87%, var(--reflect)); transition: transform .15s; }
.album:hover .art { transform: translateY(-2px); }
.album:focus-visible { outline: 2px solid var(--accent); outline-offset: 4px; border-radius: var(--corner); }
.album-name { font-weight: 600; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
.album-artist { color: var(--muted); font-size: 11.5px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }

/* the radio's tools: the country and the genres */
#radio-tools { flex: none; display: flex; align-items: center; gap: 10px; padding: 7px 10px; border-bottom: 1px solid var(--line); background: var(--odd); }
#cc { height: 24px; max-width: 180px; border: 1px solid var(--chip-edge); border-radius: var(--pill); padding: 0 8px; background: var(--chip); color: var(--text); font: inherit; }
#genres { display: flex; gap: 4px; overflow-x: auto; scrollbar-width: none; }
.chip { flex: none; height: 22px; padding: 0 10px; border: 1px solid var(--chip-edge); border-radius: var(--pill); background: var(--chip); font-size: 11.5px; white-space: nowrap; }
.chip.is-on { border-color: transparent; background: var(--sel); color: var(--sel-text); }

/* the first time: bubbles rising behind a glass orb */
.welcome { position: relative; flex: 1; display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 6px; padding: 30px; overflow: hidden; text-align: center; background: radial-gradient(120% 90% at 50% 110%, color-mix(in srgb, var(--gleam-accent) 30%, transparent), transparent 60%), var(--even); }
.welcome h2 { margin: 14px 0 0; font-size: 22px; font-weight: 300; }
.welcome p { margin: 0 0 8px; max-width: 360px; color: var(--muted); }
.welcome-orb { width: 92px; height: 92px; border-radius: 50%; border: 1px solid var(--play-edge); background: radial-gradient(70% 45% at 50% 100%, rgba(255, 255, 255, .3), transparent), var(--play); box-shadow: 0 6px 18px var(--glow), inset 0 1px 0 rgba(255, 255, 255, .45); position: relative; }
.welcome-orb::before { content: ""; position: absolute; left: 20%; right: 20%; top: 6%; height: 38%; border-radius: 50%; background: linear-gradient(rgba(255, 255, 255, .6), transparent); }
.welcome-orb::after { content: "♫"; position: absolute; inset: 0; display: grid; place-items: center; color: var(--sel-text); font-size: 42px; text-shadow: 0 2px 4px rgba(0, 40, 100, .5); }
.bubbles i { position: absolute; bottom: -40px; width: 22px; height: 22px; border-radius: 50%; background: radial-gradient(circle at 35% 30%, rgba(255, 255, 255, .95), color-mix(in srgb, var(--gleam-accent) 35%, transparent) 45%, color-mix(in srgb, var(--gleam-accent) 15%, transparent) 70%); box-shadow: inset 0 0 0 1px rgba(255, 255, 255, .5); }
.bubbles i:nth-child(1) { left: 8%; width: 14px; height: 14px; animation-delay: -2s; }
.bubbles i:nth-child(2) { left: 18%; width: 30px; height: 30px; animation-delay: -6s; }
.bubbles i:nth-child(3) { left: 29%; width: 12px; height: 12px; animation-delay: -1s; }
.bubbles i:nth-child(4) { left: 42%; width: 20px; height: 20px; animation-delay: -9s; }
.bubbles i:nth-child(5) { left: 57%; width: 16px; height: 16px; animation-delay: -4s; }
.bubbles i:nth-child(6) { left: 68%; width: 34px; height: 34px; animation-delay: -11s; }
.bubbles i:nth-child(7) { left: 79%; width: 12px; height: 12px; animation-delay: -7s; }
.bubbles i:nth-child(8) { left: 88%; width: 24px; height: 24px; animation-delay: -3s; }
.bubbles i:nth-child(9) { left: 95%; width: 10px; height: 10px; animation-delay: -8s; }
@media (prefers-reduced-motion: no-preference) {
  html:not([data-motion="reduced"]) .bubbles i { animation: rise 13s linear infinite; }
}
@keyframes rise { 0% { transform: translate(0, 0); opacity: 0; } 10% { opacity: 1; } 50% { transform: translate(14px, -260px); } 100% { transform: translate(-6px, -560px); opacity: 0; } }

/* ── the foot: shuffle and repeat, how many, what it is reading ── */
#status { grid-area: status; display: flex; justify-content: space-between; align-items: center; gap: 12px; height: 24px; padding: 0 12px; border-top: 1px solid var(--line); background: var(--even); color: var(--muted); font-size: 11.5px; }
.status-left { display: flex; gap: 4px; padding-left: 8px; }
.mini-btn { width: 28px; height: 20px; padding: 0; border: 1px solid var(--chip-edge); border-radius: var(--corner); background: var(--chip); color: var(--muted); display: grid; place-items: center; }
.mini-btn svg { width: 14px; height: 14px; fill: none; stroke: currentColor; stroke-width: 1.5; stroke-linecap: round; stroke-linejoin: round; }
.mini-btn.is-on { color: var(--accent); border-color: var(--accent); box-shadow: inset 0 0 6px var(--glow); }
.js-repeat { position: relative; }
.js-repeat.is-one::after { content: "1"; position: absolute; right: 3px; bottom: 0; font-size: 8px; font-weight: 700; color: var(--accent); }
#count { text-align: left; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
#reading { padding: 0 10px; white-space: nowrap; }

/* ── pages a phone has (the desktop has the side for them), the station's window, the edit of a favourite ── */
#phead, #bnav, #seg { display: none; }
.page { flex: 1; min-height: 0; overflow: auto; padding-bottom: 18px; }
.page h3 { margin: 20px 16px 8px; font-size: 18px; font-weight: 600; }
.home-rows { margin: 12px 12px 0; border: 1px solid var(--line); border-radius: var(--gleam-radius); background: var(--gleam-surface); overflow: hidden; }
.home-row { display: grid; grid-template-columns: 30px minmax(0, 1fr) auto 12px; align-items: center; gap: 12px; width: 100%; min-height: 50px; padding: 0 14px; border: 0; border-bottom: 1px solid var(--line); background: none; font-size: 16px; text-align: left; }
.home-row:last-child { border-bottom: 0; }
.home-row:active { background: var(--gleam-hover); }
.home-row .ico { width: 28px; height: 28px; background-size: 28px; border-radius: 7px; }
.home-row .count { color: var(--muted); font-size: 14px; font-variant-numeric: tabular-nums; }
.home-row .chev { color: var(--muted); font-size: 18px; }
.home-row.is-missing .label { opacity: .55; text-decoration: line-through; }
.home-row .row-x { width: 30px; height: 30px; padding: 0; border: 0; border-radius: 50%; background: var(--gleam-sunken); color: var(--muted); font-size: 18px; line-height: 1; }
.home-row.is-action { grid-template-columns: 30px minmax(0, 1fr); color: var(--accent); }
.carousel { display: flex; gap: 14px; overflow-x: auto; padding: 0 16px 6px; scroll-padding: 0 16px; scroll-snap-type: x mandatory; scrollbar-width: none; }
.carousel .album { flex: none; width: 124px; scroll-snap-align: start; }
.tiles { display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 18px 12px; padding: 14px; }
.tile { position: relative; min-width: 0; }
.tile-play { display: flex; flex-direction: column; align-items: center; gap: 6px; width: 100%; padding: 0; border: 0; background: none; font-size: 12.5px; text-align: center; }
.tile .cover, .tile .add-box { width: 100%; aspect-ratio: 1; border-radius: var(--gleam-radius); }
.tile .add-box { display: grid; place-items: center; border: 2px dashed var(--line); color: var(--muted); font-size: 34px; font-weight: 300; }
.tile .name { width: 100%; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.tile.is-now .cover { box-shadow: 0 0 0 3px var(--accent), 0 0 14px var(--glow); }
.tile-more { position: absolute; top: 4px; right: 4px; width: 26px; height: 26px; padding: 0; border: 0; border-radius: 50%; background: rgba(0, 0, 0, .38); color: #fff; font-size: 15px; line-height: 1; }
.srow { display: grid; grid-template-columns: 44px minmax(0, 1fr); align-items: center; gap: 12px; width: 100%; padding: 6px 16px; border: 0; background: none; text-align: left; }
.srow:active { background: var(--gleam-hover); }
.srow > .cover, .srow > .logo-box { width: 44px; height: 44px; border-radius: var(--corner); }
.srow > .logo-box { display: grid; place-items: center; background: #fff; box-shadow: 0 0 0 1px var(--line); overflow: hidden; }
.srow > .logo-box img { width: 100%; height: 100%; object-fit: contain; }
.srow > .logo-box:empty { background: var(--radio-ico) center / 24px no-repeat var(--gleam-sunken); }
.srow .t { font-size: 15px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
.srow .s { color: var(--muted); font-size: 13px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
.srow.is-now .t { color: var(--accent); font-weight: 600; }
.search-page .search { margin: 12px; }
.edit { flex: none; margin-left: auto; padding: 0 4px; border: 0; background: none; color: var(--accent); font-size: 11.5px; opacity: 0; }
.tr:hover .edit, .tr.is-selected .edit, .edit:focus-visible { opacity: 1; }
.rows:focus .tr.is-selected .edit { color: var(--sel-text); }
.station-dialog { width: min(440px, calc(100vw - 24px)); }
.station-dialog h2 { margin: 0 0 12px; font-size: 17px; }
.station-dialog .hint { margin: 4px 0 0; color: var(--muted); font-size: 12px; }
.station-dialog .st-error { margin: 8px 0 0; color: var(--gleam-danger); font-size: 12.5px; }
.station-dialog .actions { display: flex; gap: 8px; margin-top: 14px; }
.station-dialog .spacer { flex: 1; }
.station-dialog input[readonly] { opacity: .7; }

/* ── a phone: a head with ‹ and the page's name, the page, what plays, three tabs at the bottom ── */
@media (max-width: 640px) and (min-height: 301px) {
  #app { grid-template-columns: minmax(0, 1fr); grid-template-rows: auto minmax(0, 1fr) auto auto; grid-template-areas: "phead" "main" "mini" "bnav"; }
  #side, #status, #top, .crumb { display: none; }
  #phead { grid-area: phead; display: grid; grid-template-columns: 44px minmax(0, 1fr) 44px; align-items: center; height: 46px; padding: 0 2px; background: var(--gleam-surface); border-bottom: 1px solid var(--line); }
  #phead h1 { margin: 0; font-size: 17px; font-weight: 600; text-align: center; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
  .ph-btn { width: 42px; height: 42px; padding: 0; border: 0; background: none; color: var(--accent); font-size: 30px; font-weight: 300; line-height: 1; }
  .ph-btn[hidden] { display: block !important; visibility: hidden; }
  #bnav { grid-area: bnav; display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); padding: 2px 6px env(safe-area-inset-bottom); background: var(--top); border-top: 1px solid var(--top-edge); }
  #bnav button { display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 2px; height: 52px; padding: 0; border: 0; background: none; color: var(--muted); font-size: 11px; }
  #bnav svg { width: 24px; height: 24px; fill: currentColor; }
  #bnav button.is-on { color: var(--accent); }
  #bnav button.is-on svg { filter: drop-shadow(0 0 6px var(--glow)); }
  #seg { display: flex; flex: none; margin: 10px 12px 4px; padding: 3px; border: 1px solid var(--line); border-radius: var(--pill); background: var(--gleam-sunken); }
  #seg[hidden] { display: none; }
  #seg button { flex: 1; height: 32px; border: 0; border-radius: var(--pill); background: none; color: var(--muted); font-size: 14px; }
  #seg button.is-on { background: var(--sel); color: var(--sel-text); box-shadow: 0 1px 2px rgba(0, 0, 0, .2); }
  .thead { display: none; }
  .tr { height: 54px; grid-template-columns: 26px minmax(0, 1fr) auto !important; grid-template-rows: 1fr 1fr; padding: 6px 12px 6px 4px; border-bottom: 1px solid var(--line); background: var(--even) !important; }
  .tr .c-now { grid-row: 1 / 3; }
  .tr .c-title, .tr .c-star + .c-title { grid-column: 2; grid-row: 1; font-size: 15px; padding: 0 6px; }
  .tr .c-time { grid-column: 3; grid-row: 1; }
  .tr .c-artist, .tr .c-tags { grid-column: 2 / 4; grid-row: 2; padding: 0 6px; }
  .tr .c-album, .tr .c-cc, .tr .c-format { display: none; }
  .is-artists .tr .c-time + .c-time { display: none; }
  .tr .c-star { grid-row: 1 / 3; }
  .tr.is-selected, .rows:focus .tr.is-selected { background: var(--sel-soft) !important; color: inherit; }
  .grid { grid-template-columns: repeat(auto-fill, minmax(140px, 1fr)); gap: 22px 14px; padding: 14px; }
  #radio-tools { flex-direction: column; align-items: stretch; gap: 6px; border-bottom: 0; background: none; padding: 6px 12px; }
  #cc { max-width: none; height: 34px; font-size: 15px; }
  .chip { height: 30px; font-size: 13px; }
  .album-head { align-items: center; padding: 12px; }
  .album-head .cover { width: 96px; height: 96px; }
  .album-text h2 { font-size: 18px; }
  .search input { height: 38px; font-size: 16px; }
  #mini { grid-area: mini; position: relative; display: grid; grid-template-columns: 44px minmax(0, 1fr) auto auto; align-items: center; gap: 10px; padding: 7px 12px; background: var(--top); border-top: 1px solid var(--top-edge); touch-action: none; }
  #app:not(.has-now) #mini { display: none; }
  .mini-art { width: 44px; height: 44px; border-radius: var(--corner); }
  .mini-text { min-width: 0; padding: 0; border: 0; background: none; text-align: left; transform: translateX(var(--dx, 0)); transition: transform .15s; }
  #mini.is-dragging .mini-text { transition: none; }
  .mini-text .js-title { font-weight: 600; font-size: 14px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
  .mini-text .js-sub { color: var(--muted); font-size: 12.5px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
  #mini .orb { width: 40px; height: 40px; }
  #mini .orb-play { width: 44px; height: 44px; }
  #mini .js-seek { position: absolute; left: 0; right: 0; top: -1px; height: 3px; border: 0; border-radius: 0; box-shadow: none; background: transparent; }
  #mini .js-seek i { display: none; }
  #sheet { position: fixed; inset: 0; z-index: 5; display: flex; flex-direction: column; align-items: center; gap: 12px; padding: 6px 22px calc(22px + env(safe-area-inset-bottom)); background: radial-gradient(130% 70% at 50% 0%, color-mix(in srgb, var(--gleam-accent) 30%, transparent), transparent 70%), var(--bg); transform: translateY(100%); visibility: hidden; transition: transform .25s ease, visibility 0s .25s; touch-action: none; }
  #app.sheet-open #sheet { transform: translateY(var(--dy, 0)); visibility: visible; transition: transform .25s ease; }
  #sheet.is-dragging { transition: none !important; }
  .sheet-close { flex: none; align-self: stretch; height: 34px; border: 0; background: none; color: var(--muted); font-size: 22px; }
  .sheet-close::before { content: ""; display: block; width: 40px; height: 5px; margin: 0 auto 2px; border-radius: 3px; background: var(--line); }
  .sheet-art { flex: none; width: min(76vw, 42vh); aspect-ratio: 1; border-radius: var(--gleam-radius, 10px); -webkit-box-reflect: below 3px linear-gradient(transparent 87%, var(--reflect)); margin-bottom: calc(min(76vw, 42vh) * .12); }
  .sheet-art.cover:not(.has-pic)::before { font-size: 90px; }
  #app.queue-open .sheet-art { display: none; }
  .sheet-queue { align-self: stretch; flex: 1; min-height: 0; overflow: auto; touch-action: pan-y; border: 1px solid var(--line); border-radius: var(--gleam-radius); background: var(--gleam-surface); padding: 4px 0; }
  .sheet-queue .srow { grid-template-columns: minmax(0, 1fr); padding: 8px 14px; }
  .sheet-queue .none { padding: 24px; }
  #sheet .js-title { font-size: 18px; font-weight: 600; text-align: center; max-width: 100%; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
  #sheet .js-sub { color: var(--muted); text-align: center; max-width: 100%; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
  #sheet .lcd-time { width: 100%; font-size: 12px; grid-template-columns: minmax(56px, auto) minmax(0, 1fr) minmax(56px, auto); }
  #sheet .seek { height: 9px; touch-action: none; }
  #sheet .seek i { width: 18px; height: 18px; margin: -9px 0 0 -9px; }
  .sheet-keys { display: flex; align-items: center; gap: 22px; }
  .sheet-keys .orb { width: 50px; height: 50px; }
  .sheet-keys .orb-play { width: 64px; height: 64px; }
  .sheet-keys .orb svg { width: 20px; height: 20px; }
  .sheet-keys .orb-play svg { width: 24px; height: 24px; }
  .sheet-row { display: flex; align-items: center; justify-content: center; gap: 16px; }
  .sheet-row .mini-btn { width: 44px; height: 32px; border-radius: var(--pill); }
  .sheet-row .mini-btn svg { width: 18px; height: 18px; }
  #app.is-live .sheet-row .mini-btn { visibility: hidden; }
  .up-next { height: 32px; padding: 0 16px; border: 1px solid var(--chip-edge); border-radius: var(--pill); background: var(--chip); font-size: 13px; }
  #app.queue-open .up-next { border-color: transparent; background: var(--sel); color: var(--sel-text); }
  .sheet-tools { display: flex; gap: 8px; }
  .sheet-tools .lcd-btn { height: 32px; min-width: 48px; font-size: 13px; }
}


/* ── a computer: the keys at the top of the side, under the search ── */
.side-player { margin: 4px 8px 10px; padding: 12px 0 18px; border-bottom: 1px solid var(--line); }
.side-player .transport { justify-content: center; gap: 16px; }
.side-player .orb { width: 38px; height: 38px; }
.side-player .orb-play { width: 50px; height: 50px; }
.side-player .orb-play svg { width: 19px; height: 19px; }
.top-keys { display: none; }
.player-right { display: flex; align-items: center; gap: 10px; }
.player-tools { display: flex; gap: 2px; }
#top .mini-btn { width: 30px; height: 28px; border-color: transparent; background: none; }
#top .mini-btn svg { width: 16px; height: 16px; }
#top .mini-btn.is-on { border-color: var(--accent); background: var(--gleam-accent-soft); }
#top .volume { width: 120px; }

/* ── at the foot, what plays: a row of the window, aligned to the left — the picture, the title, who and the album,
   the time along; a long recording's −30, speed, +30 and a station's ☆ at the right ── */
#top { grid-template-columns: minmax(0, 1fr) auto; gap: 18px; padding: 8px 16px 9px; background: var(--gleam-surface); border-top: 1px solid var(--line); box-shadow: none; }
#top .lcd { max-width: none; width: 100%; height: auto; justify-self: stretch; grid-template-columns: 48px minmax(0, 1fr) auto; gap: 12px; padding: 0; border: 0; border-radius: 0; background: none; box-shadow: none; color: var(--text); overflow: visible; }
#top .lcd::after { display: none; }
#top .lcd-art { width: 48px; height: 48px; }
#top .lcd-body { text-align: left; display: grid; gap: 1px; }
#top .lcd-title { font-size: 13.5px; }
#top .lcd-sub { color: var(--muted); font-size: 12px; }
#top .lcd-time { grid-template-columns: auto minmax(0, 1fr) auto; gap: 8px; margin-top: 3px; color: var(--muted); font-size: 11px; }
#top .lcd-time .js-cur { text-align: left; }
#top .seek { height: 4px; border: 0; background: color-mix(in srgb, var(--gleam-border) 75%, transparent); box-shadow: none; }
#top .seek::before { background: var(--gleam-primary); }
#top .seek i { width: 10px; height: 10px; margin: -5px 0 0 -5px; }
#app.is-live #top .seek::before { background: repeating-linear-gradient(90deg, color-mix(in srgb, var(--gleam-accent) 50%, transparent) 0 6px, color-mix(in srgb, var(--gleam-accent) 18%, transparent) 6px 12px); }
#app:not(.has-now) #top .lcd { grid-template-columns: minmax(0, 1fr); text-align: left; }
#app:not(.has-now) #top .lcd-title { font-size: 14px; font-weight: 600; letter-spacing: 0; text-shadow: none; }
#top .lcd-tools { align-self: center; gap: 4px; }
#top .lcd-btn { height: 26px; min-width: 38px; }


/* ── a short window (any width: it wins over the phone's layout): the mini player. Always the same block — the cover
   (one of glass when nothing plays), what plays, the time, the keys with shuffle, repeat and the volume at their right;
   a lower or narrower window makes it smaller, never different ── */
@media (max-height: 300px) {
  #app { grid-template-columns: minmax(0, 1fr); grid-template-rows: minmax(0, 1fr); grid-template-areas: "top"; }
  #side, #main, #status, #phead, #bnav, #mini, #sheet { display: none !important; }
  #top { --art: clamp(48px, min(calc(100vh - 32px), 28vw), 150px); --t: 16px; --s: 13px; --o: 36px; --p: 44px; --mt: 5px; --mk: 7px;
    grid-template-columns: var(--art) minmax(0, 1fr) auto; grid-template-rows: auto auto auto auto;
    grid-template-areas: "art title tools" "art sub sub" "art time time" "art keys right"; align-content: center;
    column-gap: clamp(8px, 2.6vw, 18px); row-gap: 1px; padding: clamp(4px, 4vh, 14px) clamp(10px, 3vw, 20px); border-top: 0;
    background: radial-gradient(80% 120% at 0% 50%, color-mix(in srgb, var(--gleam-accent) 10%, transparent), transparent 70%), var(--gleam-surface); }
  #top .lcd, #top .lcd-body { display: contents; }
  #top .lcd-art { grid-area: art; width: var(--art); height: var(--art); align-self: center; border-radius: var(--gleam-radius, 8px); }
  #top .lcd-art.cover:not(.has-pic)::before { font-size: calc(var(--art) * .36); }
  #top .lcd-title, #app:not(.has-now) #top .lcd-title { grid-area: title; align-self: end; min-width: 0; font-size: var(--t); }
  #top .lcd-sub { grid-area: sub; min-width: 0; font-size: var(--s); }
  #top .lcd-time, #app:not(.has-now) #top .lcd-time { display: grid; grid-area: time; margin-top: var(--mt); }
  #app:not(.has-now) #top .lcd-time { visibility: hidden; } /* nothing plays: its place stays */
  #top .lcd-tools { grid-area: tools; align-self: end; }
  #top .top-keys { grid-area: keys; display: flex; align-items: center; justify-self: start; gap: calc(var(--o) * .28); margin-top: var(--mk); }
  #top .top-keys .orb { width: var(--o); height: var(--o); }
  #top .top-keys .orb-play { width: var(--p); height: var(--p); }
  #top .player-right { grid-area: right; align-self: center; gap: 8px; margin-top: var(--mk); }
  #top .volume { width: clamp(70px, 14vw, 120px); }
  #app:not(.has-now) #top .lcd-art { display: grid; place-items: center; border: 1px solid color-mix(in srgb, var(--gleam-accent) 40%, transparent);
    background: radial-gradient(80% 55% at 50% 0%, rgba(255, 255, 255, .55), transparent 70%), linear-gradient(160deg, color-mix(in srgb, var(--gleam-accent) 45%, #fff), var(--gleam-accent)); }
  #app:not(.has-now) #top .lcd-art::after { content: "♫"; color: #fff; font-size: calc(var(--art) * .42); line-height: 1; text-shadow: 0 1px 3px rgba(0, 0, 0, .25); }
}
/* narrower: the buttons of long recordings go (−30, the speed, +30), the keys a little smaller */
@media (max-height: 300px) and (max-width: 520px) {
  #top { --o: 32px; --p: 40px; }
  #top .lcd-tools { display: none; }
}
/* narrower still: the volume is its key alone (a click mutes) */
@media (max-height: 300px) and (max-width: 460px) {
  #top .volume { width: auto; }
  #top .volume #vol { display: none; }
  #top .player-right { gap: 2px; }
  #top .mini-btn { width: 26px; }
}
/* lower: smaller letters and keys */
@media (max-height: 200px) {
  #top { --t: 14.5px; --s: 12px; --o: 30px; --p: 38px; --mt: 3px; --mk: 4px; row-gap: 0; }
}
@media (max-height: 130px) {
  #top { --t: 13.5px; --s: 11.5px; --o: 26px; --p: 32px; --mt: 1px; --mk: 2px; }
}
/* the lowest a window gets: no room for a second line */
@media (max-height: 100px) {
  #top { grid-template-areas: "art title tools" "art time time" "art keys right"; grid-template-rows: auto auto auto; }
  #top .lcd-sub { display: none; }
}


/* ── a computer, the whole window: the bar of what plays on top, if one chose it (a right click on the bar) ── */
@media (min-width: 641px) and (min-height: 301px) {
  #app.bar-top { grid-template-rows: auto minmax(0, 1fr) auto; grid-template-areas: "top top" "side main" "side status"; }
  #app.bar-top #top { border-top: 0; border-bottom: 1px solid var(--line); }
}


/* ── menus, dragging, the columns one chooses ── */
.tr, .album, .tile { -webkit-touch-callout: none; }
#side .src.is-drop { background: var(--sel-soft); box-shadow: inset 0 0 0 2px var(--accent); }
.drop-line { position: absolute; left: 0; right: 0; z-index: 2; height: 2px; margin-top: -1px; background: var(--accent); pointer-events: none; }
@media (min-width: 641px) {
  #list .table .thead, #list .table .tr { grid-template-columns: var(--cols); }
  .table[data-hide~="c-time"] .c-time, .table[data-hide~="c-artist"] .c-artist, .table[data-hide~="c-album"] .c-album,
  .table[data-hide~="c-tags"] .c-tags, .table[data-hide~="c-cc"] .c-cc, .table[data-hide~="c-format"] .c-format { display: none; }
}
]]></style>
  <body><![CDATA[
<div id="app">
  <header id="phead">
    <button type="button" class="ph-btn" id="ph-back" data-act="back" data-tt="back">‹</button>
    <h1 id="ph-title"></h1>
    <button type="button" class="ph-btn" id="ph-act">+</button>
  </header>
  <header id="top">
    <div class="lcd" id="lcd">
      <div class="lcd-art js-art"></div>
      <div class="lcd-body">
        <div class="lcd-title js-title">Gleamp</div>
        <div class="lcd-sub js-sub"></div>
        <div class="lcd-time"><span class="js-cur"></span><div class="seek js-seek" tabindex="0" role="slider" data-tt="position"><i></i></div><span class="js-left"></span></div>
      </div>
      <div class="lcd-tools">
        <button type="button" class="lcd-btn long-only" data-act="back30" data-tt="back30">−30</button>
        <button type="button" class="lcd-btn long-only js-speed" data-act="speed" data-tt="speed">1×</button>
        <button type="button" class="lcd-btn long-only" data-act="fwd30" data-tt="fwd30">+30</button>
        <button type="button" class="lcd-btn live-only js-fav" data-act="fav">☆</button>
      </div>
    </div>
    <div class="transport top-keys">
      <button type="button" class="orb" data-act="prev" data-tt="prev"><svg viewBox="0 0 16 16"><path d="M3 2h2v12H3zM14 2v12L6 8z"/></svg></button>
      <button type="button" class="orb orb-play js-play" data-act="play" data-tt="play"><svg class="i-play" viewBox="0 0 16 16"><path d="M4 2.2v11.6c0 .6.6.9 1.1.6l9-5.8c.5-.3.5-.9 0-1.2l-9-5.8C4.6 1.3 4 1.6 4 2.2z"/></svg><svg class="i-pause" viewBox="0 0 16 16"><rect x="3" y="2" width="3.6" height="12" rx="1"/><rect x="9.4" y="2" width="3.6" height="12" rx="1"/></svg></button>
      <button type="button" class="orb" data-act="next" data-tt="next"><svg viewBox="0 0 16 16"><path d="M11 2h2v12h-2zM2 2v12l8-6z"/></svg></button>
    </div>
    <div class="player-right">
    <div class="player-tools">
      <button type="button" class="mini-btn js-shuffle" id="shuffle" data-act="shuffle" data-tt="shuffle"><svg viewBox="0 0 16 16"><path d="M1.5 4.5h2.6c3.4 0 4.4 7 7.8 7h2.6M1.5 11.5h2.6c1.4 0 2.3-1.2 3-2.6M10.7 6.1c.4-.9.9-1.6 1.2-1.6h2.6M12.5 2.5l2 2-2 2M12.5 9.5l2 2-2 2"/></svg></button>
      <button type="button" class="mini-btn js-repeat" id="repeat" data-act="repeat" data-tt="repeat"><svg viewBox="0 0 16 16"><path d="M2.5 8V6.5a2 2 0 0 1 2-2h9M11.5 2.5l2 2-2 2M13.5 8v1.5a2 2 0 0 1-2 2h-9M4.5 13.5l-2-2 2-2"/></svg></button>
    </div>
    <div class="volume">
      <button type="button" class="vol-ico" id="mute" data-act="mute" data-tt="mute"><svg viewBox="0 0 16 16"><path d="M1.5 5.5h3l4-3.5v12l-4-3.5h-3z"/><path class="w1" d="M10.6 5.3a3.6 3.6 0 0 1 0 5.4l-.9-.9a2.4 2.4 0 0 0 0-3.6z"/><path class="w2" d="M12.4 3.4a6.2 6.2 0 0 1 0 9.2l-.9-.9a4.9 4.9 0 0 0 0-7.4z"/><path class="x" d="m10.2 5.6.8-.8 1.9 1.9 1.9-1.9.8.8L13.7 7.5l1.9 1.9-.8.8-1.9-1.9-1.9 1.9-.8-.8 1.9-1.9z"/></svg></button>
      <input type="range" id="vol" min="0" max="1" step="0.01" data-tt="volume">
    </div>
    </div>
  </header>

  <nav id="side">
    <label class="search side-search"><svg viewBox="0 0 16 16"><path d="M6.5 1a5.5 5.5 0 0 1 4.4 8.8l3.8 3.8-1.1 1.1-3.8-3.8A5.5 5.5 0 1 1 6.5 1zm0 1.6a3.9 3.9 0 1 0 0 7.8 3.9 3.9 0 0 0 0-7.8z"/></svg><input type="search" id="q" autocomplete="off" spellcheck="false" data-tt="search"></label>
    <div class="side-player">
    <div class="transport">
      <button type="button" class="orb" data-act="prev" data-tt="prev"><svg viewBox="0 0 16 16"><path d="M3 2h2v12H3zM14 2v12L6 8z"/></svg></button>
      <button type="button" class="orb orb-play js-play" data-act="play" data-tt="play"><svg class="i-play" viewBox="0 0 16 16"><path d="M4 2.2v11.6c0 .6.6.9 1.1.6l9-5.8c.5-.3.5-.9 0-1.2l-9-5.8C4.6 1.3 4 1.6 4 2.2z"/></svg><svg class="i-pause" viewBox="0 0 16 16"><rect x="3" y="2" width="3.6" height="12" rx="1"/><rect x="9.4" y="2" width="3.6" height="12" rx="1"/></svg></button>
      <button type="button" class="orb" data-act="next" data-tt="next"><svg viewBox="0 0 16 16"><path d="M11 2h2v12h-2zM2 2v12l8-6z"/></svg></button>
    </div>
    </div>
    <h3 data-t="library"></h3>
    <button type="button" class="src" data-view="songs"><span class="ico ico-note"></span><span class="label" data-t="view.songs"></span></button>
    <button type="button" class="src" data-view="albums"><span class="ico ico-album"></span><span class="label" data-t="view.albums"></span></button>
    <button type="button" class="src" data-view="playlist"><span class="ico ico-playlist"></span><span class="label" data-t="view.playlist"></span></button>
    <h3 data-t="radio"></h3>
    <button type="button" class="src" data-view="radio"><span class="ico ico-radio"></span><span class="label" data-t="view.radio"></span></button>
    <button type="button" class="src" data-view="favs"><span class="ico ico-star"></span><span class="label" data-t="view.favs"></span></button>
    <button type="button" class="src add" data-act="addStation"><span class="ico ico-plus"></span><span class="label" data-t="addStation"></span></button>
    <h3 data-t="folders"></h3>
    <div id="folders"></div>
    <button type="button" class="src add" data-act="add"><span class="ico ico-plus"></span><span class="label" data-t="addFolder"></span></button>
  </nav>

  <main id="main">
    <div id="seg" hidden><button type="button" data-act="seg-favs" data-t="view.favs"></button><button type="button" data-act="seg-radio" data-t="explore"></button></div>
    <div id="radio-tools" hidden><select id="cc" data-tt="country"></select><div id="genres"></div></div>
    <div id="list" class="list"></div>
  </main>

  <nav id="bnav">
    <button type="button" data-tab="library"><svg viewBox="0 0 24 24"><path d="M9 3.5v11.1A3.5 3.5 0 1 0 11 17.8V8.3l8-1.8V13a3.5 3.5 0 1 0 2 3.2V1.9z"/></svg><span data-t="tab.library"></span></button>
    <button type="button" data-tab="radio"><svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="2.6"/><path d="M6.3 17.7a8 8 0 0 1 0-11.4l1.4 1.4a6 6 0 0 0 0 8.6zm11.4 0-1.4-1.4a6 6 0 0 0 0-8.6l1.4-1.4a8 8 0 0 1 0 11.4zM3.5 20.5a12 12 0 0 1 0-17l1.4 1.4a10 10 0 0 0 0 14.2zm17 0-1.4-1.4a10 10 0 0 0 0-14.2l1.4-1.4a12 12 0 0 1 0 17z"/></svg><span data-t="tab.radio"></span></button>
    <button type="button" data-tab="search"><svg viewBox="0 0 24 24"><path d="M10 2.5a7.5 7.5 0 0 1 6 12l5.3 5.3-1.6 1.6-5.3-5.3A7.5 7.5 0 1 1 10 2.5zm0 2.2a5.3 5.3 0 1 0 0 10.6 5.3 5.3 0 0 0 0-10.6z"/></svg><span data-t="tab.search"></span></button>
  </nav>

  <footer id="status">
    <span id="count"></span>
    <span id="reading"></span>
  </footer>

  <div id="mini">
    <div class="mini-art js-art"></div>
    <button type="button" class="mini-text" data-act="sheet"><div class="js-title"></div><div class="js-sub"></div></button>
    <button type="button" class="orb orb-play js-play" data-act="play" data-tt="play"><svg class="i-play" viewBox="0 0 16 16"><path d="M4 2.2v11.6c0 .6.6.9 1.1.6l9-5.8c.5-.3.5-.9 0-1.2l-9-5.8C4.6 1.3 4 1.6 4 2.2z"/></svg><svg class="i-pause" viewBox="0 0 16 16"><rect x="3" y="2" width="3.6" height="12" rx="1"/><rect x="9.4" y="2" width="3.6" height="12" rx="1"/></svg></button>
    <button type="button" class="orb" data-act="next" data-tt="next"><svg viewBox="0 0 16 16"><path d="M11 2h2v12h-2zM2 2v12l8-6z"/></svg></button>
    <div class="seek js-seek"><i></i></div>
  </div>

  <div id="sheet" role="dialog">
    <button type="button" class="sheet-close" data-act="sheet" data-tt="close">⌄</button>
    <div class="sheet-queue" id="queue" hidden></div>
    <div class="sheet-art js-art"></div>
    <div class="js-title"></div>
    <div class="js-sub"></div>
    <div class="lcd-time"><span class="js-cur"></span><div class="seek js-seek" tabindex="0" role="slider" data-tt="position"><i></i></div><span class="js-left"></span></div>
    <div class="sheet-keys">
      <button type="button" class="orb" data-act="prev" data-tt="prev"><svg viewBox="0 0 16 16"><path d="M3 2h2v12H3zM14 2v12L6 8z"/></svg></button>
      <button type="button" class="orb orb-play js-play" data-act="play" data-tt="play"><svg class="i-play" viewBox="0 0 16 16"><path d="M4 2.2v11.6c0 .6.6.9 1.1.6l9-5.8c.5-.3.5-.9 0-1.2l-9-5.8C4.6 1.3 4 1.6 4 2.2z"/></svg><svg class="i-pause" viewBox="0 0 16 16"><rect x="3" y="2" width="3.6" height="12" rx="1"/><rect x="9.4" y="2" width="3.6" height="12" rx="1"/></svg></button>
      <button type="button" class="orb" data-act="next" data-tt="next"><svg viewBox="0 0 16 16"><path d="M11 2h2v12h-2zM2 2v12l8-6z"/></svg></button>
    </div>
    <div class="sheet-row">
      <button type="button" class="mini-btn js-shuffle" data-act="shuffle" data-tt="shuffle"><svg viewBox="0 0 16 16"><path d="M1.5 4.5h2.6c3.4 0 4.4 7 7.8 7h2.6M1.5 11.5h2.6c1.4 0 2.3-1.2 3-2.6M10.7 6.1c.4-.9.9-1.6 1.2-1.6h2.6M12.5 2.5l2 2-2 2M12.5 9.5l2 2-2 2"/></svg></button>
      <button type="button" class="up-next" data-act="queue" data-t="upNext"></button>
      <button type="button" class="mini-btn js-repeat" data-act="repeat" data-tt="repeat"><svg viewBox="0 0 16 16"><path d="M2.5 8V6.5a2 2 0 0 1 2-2h9M11.5 2.5l2 2-2 2M13.5 8v1.5a2 2 0 0 1-2 2h-9M4.5 13.5l-2-2 2-2"/></svg></button>
    </div>
    <div class="sheet-tools">
      <button type="button" class="lcd-btn long-only" data-act="back30" data-tt="back30">−30</button>
      <button type="button" class="lcd-btn long-only js-speed" data-act="speed" data-tt="speed">1×</button>
      <button type="button" class="lcd-btn long-only" data-act="fwd30" data-tt="fwd30">+30</button>
      <button type="button" class="lcd-btn live-only js-fav" data-act="fav">☆</button>
    </div>
  </div>
</div>
<dialog class="gleam-dialog station-dialog" id="station">
  <div class="form" id="st-form">
    <h2 id="st-title"></h2>
    <label class="field"><span data-t="stUrl"></span><input type="text" id="st-url" inputmode="url" placeholder="https://…" autocomplete="off" autocapitalize="off" spellcheck="false" required></label>
    <label class="field"><span data-t="stName"></span><input type="text" id="st-name" maxlength="80" autocomplete="off"></label>
    <p class="hint" data-t="stHint"></p>
    <p class="st-error" id="st-error" hidden></p>
    <div class="actions"><button type="button" class="btn is-danger" id="st-remove" data-t="stRemove"></button><span class="spacer"></span><button type="button" class="btn" id="st-cancel" data-t="cancel"></button><button type="button" class="btn is-primary" id="st-save" data-t="stSave"></button></div>
  </div>
</dialog>
<audio id="au" preload="metadata"></audio>
]]></body>
  <script><![CDATA[
(async () => {
    'use strict';

    const $ = (s, root = document) => root.querySelector(s);
    const $$ = (s, root = document) => [...root.querySelectorAll(s)];
    const T = (k, v) => gleam.t(k, v);
    const el = (tag, cls, text) => { const e = document.createElement(tag); if (cls) e.className = cls; if (text != null) e.textContent = text; return e; };
    const collator = new Intl.Collator(gleam.lang, { numeric: true, sensitivity: 'base' });
    const cmp = (a, b) => collator.compare(a || '\uffff', b || '\uffff');
    const phone = matchMedia('(max-width: 640px) and (min-height: 301px)'); // a short window is the mini player, whatever its width
    // the theme's look: glass where its windows shine, flat where they don't (Flat, Neon, Amber, Universe)
    const probe = el('button', 'btn is-primary');
    probe.hidden = true;
    document.body.append(probe);
    const gloss = () => {
        const root = document.documentElement;
        root.dataset.gloss = getComputedStyle(root).getPropertyValue('--win-gloss').trim() === 'none' ? 'off' : 'on';
        root.style.setProperty('--sel-text', getComputedStyle(probe).color); // the words on the theme's main button
    };
    gloss();
    document.getElementById('gleam-theme')?.addEventListener('load', gloss); // another theme
    new MutationObserver(gloss).observe(document.documentElement, { attributes: true, attributeFilter: ['data-scheme'] }); // light, dark
    // the texts of the page, in the user's language
    $$('[data-t]').forEach((e) => { e.textContent = T(e.dataset.t); });
    $$('[data-tt]').forEach((e) => { e.title = T(e.dataset.tt); e.setAttribute('aria-label', e.title); });

    // ── Tags: read from the first bytes of each file (and its last ones, when they are needed) ─────────────
    // MP3 (ID3v2.2/2.3/2.4, ID3v1, Xing/Info/VBRI or the bit rate), M4A (moov: mvhd, ilst), FLAC (STREAMINFO,
    // comments, PICTURE), Ogg Vorbis and Opus (comments, the last page's granule), WAV (fmt, data, LIST INFO).
    // A picture is never kept: only where it is in the file (p: [start, end, type]), read when it is shown.
    const dec = { latin1: new TextDecoder('latin1'), utf8: new TextDecoder('utf-8'), le: new TextDecoder('utf-16le'), be: new TextDecoder('utf-16be') };
    const u16 = (b, o) => (b[o] << 8) | b[o + 1];
    const u24 = (b, o) => (b[o] << 16) | (b[o + 1] << 8) | b[o + 2];
    const u32 = (b, o) => ((b[o] << 24) >>> 0) + ((b[o + 1] << 16) | (b[o + 2] << 8) | b[o + 3]);
    const le32 = (b, o) => (b[o] | (b[o + 1] << 8) | (b[o + 2] << 16) | (b[o + 3] << 24)) >>> 0;
    const syncsafe = (b, o) => ((b[o] & 0x7f) << 21) | ((b[o + 1] & 0x7f) << 14) | ((b[o + 2] & 0x7f) << 7) | (b[o + 3] & 0x7f);
    const str = (b, o, n) => dec.latin1.decode(b.subarray(o, o + n));
    const HEAD = 131072;

    async function bytes(file, start, end) {
        return new Uint8Array(await gleam.files.read(file, 'arrayBuffer', { start, end }));
    }
    /** The bytes of a file a piece at a time: what was read already is used again, the rest is asked for. */
    function source(file, head) {
        let buf = head;
        let base = 0;
        return {
            size: file.size,
            async at(start, len) {
                len = Math.max(0, Math.min(len, file.size - start));
                if (start >= base && start + len <= base + buf.length) return buf.subarray(start - base, start - base + len);
                buf = await bytes(file, start, Math.min(file.size, start + Math.max(len, 65536)));
                base = start;
                return buf.subarray(0, len);
            },
        };
    }

    async function readTags(file) {
        const head = await bytes(file, 0, Math.min(file.size, HEAD));
        const src = source(file, head);
        let tags = {};
        if (str(head, 0, 3) === 'ID3' || (head[0] === 0xff && (head[1] & 0xe0) === 0xe0)) tags = await mp3(file, src, head);
        else if (str(head, 0, 4) === 'fLaC') tags = await flac(src);
        else if (str(head, 0, 4) === 'OggS') tags = await ogg(file, src);
        else if (str(head, 4, 4) === 'ftyp') tags = await mp4(src);
        else if (str(head, 0, 4) === 'RIFF' && str(head, 8, 4) === 'WAVE') tags = wav(head);
        // the numbers as numbers: «3/12» → 3, «2007-05-01» → 2007, «(17)Rock» → Rock
        const out = {};
        for (const k of ['t', 'a', 'aa', 'al', 'g']) if (tags[k]) out[k] = String(tags[k]).replace(/\s+/g, ' ').trim().slice(0, 200);
        if (out.g) out.g = out.g.replace(/^\(\d+\)/, '').trim() || undefined;
        for (const k of ['n', 'dn']) { const n = parseInt(tags[k], 10); if (n > 0 && n < 1000) out[k] = n; }
        const y = String(tags.y || '').match(/\d{4}/);
        if (y) out.y = +y[0];
        if (tags.d > 0 && Number.isFinite(tags.d)) out.d = Math.round(tags.d * 10) / 10;
        else if (tags.len > 0) out.d = Math.round(tags.len / 100) / 10; // TLEN: milliseconds
        if (tags.p) out.p = tags.p;
        return out;
    }

    // ── MP3 ──
    const ID3 = { TIT2: 't', TT2: 't', TPE1: 'a', TP1: 'a', TPE2: 'aa', TP2: 'aa', TALB: 'al', TAL: 'al', TRCK: 'n', TRK: 'n', TPOS: 'dn', TPA: 'dn', TYER: 'y', TYE: 'y', TDRC: 'y', TCON: 'g', TCO: 'g', TLEN: 'len', APIC: 'pic', PIC: 'pic' };
    /** A text of ID3: 0 Latin-1, 1 UTF-16 with its BOM, 2 UTF-16BE, 3 UTF-8; its first value. */
    function id3Text(b, enc) {
        let s;
        if (enc === 1 || enc === 2) {
            const bom = b[0] === 0xff && b[1] === 0xfe ? 'le' : b[0] === 0xfe && b[1] === 0xff ? 'be' : null;
            const from = enc === 1 && bom ? 2 : 0;
            const even = b.subarray(from, from + ((b.length - from) & ~1));
            s = (enc === 2 || bom === 'be' ? dec.be : dec.le).decode(even);
        } else s = (enc === 3 ? dec.utf8 : dec.latin1).decode(b);
        return s.split('\0')[0].trim();
    }
    function id3(h) {
        const ver = h[3];
        const flags = h[5];
        const end = 10 + syncsafe(h, 6);
        const tags = {};
        let o = 10;
        if (flags & 0x40) o += ver === 3 ? u32(h, 10) + 4 : syncsafe(h, 10); // an extended header
        const v22 = ver === 2;
        const head = v22 ? 6 : 10;
        while (o + head <= Math.min(end, h.length)) {
            const id = str(h, o, v22 ? 3 : 4);
            if (!/^[A-Z0-9]{3,4}$/.test(id)) break; // the padding
            let size = v22 ? u24(h, o + 3) : ver === 4 ? syncsafe(h, o + 4) : u32(h, o + 4);
            const fl = v22 ? 0 : u16(h, o + 8);
            let start = o + head;
            if (size <= 0 || start + size > end) break;
            const next = start + size;
            if (ver === 4 && (fl & 0x0001)) { start += 4; size -= 4; } // a data length before the frame
            const packed = ver === 3 ? fl & 0x00c0 : ver === 4 ? fl & 0x000c : 0; // compressed or encrypted: skipped
            const key = ID3[id];
            if (key === 'pic') { if (!tags.p && !packed && !(flags & 0x80)) tags.p = id3Picture(h, start, size, v22); }
            else if (key && !packed && next <= h.length && !tags[key]) {
                const v = id3Text(h.subarray(start + 1, start + size), h[start]);
                if (v) tags[key] = v;
            }
            o = next;
        }
        return { tags, end: end + (ver === 4 && (flags & 0x10) ? 10 : 0) };
    }
    function id3Picture(h, start, size, v22) {
        const stop = start + size;
        const enc = h[start];
        let o = start + 1;
        let type;
        if (v22) { type = str(h, o, 3).toLowerCase() === 'png' ? 'image/png' : 'image/jpeg'; o += 3; }
        else {
            let e = o;
            while (e < h.length && h[e]) e++;
            type = str(h, o, e - o).toLowerCase() || 'image/jpeg';
            if (!type.includes('/')) type = 'image/' + type.replace('jpg', 'jpeg');
            o = e + 1;
        }
        o += 1; // what the picture is (front cover…)
        if (enc === 1 || enc === 2) { while (o + 1 < h.length && (h[o] || h[o + 1])) o += 2; o += 2; } else { while (o < h.length && h[o]) o++; o += 1; }
        return o < stop && o < h.length ? [o, stop, type] : null;
    }
    const BR = [
        [0, 32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448], // MPEG 1, layer I
        [0, 32, 48, 56, 64, 80, 96, 112, 128, 160, 192, 224, 256, 320, 384], // MPEG 1, layer II
        [0, 32, 40, 48, 56, 64, 80, 96, 112, 128, 160, 192, 224, 256, 320], // MPEG 1, layer III
        [0, 32, 48, 56, 64, 80, 96, 112, 128, 144, 160, 176, 192, 224, 256], // MPEG 2 and 2.5, layer I
        [0, 8, 16, 24, 32, 40, 48, 56, 64, 80, 96, 112, 128, 144, 160], // MPEG 2 and 2.5, layers II and III
    ];
    const SR = { 3: [44100, 48000, 32000], 2: [22050, 24000, 16000], 0: [11025, 12000, 8000] };
    /** The length of the sound, from the first frame: the frames Xing (or VBRI) counted, or the bit rate. */
    function mpeg(b, o, audioBytes) {
        for (let i = o, max = Math.min(b.length - 48, o + 65536); i < max; i++) {
            if (b[i] !== 0xff || (b[i + 1] & 0xe0) !== 0xe0) continue;
            const ver = (b[i + 1] >> 3) & 3;
            const layer = (b[i + 1] >> 1) & 3;
            const bri = b[i + 2] >> 4;
            const sri = (b[i + 2] >> 2) & 3;
            const mode = b[i + 3] >> 6;
            if (ver === 1 || layer === 0 || bri === 0 || bri === 15 || sri === 3) continue;
            const v1 = ver === 3;
            const l = 4 - layer;
            const kbps = BR[v1 ? l - 1 : l === 1 ? 3 : 4][bri];
            const sr = SR[ver][sri];
            const spf = l === 1 ? 384 : l === 3 && !v1 ? 576 : 1152;
            const x = i + 4 + (l === 3 ? (v1 ? (mode === 3 ? 17 : 32) : (mode === 3 ? 9 : 17)) : 0);
            const tag = str(b, x, 4);
            if ((tag === 'Xing' || tag === 'Info') && (b[x + 7] & 1)) return (u32(b, x + 8) * spf) / sr;
            if (str(b, i + 36, 4) === 'VBRI') return (u32(b, i + 36 + 14) * spf) / sr;
            return (audioBytes * 8) / (kbps * 1000);
        }
        return 0;
    }
    function id3v1(b) {
        if (b.length < 128 || str(b, 0, 3) !== 'TAG') return {};
        const s = (o, n) => dec.latin1.decode(b.subarray(o, o + n)).replace(/\0.*$/s, '').trim();
        const t = { t: s(3, 30), a: s(33, 30), al: s(63, 30), y: s(93, 4) };
        if (b[125] === 0 && b[126]) t.n = b[126];
        return t;
    }
    async function mp3(file, src, head) {
        let tags = {};
        let start = 0;
        if (str(head, 0, 3) === 'ID3') ({ tags, end: start } = id3(head));
        const tail = file.size > 128 ? await bytes(file, -128) : new Uint8Array();
        const v1 = id3v1(tail);
        const audio = file.size - start - (v1.t !== undefined ? 128 : 0);
        const b = await src.at(start, 8192);
        tags.d = mpeg(b, 0, audio);
        for (const k of ['t', 'a', 'al', 'y', 'n']) if (!tags[k] && v1[k]) tags[k] = v1[k];
        return tags;
    }

    // ── FLAC and Ogg (Vorbis comments) ──
    const VC = { TITLE: 't', ARTIST: 'a', ALBUMARTIST: 'aa', 'ALBUM ARTIST': 'aa', ALBUM: 'al', TRACKNUMBER: 'n', DISCNUMBER: 'dn', DATE: 'y', YEAR: 'y', GENRE: 'g' };
    function comments(b, tags) {
        let o = 4 + le32(b, 0);
        const n = le32(b, o);
        o += 4;
        for (let i = 0; i < n && o + 4 <= b.length; i++) {
            const len = le32(b, o);
            o += 4;
            if (o + len > b.length) break;
            const s = dec.utf8.decode(b.subarray(o, o + len));
            o += len;
            const eq = s.indexOf('=');
            const key = eq > 0 ? VC[s.slice(0, eq).toUpperCase()] : null;
            if (key && !tags[key] && s.slice(eq + 1).trim()) tags[key] = s.slice(eq + 1).trim();
        }
    }
    async function flac(src) {
        const tags = {};
        let o = 4;
        for (let k = 0, last = false; k < 64 && !last && o + 4 <= src.size; k++) {
            const hd = await src.at(o, 4);
            last = !!(hd[0] & 0x80);
            const type = hd[0] & 0x7f;
            const len = u24(hd, 1);
            const body = o + 4;
            if (type === 0) {
                const si = await src.at(body, 18);
                const sr = (si[10] << 12) | (si[11] << 4) | (si[12] >> 4);
                const total = (si[13] & 0x0f) * 4294967296 + u32(si, 14);
                if (sr) tags.d = total / sr;
            } else if (type === 4 && len < 1 << 20) comments(await src.at(body, len), tags);
            else if (type === 6 && !tags.p) {
                const b = await src.at(body, Math.min(len, 4096));
                let p = 4;
                const ml = u32(b, p);
                p += 4;
                const type2 = str(b, p, ml) || 'image/jpeg';
                p += ml;
                p += 4 + u32(b, p) + 16;
                const size = u32(b, p);
                p += 4;
                if (p <= b.length) tags.p = [body + p, body + p + size, type2];
            }
            o = body + len;
        }
        return tags;
    }
    async function ogg(file, src) {
        const tags = {};
        const packets = [];
        let parts = [];
        let o = 0;
        let total = 0;
        for (let page = 0; page < 64 && packets.length < 2 && o + 27 <= src.size && total < 1 << 20; page++) {
            const ph = await src.at(o, 27 + 255);
            if (str(ph, 0, 4) !== 'OggS') break;
            const lacing = ph.subarray(27, 27 + ph[26]);
            const len = lacing.reduce((a, x) => a + x, 0);
            const body = await src.at(o + 27 + lacing.length, len);
            let p = 0;
            for (const n of lacing) {
                parts.push(body.subarray(p, p + n));
                p += n;
                if (n < 255) {
                    const packet = new Uint8Array(parts.reduce((a, x) => a + x.length, 0));
                    parts.reduce((at, x) => { packet.set(x, at); return at + x.length; }, 0);
                    packets.push(packet);
                    parts = [];
                }
            }
            o += 27 + lacing.length + len;
            total += len;
        }
        const [id, com] = packets;
        if (!id) return tags;
        const opus = str(id, 0, 8) === 'OpusHead';
        const rate = opus ? 48000 : le32(id, 12);
        const skip = opus ? id[10] | (id[11] << 8) : 0;
        if (com) {
            if (opus && str(com, 0, 8) === 'OpusTags') comments(com.subarray(8), tags);
            else if (str(com, 1, 6) === 'vorbis') comments(com.subarray(7), tags);
        }
        // the length: the granule of the last page
        const tail = await bytes(file, -Math.min(file.size, 65536));
        for (let i = tail.length - 14; i >= 0; i--) {
            if (tail[i] === 0x4f && str(tail, i, 4) === 'OggS') {
                const granule = le32(tail, i + 6) + le32(tail, i + 10) * 4294967296;
                if (rate && granule > skip) tags.d = (granule - skip) / rate;
                break;
            }
        }
        return tags;
    }

    // ── M4A ──
    const ILST = { '©nam': 't', '©ART': 'a', aART: 'aa', '©alb': 'al', trkn: 'n', disk: 'dn', '©day': 'y', '©gen': 'g', covr: 'p' };
    function boxes(b, from, to, fn) {
        for (let o = from; o + 8 <= to;) {
            let size = u32(b, o);
            const type = str(b, o + 4, 4);
            let hl = 8;
            if (size === 1) { size = u32(b, o + 8) * 4294967296 + u32(b, o + 12); hl = 16; } else if (size === 0) size = to - o;
            if (size < hl || o + size > to) break;
            fn(type, o + hl, o + size);
            o += size;
        }
    }
    function mp4Walk(b, from, to, abs, tags) {
        boxes(b, from, to, (type, s, e) => {
            if (type === 'udta' || type === 'ilst') mp4Walk(b, s, e, abs, tags);
            else if (type === 'meta') mp4Walk(b, s + 4, e, abs, tags); // a full box: version and flags first
            else if (type === 'mvhd') {
                const v1 = b[s] === 1;
                const scale = u32(b, s + (v1 ? 20 : 12));
                const length = v1 ? u32(b, s + 24) * 4294967296 + u32(b, s + 28) : u32(b, s + 16);
                if (scale) tags.d = length / scale;
            } else if (ILST[type]) {
                boxes(b, s, e, (t2, ds, de) => {
                    if (t2 !== 'data') return;
                    const kind = u32(b, ds) & 0xffffff;
                    const vs = ds + 8;
                    const key = ILST[type];
                    if (key === 'n' || key === 'dn') { if (de - vs >= 4) tags[key] = u16(b, vs + 2); }
                    else if (key === 'p') { if (!tags.p) tags.p = [abs + vs, abs + de, kind === 14 ? 'image/png' : 'image/jpeg']; }
                    else if (!tags[key] && kind === 1) tags[key] = dec.utf8.decode(b.subarray(vs, de));
                });
            }
        });
    }
    async function mp4(src) {
        const tags = {};
        for (let o = 0, k = 0; k < 64 && o + 8 <= src.size; k++) { // the boxes at the top, up to moov (first, or after the sound)
            const hd = await src.at(o, 16);
            let size = u32(hd, 0);
            if (size === 1) size = u32(hd, 8) * 4294967296 + u32(hd, 12); else if (size === 0) size = src.size - o;
            if (str(hd, 4, 4) === 'moov') {
                if (size <= 16 << 20) mp4Walk(await src.at(o, size), 8, size, o, tags);
                break;
            }
            if (size < 8) break;
            o += size;
        }
        return tags;
    }

    // ── WAV ──
    function wav(h) {
        const tags = {};
        let rate = 0;
        for (let o = 12; o + 8 <= h.length;) {
            const id = str(h, o, 4);
            const len = le32(h, o + 4);
            const s = o + 8;
            if (id === 'fmt ') rate = le32(h, s + 8);
            else if (id === 'data' && rate) tags.d = len / rate;
            else if (id === 'LIST' && str(h, s, 4) === 'INFO') {
                for (let i = s + 4; i + 8 <= Math.min(s + len, h.length);) {
                    const k = str(h, i, 4);
                    const n = le32(h, i + 4);
                    const v = dec.utf8.decode(h.subarray(i + 8, Math.min(i + 8 + n, h.length))).replace(/\0.*$/s, '').trim();
                    const key = { INAM: 't', IART: 'a', IPRD: 'al', ICRD: 'y', IGNR: 'g', ITRK: 'n' }[k];
                    if (key && v) tags[key] = v;
                    i += 8 + n + (n & 1);
                }
            }
            o = s + len + (len & 1);
        }
        return tags;
    }


    // ── What Gleamp keeps (gleam.data): the folders (their keys), the tags it read, the favourite stations,
    // where each long recording was left, the volume and the choices of the window ────────────────────────
    const AUDIO = ['.mp3', '.m4a', '.m4b', '.aac', '.flac', '.ogg', '.oga', '.opus', '.wav', '.weba', '.webm'];
    const PICTURES = ['.jpg', '.jpeg', '.png', '.webp'];
    const TYPES = [...AUDIO, ...PICTURES, 'audio/*'];
    const LONG = 600; // seconds: from ten minutes on, a recording remembers where it was left
    const ext = (n) => (String(n).match(/\.[^./]+$/) || [''])[0].toLowerCase();
    const isPicture = (f) => PICTURES.includes(ext(f.name));
    const isAudio = (f) => !isPicture(f) && (AUDIO.includes(ext(f.name)) || String(f.type || '').startsWith('audio/'));

    const defaults = { v: 1, folders: [], tags: {}, favs: [], resume: {}, playlist: [], hide: { songs: [], stations: [] }, vol: 0.8, muted: false, shuffle: false, repeat: 'off', view: 'songs', sort: { key: 'artist', dir: 1 }, rate: 1, radio: { cc: gleam.lang === 'it' ? 'IT' : '', tag: '' } };
    let data = { ...defaults, ...((await gleam.data.get().catch(() => null)) || {}) };
    // maps keyed by id are objects (a list saved by an older Bluegleam, [null, …, 7202], becomes one again)
    const map = (x) => (x && typeof x === 'object' ? Object.fromEntries(Object.entries(x).filter(([, v]) => v != null)) : {});
    data.tags = map(data.tags);
    data.resume = map(data.resume);
    data.radio = { ...defaults.radio, ...map(data.radio) };
    data.sort = { ...defaults.sort, ...map(data.sort) };
    if (!Array.isArray(data.favs)) data.favs = [];
    if (!Array.isArray(data.folders)) data.folders = [];
    if (!Array.isArray(data.playlist)) data.playlist = [];
    data.hide = { ...defaults.hide, ...map(data.hide) };
    let saving = null;
    /** Saved a moment later (many changes, one save); without the tags if they no longer fit. */
    let unsaved = false;
    function save(now = false) {
        unsaved = true;
        clearTimeout(saving);
        saving = setTimeout(async () => {
            unsaved = false;
            let doc = data;
            if (JSON.stringify(doc).length > 1000000) doc = { ...data, tags: {} }; // read again next time
            try { await gleam.data.set(doc, { force: true }); } catch (e) { console.warn(e); }
        }, now ? 0 : 1500);
    }

    // ── The library: the folders the user gave, their songs, the pictures next to them ───────────────────
    const tracks = new Map(); // id → song
    const pictures = new Map(); // "folder/path" → picture files
    const folders = new Map(); // folder id → { id, name, key, missing, truncated }
    let loading = true;

    function fields(file, tg, parent) {
        const base = file.name.replace(/\.[^.]+$/, '');
        const num = base.match(/^(\d{1,3})(?:\s*[-._]\s*|\s+)(.+)$/);
        return {
            t: tg?.t || (num ? num[2] : base), a: tg?.a || '', aa: tg?.aa || '', al: tg?.al || parent || '',
            n: tg?.n || (num ? +num[1] : 0), dn: tg?.dn || 0, y: tg?.y || 0, g: tg?.g || '', d: tg?.d || 0, p: tg?.p || null,
        };
    }
    function addFolder(got, key) {
        folders.set(got.id, { id: got.id, name: got.name, key, truncated: !!got.truncated });
        const known = data.folders.find((f) => f.id === got.id);
        if (known) Object.assign(known, { name: got.name, key }); else data.folders.push({ id: got.id, name: got.name, key });
        for (const f of got.files) {
            const parts = String(f.path || f.name).split('/');
            const dir = got.id + '/' + parts.slice(0, -1).join('/');
            if (isPicture(f)) { if (!pictures.has(dir)) pictures.set(dir, []); pictures.get(dir).push(f); continue; }
            if (!isAudio(f) || tracks.has(f.id)) continue;
            const parent = parts.length > 1 ? parts[parts.length - 2] : got.name;
            const c = data.tags[f.id];
            const tg = c && c.r === f.revision ? c : null;
            tracks.set(f.id, { id: f.id, file: f, dir, folder: got.id, parent, scanned: !!tg, ...fields(f, tg, parent) });
        }
    }
    async function loadLibrary() {
        loading = true;
        tracks.clear(); pictures.clear(); folders.clear(); covers.clear();
        render();
        const all = await Promise.all(data.folders.map(async (f) => {
            try { addFolder(await gleam.files.reopen(f.key, { types: TYPES }), f.key); return true; } catch {
                folders.set(f.id, { id: f.id, name: f.name, key: f.key, missing: true });
                return false;
            }
        }));
        if (all.every(Boolean)) { // everything there: what belongs to songs no longer there goes
            for (const id of Object.keys(data.tags)) if (!tracks.has(+id)) delete data.tags[id];
            for (const id of Object.keys(data.resume)) if (!tracks.has(+id)) delete data.resume[id];
        }
        loading = false;
        render();
        scanAll();
    }

    // reading the tags: two at a time (the site serves the bytes; it is not to be crowded)
    const queue = [];
    let busy = 0;
    let read = 0;
    let toRead = 0;
    function scanAll() {
        for (const tr of tracks.values()) if (!tr.scanned && !queue.includes(tr)) { queue.push(tr); toRead++; }
        pump();
    }
    function pump() {
        while (busy < 2 && queue.length) {
            const tr = queue.shift();
            busy++;
            readTags(tr.file).catch(() => ({})).then((tg) => {
                data.tags[tr.id] = { r: tr.file.revision, ...tg };
                if (tracks.get(tr.id) === tr) Object.assign(tr, fields(tr.file, tg, tr.parent), { scanned: true });
                if (tg.p) covers.delete(albumKey(tr));
                busy--;
                read++;
                if (read % 40 === 0) save();
                later();
                pump();
            });
        }
        if (!busy && !queue.length && toRead) { read = toRead = 0; save(); }
        drawStatus();
    }

    // ── Albums, artists, covers ─────────────────────────────────────────────────────────────────────────
    const albumKey = (t) => (t.aa ? 'a:' + t.aa.toLowerCase() : 'd:' + t.dir) + '\u0001' + t.al.toLowerCase();
    const artistOf = (t) => t.a || t.aa || '';
    const time = (s) => {
        if (!Number.isFinite(s) || s < 0) return '';
        s = Math.floor(s);
        const h = Math.floor(s / 3600);
        const m = Math.floor((s % 3600) / 60);
        const sec = String(s % 60).padStart(2, '0');
        return h ? `${h}:${String(m).padStart(2, '0')}:${sec}` : `${m}:${sec}`;
    };
    const length = (s) => {
        const h = Math.floor(s / 3600);
        const m = Math.round((s % 3600) / 60);
        return h ? T('hours', { h, m }) : T('minutes', { m });
    };
    function albums() {
        const map = new Map();
        for (const t of tracks.values()) {
            const k = albumKey(t);
            if (!map.has(k)) map.set(k, { key: k, name: t.al || T('unknownAlbum'), tracks: [], artists: new Set(), year: 0 });
            const a = map.get(k);
            a.tracks.push(t);
            if (artistOf(t)) a.artists.add(t.aa || artistOf(t));
            if (t.y) a.year = Math.max(a.year, t.y);
        }
        for (const a of map.values()) {
            a.artist = a.artists.size === 1 ? [...a.artists][0] : a.artists.size ? T('variousArtists') : T('unknownArtist');
            a.tracks.sort((x, y) => (x.dn - y.dn) || (x.n - y.n) || cmp(x.t, y.t));
        }
        return [...map.values()].sort((x, y) => cmp(x.artist, y.artist) || (x.year - y.year) || cmp(x.name, y.name));
    }
    const covers = new Map(); // album key → Promise of an address (or null)
    let coverSlots = 0;
    const coverWaiting = [];
    /** The picture of an album: the one inside its songs, else cover.jpg (folder, front…) next to them. */
    function coverOf(t) {
        if (!t) return Promise.resolve(null);
        const k = albumKey(t);
        if (!covers.has(k)) {
            covers.set(k, new Promise((done) => coverWaiting.push(async () => {
                const mates = [...tracks.values()].filter((x) => albumKey(x) === k);
                let url = null;
                for (const x of [t, ...mates]) {
                    if (!x.p) continue;
                    try {
                        const blob = await gleam.files.read(x.file, 'blob', { start: x.p[0], end: x.p[1] });
                        if (blob.size > 32) { url = URL.createObjectURL(new Blob([blob], { type: x.p[2] })); break; }
                    } catch { /* the next one */ }
                }
                if (!url) {
                    for (const x of [t, ...mates]) {
                        const pics = pictures.get(x.dir) || [];
                        const pick = pics.find((f) => /^(cover|folder|front|album|artwork)\b/i.test(f.name)) || (pics.length === 1 ? pics[0] : null);
                        if (pick) { url = await gleam.files.url(pick).catch(() => null); if (url) break; }
                    }
                }
                done(url);
            })));
            nextCover();
        }
        return covers.get(k);
    }
    function nextCover() {
        while (coverSlots < 3 && coverWaiting.length) {
            coverSlots++;
            coverWaiting.shift()().finally(() => { coverSlots--; nextCover(); });
        }
    }
    /** A cover drawn in a box: the picture when there is one, else a glass tile with the album's colour. */
    function cover(box, t, name) {
        box.classList.add('cover');
        let hue = 0;
        for (const c of String(name || (t && t.al) || '')) hue = (hue * 31 + c.charCodeAt(0)) % 360;
        box.style.setProperty('--hue', hue);
        if (!t) return;
        coverOf(t).then((url) => {
            if (!url || !box.isConnected) return;
            const img = new Image();
            img.alt = '';
            img.onload = () => { box.classList.add('has-pic'); box.replaceChildren(img); };
            img.src = url;
        });
    }

    // ── The radio: Radio Browser, a free directory of stations (only those on https, that this browser plays) ──
    const RB = ['de1', 'fi1', 'de2'].map((h) => `https://${h}.api.radio-browser.info`);
    let rbAt = Math.floor(Math.random() * RB.length);
    async function rb(path, params) {
        for (let i = 0; i < RB.length; i++) {
            const base = RB[(rbAt + i) % RB.length];
            try {
                const r = await fetch(base + path + (params ? '?' + new URLSearchParams(params) : ''), { signal: AbortSignal.timeout(9000) });
                if (r.ok) { rbAt = (rbAt + i) % RB.length; return r.json(); }
            } catch { /* the next server */ }
        }
        throw new Error(T('radioError'));
    }
    const au = $('#au');
    const canHls = !!au.canPlayType('application/vnd.apple.mpegurl');
    const canOgg = !!au.canPlayType('audio/ogg; codecs="vorbis"');
    const station = (s) => ({
        id: s.stationuuid, name: String(s.name || '').trim() || '—', url: s.url_resolved || s.url || '', icon: /^https:\/\//i.test(s.favicon || '') ? s.favicon : '',
        tags: String(s.tags || '').split(',').map((x) => x.trim()).filter(Boolean).slice(0, 4).join(', '), cc: s.countrycode || '',
        codec: s.codec && s.codec !== 'UNKNOWN' ? s.codec : '', br: s.bitrate || 0, hls: !!s.hls,
    });
    const playable = (s) => /^https:\/\//i.test(s.url) && (!s.hls || canHls) && (!/ogg|opus/i.test(s.codec) || canOgg);
    const GENRES = ['pop', 'rock', 'jazz', 'classical', 'news', 'talk', 'dance', 'electronic', 'chillout', 'ambient', 'lounge', '80s', '90s', 'oldies', 'hiphop'];
    const regions = (() => { try { return new Intl.DisplayNames([gleam.lang], { type: 'region' }); } catch { return null; } })();
    const country = (cc) => { try { return (cc && regions?.of(cc)) || cc; } catch { return cc; } };
    let stations = [];
    let hidden = 0;
    let radioState = 'idle'; // idle | busy | done | error
    let radioAsked = '';
    let countries = null;
    async function searchRadio() {
        const q = $('#q').value.trim();
        const params = { is_https: 'true', hidebroken: 'true', order: 'clickcount', reverse: 'true', limit: '200' };
        if (q) params.name = q;
        if (data.radio.tag) params.tag = data.radio.tag;
        if (data.radio.cc) params.countrycode = data.radio.cc;
        const asked = JSON.stringify(params);
        radioAsked = asked;
        radioState = 'busy';
        render();
        try {
            const seen = new Set();
            const all = (await rb('/json/stations/search', params)).map(station).filter((s) => !seen.has(s.url) && seen.add(s.url));
            if (radioAsked !== asked) return;
            stations = all.filter(playable);
            hidden = all.length - stations.length;
            radioState = 'done';
        } catch (e) {
            if (radioAsked !== asked) return;
            stations = [];
            radioState = 'error';
        }
        render();
    }
    async function loadCountries() {
        if (countries) return;
        countries = [];
        try {
            const list = await rb('/json/countrycodes');
            countries = list.filter((c) => c.stationcount > 0 && /^[A-Z]{2}$/.test(c.name)).map((c) => ({ cc: c.name, name: country(c.name) })).sort((a, b) => cmp(a.name, b.name));
        } catch { countries = null; }
        if (view === 'radio') render();
    }
    const isFav = (s) => data.favs.some((f) => f.id === s.id);
    function toggleFav(s) {
        if (isFav(s)) data.favs = data.favs.filter((f) => f.id !== s.id);
        else data.favs.push({ ...s });
        save();
        render();
        drawNow();
    }

    // ── Playing ──────────────────────────────────────────────────────────────────────────────────────────
    let now = null; // { kind: 'file', track } | { kind: 'radio', station }
    let order = []; // what plays next: the list it was started from (ids of songs, or stations)
    let at = -1;
    let ordered = [];
    const addresses = new Map(); // file id → { url, at }
    async function address(file, fresh = false) {
        const a = addresses.get(file.id);
        if (a && !fresh && Date.now() - a.at < 11 * 3600e3) return a.url;
        const url = await gleam.files.url(file);
        addresses.set(file.id, { url, at: Date.now() });
        return url;
    }
    const isLong = (t) => (t.d || au.duration || 0) >= LONG;
    function shuffled(list, first) {
        const rest = list.filter((x) => x !== first);
        for (let i = rest.length - 1; i > 0; i--) { const j = Math.floor(Math.random() * (i + 1)); [rest[i], rest[j]] = [rest[j], rest[i]]; }
        return first === undefined ? rest : [first, ...rest];
    }
    function startFrom(list, item) {
        ordered = list;
        order = data.shuffle ? shuffled(list, item) : list.slice();
        at = order.indexOf(item);
    }
    let retried = false;
    let fromPlaylist = false; // what plays came from the playlist: each song leaves it once played
    function playPlaylist(t) {
        const i = data.playlist.indexOf(t.id);
        if (i > 0) data.playlist.splice(0, i); // the songs before it go
        save();
        fromPlaylist = true;
        playTrack(t);
    }
    async function playTrack(t, list) {
        if (list) { startFrom(list.map((x) => x.id), t.id); fromPlaylist = false; }
        keepPlace();
        now = { kind: 'file', track: t };
        retried = false;
        au.removeAttribute('crossorigin');
        try { au.src = await address(t.file); } catch (e) { gleam.ui.toast(e.message); return; }
        au.playbackRate = isLong(t) ? data.rate : 1;
        const from = data.resume[t.id];
        if (from) au.addEventListener('loadedmetadata', () => { au.currentTime = from; }, { once: true });
        go();
        drawNow();
        render(true);
    }
    function playStation(s, list) {
        if (list) startFrom(list.map((x) => x.id), s.id);
        fromPlaylist = false;
        keepPlace();
        now = { kind: 'radio', station: s, list: list || now?.list || [s], since: Date.now() };
        au.src = s.url;
        au.playbackRate = 1;
        go();
        drawNow();
        render(true);
        if (!s.custom) rb('/json/url/' + encodeURIComponent(s.id)).catch(() => {}); // Radio Browser counts the listens
    }
    function go() {
        au.play().catch((e) => { if (e.name !== 'AbortError') drawNow(); });
    }
    function toggle() {
        if (!now) { const first = songList()[0]; if (first && view === 'playlist') playPlaylist(first); else if (first && view !== 'radio' && view !== 'favs') playTrack(first, songList()); return; }
        if (au.paused) go(); else au.pause();
    }
    function step(by, auto = false) {
        if (!now) return;
        if (by < 0 && now.kind === 'file' && au.currentTime > 3) { au.currentTime = 0; return; }
        if (auto && data.repeat === 'one') { au.currentTime = 0; go(); return; }
        if (fromPlaylist && now.kind === 'file') { // the playlist: the song it leaves goes, the first one left plays
            if (by < 0) { au.currentTime = 0; return; }
            data.playlist = data.playlist.filter((id) => id !== now.track.id);
            save();
            const t = data.playlist.map((id) => tracks.get(id)).find(Boolean);
            if (t) { playTrack(t); return; }
            fromPlaylist = false;
            au.pause();
            au.currentTime = 0;
            drawNow();
            render(true);
            return;
        }
        let i = at + by;
        if (i >= order.length || i < 0) {
            if (data.repeat === 'off' && auto) { au.pause(); au.currentTime = 0; drawNow(); return; }
            i = (i + order.length) % order.length;
        }
        at = i;
        if (now.kind === 'file') { const t = tracks.get(order[at]); if (t) playTrack(t); }
        else { const s = (now.list || []).find((x) => x.id === order[at]); if (s) playStation(s); }
    }
    /** Where a long recording was left: kept when it stops, when it changes, every minute while it plays. */
    let kept = 0;
    function keepPlace() {
        if (now?.kind !== 'file' || !isLong(now.track)) return;
        const t = now.track;
        const pos = au.currentTime;
        const end = au.duration || t.d;
        const was = !!data.resume[t.id];
        if (pos > 15 && pos < end - 30) data.resume[t.id] = Math.floor(pos); else delete data.resume[t.id];
        kept = Date.now();
        save();
        if (was !== !!data.resume[t.id] || au.paused) later(); // the time in the list: «1:02:10 / 3:00:00»
    }
    au.addEventListener('timeupdate', () => {
        drawTime();
        if (now?.kind === 'file' && !au.paused && Date.now() - kept > 60000) keepPlace();
    });
    au.addEventListener('play', drawNow);
    au.addEventListener('pause', () => { keepPlace(); drawNow(); });
    au.addEventListener('ended', () => {
        if (now?.kind === 'file') { delete data.resume[now.track.id]; save(); }
        step(1, true);
    });
    au.addEventListener('loadedmetadata', () => {
        if (now?.kind !== 'file') return;
        const t = now.track;
        if (Number.isFinite(au.duration) && Math.abs((t.d || 0) - au.duration) > 1.5) {
            t.d = Math.round(au.duration * 10) / 10;
            if (data.tags[t.id]) { data.tags[t.id].d = t.d; save(); }
            later();
        }
        au.playbackRate = isLong(t) ? data.rate : 1;
        drawNow();
    });
    au.addEventListener('error', async () => {
        if (!now || !au.getAttribute('src')) return;
        if (now.kind === 'file' && !retried) { // an old address: a new one, from where it was
            retried = true;
            const pos = au.currentTime;
            try {
                au.src = await address(now.track.file, true);
                au.addEventListener('loadedmetadata', () => { au.currentTime = pos; }, { once: true });
                go();
                return;
            } catch { /* say so below */ }
        }
        gleam.ui.toast(now.kind === 'file' ? T('cantPlay', { name: now.track.t }) : T('streamError', { name: now.station.name }));
        drawNow();
    });
    au.volume = data.vol;
    au.muted = !!data.muted;

    // the keys of the keyboard and of the lock screen (where the browser shows them)
    function session() {
        if (!('mediaSession' in navigator) || !now) return;
        try {
            const md = now.kind === 'file'
                ? { title: now.track.t, artist: artistOf(now.track) || T('unknownArtist'), album: now.track.al }
                : { title: now.station.name, artist: T('live'), album: now.station.tags };
            navigator.mediaSession.metadata = new MediaMetadata(md);
            if (now.kind === 'file') coverOf(now.track).then((url) => { if (url && navigator.mediaSession.metadata) navigator.mediaSession.metadata.artwork = [{ src: url }]; });
            else if (now.station.icon) navigator.mediaSession.metadata.artwork = [{ src: now.station.icon }];
            const on = (a, fn) => { try { navigator.mediaSession.setActionHandler(a, fn); } catch { /* not this one */ } };
            on('play', () => go());
            on('pause', () => au.pause());
            on('previoustrack', () => step(-1));
            on('nexttrack', () => step(1));
            on('seekbackward', now.kind === 'file' ? () => { au.currentTime = Math.max(0, au.currentTime - 30); } : null);
            on('seekforward', now.kind === 'file' ? () => { au.currentTime = Math.min(au.duration || 0, au.currentTime + 30); } : null);
        } catch { /* no media session here */ }
    }

    // ── The window ───────────────────────────────────────────────────────────────────────────────────────
    // a phone: three tabs (Library, Radio, Search), each a root its pages go back to; a computer: the side
    let view = data.view || 'songs';
    let arg = null;
    if (!['songs', 'albums', 'playlist', 'radio', 'favs'].includes(view)) view = 'songs';
    if (phone.matches) view = ['radio', 'favs'].includes(view) ? (data.favs.length ? 'favs' : 'radio') : 'home';
    let stack = []; // the pages behind this one
    let selected = null;
    const scrolls = {};
    const viewKey = () => view + ':' + (arg ?? '');
    const scroller = () => $('#list .rows, #list .grid, #list .page');
    /** how: "push" (a page further in), "root" (a tab), "back" */
    function setView(v, a = null, how = 'push') {
        const list = scroller();
        if (list) scrolls[viewKey()] = list.scrollTop;
        if (how === 'root') stack = [];
        else if (how === 'push' && (v !== view || a !== arg)) { stack.push([view, arg]); if (stack.length > 30) stack.shift(); }
        view = v;
        arg = a;
        selected = null;
        if (['songs', 'albums', 'playlist', 'radio', 'favs'].includes(v)) { data.view = v; save(); }
        const q = $('#q');
        if ((v === 'radio') !== (q.dataset.side === 'radio')) q.value = ''; // a search of songs is no search of stations
        q.dataset.side = v === 'radio' ? 'radio' : 'library';
        q.placeholder = v === 'radio' ? T('searchRadio') : T('search');
        $('#app').classList.remove('sheet-open');
        if (v === 'radio') { loadCountries(); if (radioState === 'idle') { searchRadio(); return; } }
        render();
    }
    const LIBRARY = ['home', 'songs', 'albums', 'artists', 'playlist', 'album', 'artist', 'folder', 'folders'];
    function back() {
        const [v, a] = stack.pop() || [LIBRARY.includes(view) ? 'home' : view === 'radio' || view === 'favs' ? 'favs' : 'search', null];
        setView(v, a, 'back');
    }
    function tab(name) {
        setView(name === 'library' ? 'home' : name === 'search' ? 'search' : data.favs.length ? 'favs' : 'radio', null, 'root');
    }
    /** a scrolling page keeps where it was for its view */
    function keepScroll(box) {
        const key = viewKey();
        requestAnimationFrame(() => { box.scrollTop = scrolls[key] || 0; });
        box.addEventListener('scroll', () => { scrolls[key] = box.scrollTop; }, { passive: true });
        return box;
    }
    let laterTimer = null;
    const later = () => { if (!laterTimer) laterTimer = setTimeout(() => { laterTimer = null; render(true); }, 600); };

    function songList() {
        let list = [...tracks.values()];
        if (view === 'folder') list = list.filter((t) => t.folder === arg);
        else if (view === 'album') list = list.filter((t) => albumKey(t) === arg);
        else if (view === 'artist') list = list.filter((t) => artistOf(t) === arg);
        else if (view === 'playlist') list = data.playlist.map((id) => tracks.get(id)).filter(Boolean);
        const q = $('#q').value.trim().toLowerCase();
        if (q) list = list.filter((t) => (t.t + '\n' + t.a + '\n' + t.aa + '\n' + t.al).toLowerCase().includes(q));
        if (view === 'playlist') return list; // in its own order
        const { key, dir } = view === 'album' ? { key: 'track', dir: 1 } : data.sort;
        const by = {
            track: (x, y) => (x.dn - y.dn) || (x.n - y.n) || cmp(x.t, y.t),
            title: (x, y) => cmp(x.t, y.t),
            artist: (x, y) => cmp(artistOf(x), artistOf(y)) || cmp(x.al, y.al) || (x.dn - y.dn) || (x.n - y.n) || cmp(x.t, y.t),
            album: (x, y) => cmp(x.al, y.al) || (x.dn - y.dn) || (x.n - y.n) || cmp(x.t, y.t),
            time: (x, y) => (x.d - y.d) || cmp(x.t, y.t),
        }[key] || ((x, y) => cmp(x.t, y.t));
        return list.sort((x, y) => by(x, y) * dir);
    }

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

    /**
     * A long list drawn a piece at a time (only the rows that show): columns, its rows, what a click, a double
     * click and Enter do. Its scroll is kept for the view.
     */
    function table({ columns, items, row, open, sortable = false, empty, kind = null, menu = null, drag = false, reorder = false }) {
        const wrap = el('div', 'table');
        const head = el('div', 'thead');
        const hide = kind ? data.hide[kind] || [] : [];
        wrap.dataset.hide = hide.join(' ');
        wrap.style.setProperty('--cols', columns.filter((c) => !hide.includes(c.cls)).map((c) => c.w).join(' '));
        columns.forEach((c) => {
            const h = el(sortable && c.sort ? 'button' : 'div', 'th ' + (c.cls || ''), c.label || '');
            if (sortable && c.sort) {
                h.type = 'button';
                if (data.sort.key === c.sort) h.dataset.dir = data.sort.dir > 0 ? 'up' : 'down';
                h.addEventListener('click', () => { data.sort = { key: c.sort, dir: data.sort.key === c.sort ? -data.sort.dir : 1 }; save(); render(true); });
            }
            head.append(h);
        });
        const rows = el('div', 'rows');
        rows.tabIndex = 0;
        const spacer = el('div', 'spacer');
        rows.append(spacer);
        wrap.append(head, rows);
        // which columns: a right click on the titles, as in Files (the title always shows)
        if (kind) head.addEventListener('contextmenu', (e) => {
            e.preventDefault();
            popMenu(e.clientX, e.clientY, columns.filter((c) => c.label && c.cls !== 'c-title').map((c) => ({
                label: c.label,
                checked: !hide.includes(c.cls),
                action: () => { data.hide[kind] = hide.includes(c.cls) ? hide.filter((x) => x !== c.cls) : [...hide, c.cls]; save(true); render(true); },
            })));
        });
        if (!items.length && empty) { const e = el('div', 'none', empty); rows.append(e); return wrap; }
        const H = () => (phone.matches ? 54 : 22);
        let drawn = new Map();
        const draw = () => {
            const h = H();
            spacer.style.height = items.length * h + 'px';
            const first = Math.max(0, Math.floor(rows.scrollTop / h) - 8);
            const last = Math.min(items.length, Math.ceil((rows.scrollTop + rows.clientHeight) / h) + 8);
            const keep = new Map();
            for (let i = first; i < last; i++) {
                const it = items[i];
                let r = drawn.get(it.id);
                if (!r) {
                    r = el('div', 'tr');
                    r.dataset.id = it.id;
                    if (drag && !phone.matches) r.draggable = true;
                    row(r, it);
                    rows.append(r);
                }
                r.style.top = i * h + 'px';
                r.classList.toggle('odd', i % 2 === 1);
                r.classList.toggle('is-selected', selected === it.id);
                r.classList.toggle('is-now', !!now && (now.kind === 'file' ? now.track.id : now.station.id) === it.id);
                keep.set(it.id, r);
            }
            drawn.forEach((r, id) => { if (!keep.has(id)) r.remove(); });
            drawn = keep;
        };
        const pick = (id, show = false) => {
            selected = id;
            drawn.forEach((r, k) => r.classList.toggle('is-selected', k === id));
            if (show) {
                const i = items.findIndex((x) => x.id === id);
                const h = H();
                if (i * h < rows.scrollTop) rows.scrollTop = i * h;
                else if ((i + 1) * h > rows.scrollTop + rows.clientHeight) rows.scrollTop = (i + 1) * h - rows.clientHeight;
            }
        };
        rows.addEventListener('scroll', draw, { passive: true });
        rows.addEventListener('click', (e) => {
            const r = e.target.closest('.tr');
            if (!r || e.target.closest('.star')) return;
            const it = items.find((x) => String(x.id) === r.dataset.id);
            if (!it) return;
            pick(it.id);
            if (phone.matches || matchMedia('(pointer: coarse)').matches) open(it, items);
        });
        rows.addEventListener('dblclick', (e) => {
            const r = e.target.closest('.tr');
            const it = r && items.find((x) => String(x.id) === r.dataset.id);
            if (it && !e.target.closest('.star')) open(it, items);
        });
        rows.addEventListener('keydown', (e) => {
            if (!['ArrowDown', 'ArrowUp', 'Enter', 'Home', 'End'].includes(e.key)) return;
            e.preventDefault();
            let i = items.findIndex((x) => x.id === selected);
            if (e.key === 'Enter') { if (i >= 0) open(items[i], items); return; }
            i = e.key === 'Home' ? 0 : e.key === 'End' ? items.length - 1 : Math.max(0, Math.min(items.length - 1, i + (e.key === 'ArrowDown' ? 1 : -1)));
            if (items[i]) pick(items[i].id, true);
        });
        const itemOf = (r) => r && items.find((x) => String(x.id) === r.dataset.id);
        if (menu) {
            onMenu(rows, '.tr', (r, x, y) => { const it = itemOf(r); if (it) { pick(it.id); popMenu(x, y, menu(it, items)); } });
            rows.addEventListener('keydown', (e) => {
                if (e.key !== 'ContextMenu' && !(e.shiftKey && e.key === 'F10')) return;
                const r = drawn.get(selected), it = itemOf(r);
                if (!it) return;
                e.preventDefault();
                const b = r.getBoundingClientRect();
                popMenu(b.left + 30, b.bottom, menu(it, items), true);
            });
        }
        let line = null;
        if (drag) {
            rows.addEventListener('dragstart', (e) => {
                const it = itemOf(e.target.closest('.tr'));
                if (!it) return;
                pick(it.id);
                dragging = it.id;
                e.dataTransfer.effectAllowed = 'copyMove';
                e.dataTransfer.setData('text/plain', it.t || '');
            });
            rows.addEventListener('dragend', () => { dragging = null; line?.remove(); $$('.is-drop').forEach((x) => x.classList.remove('is-drop')); });
        }
        if (reorder) { // the playlist: a song dragged up or down, where the line shows
            const spot = (e) => Math.max(0, Math.min(items.length, Math.round((e.clientY - rows.getBoundingClientRect().top + rows.scrollTop) / H())));
            rows.addEventListener('dragover', (e) => {
                if (dragging == null) return;
                e.preventDefault();
                e.dataTransfer.dropEffect = 'move';
                if (!line) line = el('div', 'drop-line');
                line.style.top = spot(e) * H() + 'px';
                if (!line.isConnected) rows.append(line);
            });
            rows.addEventListener('dragleave', (e) => { if (!rows.contains(e.relatedTarget)) line?.remove(); });
            rows.addEventListener('drop', (e) => {
                e.preventDefault();
                line?.remove();
                if (dragging != null) plMove(dragging, items[spot(e)]?.id ?? null);
            });
        }
        new ResizeObserver(draw).observe(rows);
        requestAnimationFrame(() => { rows.scrollTop = scrolls[viewKey()] || 0; draw(); });
        return wrap;
    }

    function songTable(list, empty) {
        return table({
            sortable: view !== 'album' && view !== 'playlist',
            kind: 'songs',
            menu: songMenu,
            drag: true,
            reorder: view === 'playlist',
            columns: [
                { cls: 'c-now', w: '22px' },
                { label: T('colTitle'), sort: 'title', cls: 'c-title', w: 'minmax(0, 2.2fr)' },
                { label: T('colTime'), sort: 'time', cls: 'c-time', w: '76px' },
                { label: T('colArtist'), sort: 'artist', cls: 'c-artist', w: 'minmax(0, 1.4fr)' },
                { label: T('colAlbum'), sort: 'album', cls: 'c-album', w: 'minmax(0, 1.5fr)' },
            ],
            items: list,
            empty,
            row: (r, t) => {
                const resume = data.resume[t.id];
                const when = el('span', 'td c-time', resume ? time(resume) : time(t.d)); // a long one left halfway: where it starts again
                if (resume) when.title = T('resumeAt', { at: time(resume), of: time(t.d) });
                r.append(el('span', 'td c-now'), el('span', 'td c-title', t.t), when,
                    el('span', 'td c-artist', artistOf(t) || T('unknownArtist')), el('span', 'td c-album', t.al || T('unknownAlbum')));
                if (resume) r.classList.add('has-resume');
            },
            open: (t, items) => (view === 'playlist' ? playPlaylist(t) : playTrack(t, items)),
        });
    }
    function stationTable(list, empty) {
        return table({
            kind: 'stations',
            menu: stationMenu,
            columns: [{ cls: 'c-star', w: '30px' }, { label: T('colStation'), cls: 'c-title', w: 'minmax(0, 2.4fr)' }, { label: T('colGenre'), cls: 'c-tags', w: 'minmax(0, 1.6fr)' },
                { label: T('colCountry'), cls: 'c-cc', w: '54px' }, { label: T('colFormat'), cls: 'c-format', w: '120px' }],
            items: list,
            empty,
            row: (r, s) => {
                const star = el('button', 'star' + (isFav(s) ? ' is-on' : ''), isFav(s) ? '★' : '☆');
                star.type = 'button';
                star.title = isFav(s) ? T('unfav') : T('fav');
                star.setAttribute('aria-label', star.title);
                star.addEventListener('click', () => toggleFav(s));
                const name = el('span', 'td c-title');
                const logo = el('span', 'logo');
                if (s.icon) { const img = new Image(); img.alt = ''; img.loading = 'lazy'; img.referrerPolicy = 'no-referrer'; img.onerror = () => img.remove(); img.src = s.icon; logo.append(img); }
                name.append(logo, el('span', 'name', s.name));
                if (view === 'favs') {
                    const edit = el('button', 'edit', T('edit'));
                    edit.type = 'button';
                    edit.addEventListener('click', (e) => { e.stopPropagation(); stationDialog(s); });
                    name.append(edit);
                }
                r.append(el('span', 'td c-star'), name, el('span', 'td c-tags', s.tags), el('span', 'td c-cc', s.cc), el('span', 'td c-format', [s.codec, s.br ? s.br + ' kbps' : ''].filter(Boolean).join(' · ')));
                r.firstChild.append(star);
            },
            open: (s, items) => playStation(s, items),
        });
    }

    function render(keepScroll = false) {
        clearTimeout(laterTimer);
        laterTimer = null;
        if (!phone.matches && ['home', 'search', 'folders'].includes(view)) { view = 'songs'; arg = null; } // pages of a phone
        const main = $('#list');
        const list = main.querySelector('.rows');
        if (list && keepScroll) scrolls[viewKey()] = list.scrollTop;
        main.replaceChildren();
        main.className = 'list is-' + view;
        $('#radio-tools').hidden = view !== 'radio';
        $('#seg').hidden = !(phone.matches && (view === 'radio' || view === 'favs'));
        $$('#seg button').forEach((b) => b.classList.toggle('is-on', b.dataset.act === 'seg-' + view));
        drawHead();
        $$('#side [data-view], #tabs [data-view]').forEach((b) => b.classList.toggle('is-on', b.dataset.view === view || (b.dataset.view === 'albums' && view === 'album') || (b.dataset.view === 'artists' && view === 'artist')));
        $$('#folders .folder').forEach((b) => b.classList.toggle('is-on', view === 'folder' && Number(b.dataset.id) === arg));
        drawFolders();
        const nothing = !data.folders.length && !loading;
        if (nothing && !['radio', 'favs', 'search'].includes(view)) {
            main.append(welcome());
            drawStatus();
            return;
        }
        if (view === 'home') main.append(homePage());
        else if (view === 'search') main.append(searchPage());
        else if (view === 'folders') main.append(foldersPage());
        else if (view === 'albums') main.append(albumGrid());
        else if (view === 'radio') { drawRadioTools(); main.append(radioView()); }
        else if (view === 'favs') main.append(phone.matches ? favTiles() : stationTable(data.favs.slice(), T('favsEmpty')));
        else {
            if (view === 'album') main.append(albumHead());
            if (view === 'folder') main.append(crumb(folders.get(arg)?.name || '', 'songs'));
            main.append(songTable(songList(), loading ? T('loading') : view === 'playlist' ? T(phone.matches ? 'plEmptyPhone' : 'plEmpty') : T('noSongs')));
        }
        drawStatus();
    }
    function crumb(name, back) {
        const c = el('div', 'crumb');
        const b = el('button', 'crumb-back', T('view.' + back));
        b.type = 'button';
        b.addEventListener('click', () => setView(back));
        c.append(b, el('span', 'crumb-sep', '›'), el('strong', null, name));
        return c;
    }
    function albumHead() {
        const a = albums().find((x) => x.key === arg);
        const head = el('div', 'album-head');
        if (!a) return head;
        const box = el('div');
        cover(box, a.tracks[0], a.name);
        const text = el('div', 'album-text');
        const play = el('button', 'pill-btn', T('playAll'));
        play.type = 'button';
        play.addEventListener('click', () => playTrack(a.tracks[0], a.tracks));
        const total = a.tracks.reduce((s, t) => s + (t.d || 0), 0);
        text.append(crumb(a.name, 'albums'), el('h2', null, a.name), el('p', 'muted', [a.artist, a.year || ''].filter(Boolean).join(' · ')),
            el('p', 'muted small', T(a.tracks.length === 1 ? 'oneSong' : 'songs', { n: a.tracks.length }) + (total ? ' · ' + length(total) : '')), play);
        head.append(box, text);
        return head;
    }
    function albumGrid() {
        const q = $('#q').value.trim().toLowerCase();
        const list = albums().filter((a) => !q || (a.name + '\n' + a.artist).toLowerCase().includes(q));
        const grid = el('div', 'grid');
        if (!list.length) grid.append(el('div', 'none', loading ? T('loading') : T('noSongs')));
        const seen = new IntersectionObserver((entries) => entries.forEach((e) => {
            if (!e.isIntersecting) return;
            seen.unobserve(e.target);
            const a = list[+e.target.dataset.i];
            cover(e.target.querySelector('.art'), a.tracks[0], a.name);
        }), { root: grid, rootMargin: '200px' });
        list.forEach((a, i) => {
            const card = el('button', 'album');
            card.type = 'button';
            card.dataset.i = i;
            card.dataset.key = a.key;
            const art = el('span', 'art');
            cover(art, null, a.name);
            card.append(art, el('span', 'album-name', a.name), el('span', 'album-artist', a.artist));
            card.addEventListener('click', () => setView('album', a.key));
            card.addEventListener('dblclick', () => playTrack(a.tracks[0], a.tracks));
            grid.append(card);
            seen.observe(card);
        });
        return keepScroll(grid);
    }
    function radioView() {
        if (radioState === 'busy' && !stations.length) return el('div', 'none', T('radioSearching'));
        if (radioState === 'error') {
            const box = el('div', 'none', T('radioError') + ' ');
            const again = el('button', 'link-btn', T('retry'));
            again.type = 'button';
            again.addEventListener('click', searchRadio);
            box.append(again);
            return box;
        }
        return stationTable(stations, T('radioNone'));
    }
    function drawRadioTools() {
        const pick = $('#cc');
        if (countries && pick.options.length < 2) {
            pick.replaceChildren(new Option(T('allCountries'), ''), ...countries.map((c) => new Option(c.name, c.cc)));
        }
        if (!countries && data.radio.cc && !pick.options.length) pick.append(new Option(country(data.radio.cc), data.radio.cc));
        if (!pick.options.length) pick.append(new Option(T('allCountries'), ''));
        pick.value = data.radio.cc;
        const chips = $('#genres');
        if (!chips.children.length) {
            ['', ...GENRES].forEach((g) => {
                const b = el('button', 'chip', g ? (T('g.' + g) !== 'g.' + g ? T('g.' + g) : g) : T('allGenres'));
                b.type = 'button';
                b.dataset.tag = g;
                b.addEventListener('click', () => { data.radio.tag = g; save(); searchRadio(); });
                chips.append(b);
            });
        }
        $$('#genres .chip').forEach((b) => b.classList.toggle('is-on', b.dataset.tag === data.radio.tag));
    }
    function welcome() {
        const w = el('div', 'welcome');
        const bubbles = el('div', 'bubbles');
        for (let i = 0; i < 9; i++) bubbles.append(el('i'));
        const add = el('button', 'pill-btn', T('addFolder'));
        add.type = 'button';
        add.addEventListener('click', addFolderAsk);
        const radio = el('button', 'link-btn', T('orRadio'));
        radio.type = 'button';
        radio.addEventListener('click', () => (phone.matches ? tab('radio') : setView('radio')));
        w.append(bubbles, el('div', 'welcome-orb'), el('h2', null, T('welcomeTitle')), el('p', null, T('welcomeText')), add, radio);
        return w;
    }
    function drawFolders() {
        const box = $('#folders');
        box.replaceChildren();
        [...folders.values()].sort((a, b) => cmp(a.name, b.name)).forEach((f) => {
            const row = el('div', 'folder-row');
            const b = el('button', 'src folder' + (f.missing ? ' is-missing' : ''));
            b.type = 'button';
            b.dataset.id = f.id;
            b.title = f.missing ? T('missingFolder') : f.name;
            b.append(el('span', 'ico ico-folder'), el('span', 'label', f.name));
            b.classList.toggle('is-on', view === 'folder' && arg === f.id);
            b.addEventListener('click', () => { if (!f.missing) setView('folder', f.id); });
            const x = el('button', 'folder-x', '×');
            x.type = 'button';
            x.title = T('removeFolderShort');
            x.setAttribute('aria-label', x.title);
            x.addEventListener('click', () => removeFolder(f));
            row.append(b, x);
            box.append(row);
        });
    }
    function drawStatus() {
        let text = '';
        if (view === 'radio') text = radioState === 'busy' ? T('radioSearching') : T(stations.length === 1 ? 'oneStation' : 'stations', { n: stations.length }) + (hidden ? ' · ' + T('radioHidden', { n: hidden }) : '');
        else if (view === 'favs') text = T(data.favs.length === 1 ? 'oneStation' : 'stations', { n: data.favs.length });
        else if (view === 'albums') text = T('albumsCount', { n: albums().length });
        else {
            const list = songList();
            const total = list.reduce((s, t) => s + (t.d || 0), 0);
            const bytes = list.reduce((s, t) => s + (t.file.size || 0), 0);
            text = T(list.length === 1 ? 'oneSong' : 'songs', { n: list.length }) + (total ? ' · ' + length(total) : '') + (bytes ? ' · ' + (bytes >= 1e9 ? (bytes / 1e9).toFixed(1) + ' GB' : Math.round(bytes / 1e6) + ' MB') : '');
        }
        $('#count').textContent = text;
        $('#reading').textContent = toRead ? T('reading', { n: read, total: toRead }) : view === 'radio' || view === 'favs' ? T('radioSource') : '';
    }

    // what plays now, everywhere it shows (the bar on top, the phone's bar and its sheet)
    function drawNow() {
        const playing = !!now && !au.paused;
        $$('.js-play').forEach((b) => { b.classList.toggle('is-playing', playing); b.title = playing ? T('pause') : T('play'); b.setAttribute('aria-label', b.title); });
        $('#app').classList.toggle('has-now', !!now);
        $('#app').classList.toggle('is-live', now?.kind === 'radio');
        $('#app').classList.toggle('is-long', now?.kind === 'file' && isLong(now.track));
        $('#app').classList.toggle('is-playing', playing);
        const title = !now ? 'Gleamp' : now.kind === 'file' ? now.track.t : now.station.name;
        const sub = !now ? (tracks.size ? T(tracks.size === 1 ? 'oneSong' : 'songs', { n: tracks.size }) : T('tagline'))
            : now.kind === 'file' ? [artistOf(now.track) || T('unknownArtist'), now.track.al].filter(Boolean).join(' — ')
                : [now.station.tags, country(now.station.cc)].filter(Boolean).join(' · ');
        $$('.js-title').forEach((e) => { e.textContent = title; e.title = title; });
        $$('.js-sub').forEach((e) => { e.textContent = sub; e.title = sub; });
        $$('.js-speed').forEach((b) => { b.textContent = String(data.rate).replace('.', gleam.lang === 'it' ? ',' : '.') + '×'; });
        $$('.js-fav').forEach((b) => { const on = now?.kind === 'radio' && isFav(now.station); b.textContent = on ? '★' : '☆'; b.classList.toggle('is-on', on); b.title = on ? T('unfav') : T('fav'); });
        $$('.js-shuffle').forEach((b) => b.classList.toggle('is-on', !!data.shuffle));
        $$('.js-repeat').forEach((b) => { b.classList.toggle('is-on', data.repeat !== 'off'); b.classList.toggle('is-one', data.repeat === 'one'); b.title = data.repeat === 'one' ? T('repeatOne') : T('repeat'); });
        $$('#list .tile, #list .srow[data-id]').forEach((r) => r.classList.toggle('is-now', !!now && String(now.kind === 'file' ? now.track.id : now.station.id) === r.dataset.id));
        if (!$('#queue').hidden) drawQueue();
        gleam.ui.state('shuffle', { checked: !!data.shuffle });
        gleam.ui.state('repeat', { checked: data.repeat !== 'off' });
        // the picture: the album's, or the station's logo
        const arts = $$('.js-art');
        const key = !now ? '' : now.kind === 'file' ? 'f' + now.track.id : 'r' + now.station.id;
        arts.forEach((a) => {
            if (a.dataset.key === key) return;
            a.dataset.key = key;
            a.replaceChildren();
            a.className = a.className.replace(/\b(cover|has-pic|is-station)\b/g, '').trim();
            if (!now) return;
            if (now.kind === 'file') cover(a, now.track, now.track.al);
            else {
                a.classList.add('cover', 'is-station');
                if (now.station.icon) { const img = new Image(); img.alt = ''; img.referrerPolicy = 'no-referrer'; img.onload = () => { a.classList.add('has-pic'); a.replaceChildren(img); }; img.src = now.station.icon; }
            }
        });
        $$('#list .tr').forEach((r) => r.classList.toggle('is-now', !!now && String(now.kind === 'file' ? now.track.id : now.station.id) === r.dataset.id));
        drawTime();
        session();
    }
    function drawTime() {
        const live = now?.kind === 'radio';
        const d = live ? 0 : au.duration || now?.track?.d || 0;
        const cur = live ? (Date.now() - now.since) / 1000 : au.currentTime || 0;
        $$('.js-cur').forEach((e) => { e.textContent = now ? time(cur) : ''; });
        $$('.js-left').forEach((e) => { e.textContent = !now ? '' : live ? T('live') : d ? '−' + time(Math.max(0, d - cur)) : ''; });
        $$('.js-seek').forEach((s) => { s.style.setProperty('--at', d ? Math.min(1, cur / d) : 0); });
    }
    setInterval(() => { if (now?.kind === 'radio') drawTime(); }, 1000);

    // the seek bars: a click or a drag goes there
    $$('.js-seek').forEach((bar) => {
        const to = (e) => {
            const r = bar.getBoundingClientRect();
            const f = Math.max(0, Math.min(1, (e.clientX - r.left) / r.width));
            if (now?.kind === 'file' && au.duration) { au.currentTime = f * au.duration; drawTime(); }
        };
        bar.addEventListener('pointerdown', (e) => { if (now?.kind !== 'file') return; bar.setPointerCapture(e.pointerId); to(e); bar.onpointermove = to; });
        bar.addEventListener('pointerup', () => { bar.onpointermove = null; keepPlace(); });
        bar.addEventListener('keydown', (e) => {
            if (now?.kind !== 'file' || !['ArrowLeft', 'ArrowRight'].includes(e.key)) return;
            e.preventDefault();
            au.currentTime = Math.max(0, Math.min(au.duration || 0, au.currentTime + (e.key === 'ArrowRight' ? 10 : -10)));
        });
    });

    // ── A phone's pages ──────────────────────────────────────────────────────────────────────────────────
    const TITLES = { home: 'tab.library', songs: 'view.songs', albums: 'view.albums', artists: 'view.artists', playlist: 'view.playlist', folders: 'view.folders', radio: 'tab.radio', favs: 'tab.radio', search: 'tab.search' };
    function drawHead() {
        const root = ['home', 'radio', 'favs', 'search'].includes(view);
        $('#ph-back').hidden = root;
        $('#ph-title').textContent = view === 'album' ? (albums().find((a) => a.key === arg)?.name || '') : view === 'artist' ? arg || T('unknownArtist')
            : view === 'folder' ? folders.get(arg)?.name || '' : T(TITLES[view] || 'name');
        const act = { folders: ['add', 'addFolder'], favs: ['addStation', 'addStation'], radio: ['addStation', 'addStation'] }[view];
        const b = $('#ph-act');
        b.hidden = !act;
        if (act) { b.dataset.act = act[0]; b.title = T(act[1]); b.setAttribute('aria-label', b.title); }
        const tabOf = LIBRARY.includes(view) ? 'library' : view === 'search' ? 'search' : 'radio';
        $$('#bnav [data-tab]').forEach((t) => t.classList.toggle('is-on', t.dataset.tab === tabOf));
    }
    /** a row of a phone's list: a picture (or none), a title, a line under it */
    function srow(title, sub, picture, onclick, id) {
        const r = el('button', 'srow');
        r.type = 'button';
        if (id != null) r.dataset.id = id;
        if (picture) r.append(picture); else r.style.gridTemplateColumns = 'minmax(0, 1fr)';
        const text = el('span');
        text.append(el('div', 't', title), el('div', 's', sub));
        r.append(text);
        r.addEventListener('click', onclick);
        if (now && String(now.kind === 'file' ? now.track.id : now.station.id) === String(id)) r.classList.add('is-now');
        return r;
    }
    function logoBox(s) {
        const box = el('span', 'logo-box');
        if (s.icon) { const img = new Image(); img.alt = ''; img.loading = 'lazy'; img.referrerPolicy = 'no-referrer'; img.onerror = () => img.remove(); img.src = s.icon; box.append(img); }
        return box;
    }
    function albumCard(a) {
        const card = el('button', 'album');
        card.type = 'button';
        card.dataset.key = a.key;
        const art = el('span', 'art');
        cover(art, a.tracks[0], a.name);
        card.append(art, el('span', 'album-name', a.name), el('span', 'album-artist', a.artist));
        card.addEventListener('click', () => setView('album', a.key));
        return card;
    }
    function artistList() {
        const map = new Map();
        for (const t of tracks.values()) map.set(artistOf(t), (map.get(artistOf(t)) || 0) + 1);
        return [...map].map(([name, n]) => ({ name, n })).sort((x, y) => cmp(x.name, y.name));
    }
    function homePage() {
        const page = keepScroll(el('div', 'page home'));
        const rows = el('div', 'home-rows');
        [['songs', 'ico-note', tracks.size], ['albums', 'ico-album', albums().length],
            ['playlist', 'ico-playlist', data.playlist.filter((id) => tracks.has(id)).length], ['folders', 'ico-folder', folders.size]].forEach(([v, ico, n]) => {
            const r = el('button', 'home-row');
            r.type = 'button';
            r.dataset.view = v;
            r.append(el('span', 'ico ' + ico), el('span', 'label', T(TITLES[v])), el('span', 'count', n), el('span', 'chev', '›'));
            rows.append(r);
        });
        page.append(rows);
        // the albums added last (the newest files first)
        const recent = albums().map((a) => ({ a, at: Math.max(...a.tracks.map((t) => t.id)) })).sort((x, y) => y.at - x.at).slice(0, 12);
        if (recent.length) {
            const strip = el('div', 'carousel');
            recent.forEach(({ a }) => strip.append(albumCard(a)));
            page.append(el('h3', null, T('recent')), strip);
        }
        return page;
    }
    function foldersPage() {
        const page = keepScroll(el('div', 'page'));
        const rows = el('div', 'home-rows');
        [...folders.values()].sort((a, b) => cmp(a.name, b.name)).forEach((f) => {
            const r = el('div', 'home-row' + (f.missing ? ' is-missing' : ''));
            const open = el('button', 'label', f.name);
            open.type = 'button';
            open.style.cssText = 'border:0;background:none;padding:0;text-align:left;font:inherit;color:inherit;min-height:48px';
            open.addEventListener('click', () => { if (!f.missing) setView('folder', f.id); else gleam.ui.toast(T('missingFolder')); });
            const x = el('button', 'row-x', '×');
            x.type = 'button';
            x.title = T('removeFolderShort');
            x.setAttribute('aria-label', x.title);
            x.addEventListener('click', () => removeFolder(f));
            r.style.gridTemplateColumns = '30px minmax(0, 1fr) auto 30px';
            r.append(el('span', 'ico ico-folder'), open, el('span', 'count', [...tracks.values()].filter((t) => t.folder === f.id).length), x);
            rows.append(r);
        });
        const actionsBox = el('div', 'home-rows');
        [['add', 'ico-plus', 'addFolder'], ['refresh', 'ico-resume', 'refresh']].forEach(([act, ico, label]) => {
            const r = el('button', 'home-row is-action');
            r.type = 'button';
            r.dataset.act = act;
            r.append(el('span', 'ico ' + ico), el('span', 'label', T(label)));
            actionsBox.append(r);
        });
        if (folders.size) page.append(rows);
        page.append(actionsBox);
        return page;
    }
    function favTiles() {
        const page = keepScroll(el('div', 'page'));
        const grid = el('div', 'tiles');
        data.favs.forEach((s) => {
            const t = el('div', 'tile');
            t.dataset.id = s.id;
            const play = el('button', 'tile-play');
            play.type = 'button';
            const box = el('span', 'cover is-station');
            if (s.icon) { const img = new Image(); img.alt = ''; img.referrerPolicy = 'no-referrer'; img.onload = () => { box.classList.add('has-pic'); box.replaceChildren(img); }; img.src = s.icon; }
            play.append(box, el('span', 'name', s.name));
            play.addEventListener('click', () => playStation(s, data.favs.slice()));
            const more = el('button', 'tile-more', '⋯');
            more.type = 'button';
            more.title = T('edit');
            more.setAttribute('aria-label', more.title);
            more.addEventListener('click', () => stationDialog(s));
            t.append(play, more);
            if (now?.kind === 'radio' && now.station.id === s.id) t.classList.add('is-now');
            grid.append(t);
        });
        const add = el('div', 'tile');
        const addB = el('button', 'tile-play');
        addB.type = 'button';
        addB.dataset.act = 'addStation';
        addB.append(el('span', 'add-box', '+'), el('span', 'name', T('addStationShort')));
        add.append(addB);
        grid.append(add);
        page.append(grid);
        if (!data.favs.length) page.append(el('p', 'none', T('favsEmpty')));
        return page;
    }
    // one search for songs, albums, artists and the stations of Radio Browser
    let searchQ = '';
    let found = { q: '', list: [], state: 'idle' };
    let finding = null;
    function searchPage() {
        const page = keepScroll(el('div', 'page search-page'));
        const field = el('label', 'search');
        field.innerHTML = $('.search svg').outerHTML;
        const input = el('input');
        input.type = 'search';
        input.value = searchQ;
        input.placeholder = T('searchAll');
        input.autocomplete = 'off';
        input.spellcheck = false;
        field.append(input);
        const results = el('div', 'results');
        page.append(field, results);
        input.addEventListener('input', () => {
            searchQ = input.value;
            drawResults(results);
            clearTimeout(finding);
            finding = setTimeout(() => findStations(results), 700);
        });
        drawResults(results);
        if (!searchQ) requestAnimationFrame(() => input.focus());
        return page;
    }
    function drawResults(box) {
        const q = searchQ.trim().toLowerCase();
        box.replaceChildren();
        if (!q) { box.append(el('p', 'none', T('searchHint'))); return; }
        const albs = albums().filter((a) => (a.name + '\n' + a.artist).toLowerCase().includes(q)).slice(0, 20);
        const songs = [...tracks.values()].filter((t) => (t.t + '\n' + t.a + '\n' + t.al).toLowerCase().includes(q)).sort((x, y) => cmp(x.t, y.t)).slice(0, 40);
        if (albs.length) { const strip = el('div', 'carousel'); albs.forEach((a) => strip.append(albumCard(a))); box.append(el('h3', null, T('view.albums')), strip); }
        if (songs.length) {
            box.append(el('h3', null, T('view.songs')));
            songs.forEach((t) => {
                const art = el('span');
                cover(art, t, t.al);
                box.append(srow(t.t, [artistOf(t) || T('unknownArtist'), t.al].filter(Boolean).join(' — '), art, () => playTrack(t, songs), t.id));
            });
        }
        box.append(el('h3', null, T('view.radio')));
        if (found.q !== q || found.state === 'busy') box.append(el('p', 'none', T('radioSearching')));
        else if (found.state === 'error') box.append(el('p', 'none', T('radioError')));
        else if (!found.list.length) box.append(el('p', 'none', T('radioNone')));
        else found.list.forEach((s) => box.append(srow(s.name, [s.tags, country(s.cc)].filter(Boolean).join(' · '), logoBox(s), () => playStation(s, found.list), s.id)));
    }
    async function findStations(box) {
        const q = searchQ.trim();
        if (!q) return;
        found = { q: q.toLowerCase(), list: [], state: 'busy' };
        try {
            const seen = new Set();
            const list = (await rb('/json/stations/search', { name: q, is_https: 'true', hidebroken: 'true', order: 'clickcount', reverse: 'true', limit: '40' }))
                .map(station).filter((s) => playable(s) && !seen.has(s.url) && seen.add(s.url));
            if (searchQ.trim() !== q) return;
            found = { q: q.toLowerCase(), list, state: 'done' };
        } catch {
            found = { q: q.toLowerCase(), list: [], state: 'error' };
        }
        if (box.isConnected) drawResults(box);
    }
    // what plays next (the phone's player: «Up next»)
    function drawQueue() {
        const box = $('#queue');
        box.replaceChildren();
        if (!now) return;
        const pl = fromPlaylist && now.kind === 'file';
        const ids = pl ? data.playlist.filter((id) => id !== now.track.id).slice(0, 60) : order.slice(at + 1, at + 61);
        const items = ids.map((id) => (now.kind === 'file' ? tracks.get(id) : (now.list || []).find((x) => x.id === id))).filter(Boolean);
        if (!items.length) { box.append(el('p', 'none', T('queueEmpty'))); return; }
        items.forEach((it, i) => box.append(srow(now.kind === 'file' ? it.t : it.name, now.kind === 'file' ? [artistOf(it), it.al].filter(Boolean).join(' — ') : it.tags, null, () => {
            if (pl) { data.playlist = data.playlist.filter((id) => id !== now.track.id); playPlaylist(it); return; }
            at = at + 1 + i;
            if (now.kind === 'file') playTrack(it); else playStation(it);
        })));
    }
    // gestures: the bar of what plays moves sideways (next, previous), the player goes down to close
    (() => {
        const mini = $('#mini');
        let x0 = null;
        let moved = false;
        mini.addEventListener('pointerdown', (e) => { if (e.target.closest('.orb')) return; x0 = e.clientX; moved = false; mini.classList.add('is-dragging'); });
        mini.addEventListener('pointermove', (e) => { if (x0 === null) return; const dx = e.clientX - x0; if (Math.abs(dx) > 8) moved = true; mini.style.setProperty('--dx', dx + 'px'); });
        const end = (e) => {
            if (x0 === null) return;
            const dx = e.clientX - x0;
            x0 = null;
            mini.classList.remove('is-dragging');
            mini.style.removeProperty('--dx');
            if (Math.abs(dx) > 70) step(dx < 0 ? 1 : -1);
        };
        mini.addEventListener('pointerup', end);
        mini.addEventListener('pointercancel', () => { x0 = null; mini.classList.remove('is-dragging'); mini.style.removeProperty('--dx'); });
        mini.addEventListener('click', (e) => { if (moved) { e.stopPropagation(); e.preventDefault(); moved = false; } }, true);
        const sheet = $('#sheet');
        let y0 = null;
        sheet.addEventListener('pointerdown', (e) => { if (e.target.closest('.seek, .orb, .lcd-btn, .mini-btn, .up-next, .sheet-queue')) return; y0 = e.clientY; sheet.classList.add('is-dragging'); });
        sheet.addEventListener('pointermove', (e) => { if (y0 === null) return; sheet.style.setProperty('--dy', Math.max(0, e.clientY - y0) + 'px'); });
        const drop = (e) => {
            if (y0 === null) return;
            const dy = e.clientY - y0;
            y0 = null;
            sheet.classList.remove('is-dragging');
            sheet.style.removeProperty('--dy');
            if (dy > 110) $('#app').classList.remove('sheet-open');
        };
        sheet.addEventListener('pointerup', drop);
        sheet.addEventListener('pointercancel', drop);
    })();

    // ── A station of one's own: its address, typed or pasted ─────────────────────────────────────────────
    const dlg = $('#station');
    let editing = null;
    const hash = (x) => { let h = 5381; for (const c of x) h = ((h * 33) ^ c.charCodeAt(0)) >>> 0; return h.toString(36); };
    function stationDialog(s = null) {
        editing = s;
        $('#st-title').textContent = s ? T('stEdit') : T('stAdd');
        $('#st-url').value = s ? s.url : '';
        $('#st-url').readOnly = !!s && !s.custom; // a station of the directory keeps its address
        $('#st-name').value = s ? s.name : '';
        $('#st-remove').hidden = !s || !isFav(s);
        $('#st-error').hidden = true;
        $('#st-save').disabled = false;
        $('#st-save').textContent = T('stSave');
        dlg.showModal();
        setTimeout(() => (s ? $('#st-name') : $('#st-url')).focus(), 60);
    }
    /** Does it play? A sound that answers within 12 seconds (muted, then let go). */
    function tryStream(url) {
        return new Promise((done) => {
            const a = new Audio();
            a.muted = true;
            let over = false;
            const end = (ok) => { if (over) return; over = true; clearTimeout(timer); a.removeAttribute('src'); a.load(); done(ok); };
            const timer = setTimeout(() => end(false), 12000);
            a.addEventListener('loadedmetadata', () => end(true));
            a.addEventListener('canplay', () => end(true));
            a.addEventListener('error', () => end(false));
            a.src = url;
            a.load();
        });
    }
    // the sandbox sends no forms: Save is a click (or Enter in a field)
    $$('#st-url, #st-name').forEach((i) => i.addEventListener('keydown', (e) => { if (e.key === 'Enter') { e.preventDefault(); $('#st-save').click(); } }));
    $('#st-save').addEventListener('click', async () => {
        if ($('#st-save').disabled) return;
        const fail = (key) => { $('#st-error').textContent = T(key); $('#st-error').hidden = false; $('#st-save').disabled = false; $('#st-save').textContent = T('stSave'); };
        let url = $('#st-url').value.trim();
        if (!/^[a-z][a-z0-9+.-]*:\/\//i.test(url)) url = 'https://' + url;
        let u;
        try { u = new URL(url); } catch { fail('stBadUrl'); return; }
        if (!/^https?:$/.test(u.protocol) || !u.hostname.includes('.')) { fail('stBadUrl'); return; }
        u.protocol = 'https:'; // on a site on https only https plays
        if (/\.(pls|m3u|asx|xspf)$/i.test(u.pathname)) { fail('stPlaylist'); return; }
        url = u.href;
        const name = $('#st-name').value.trim() || u.hostname.replace(/^www\./, '');
        if (editing && !editing.custom) { // a station of the directory: only its name
            const fav = data.favs.find((f) => f.id === editing.id);
            if (fav) fav.name = name;
            save(); dlg.close(); render(true); drawNow();
            return;
        }
        if (!editing || editing.url !== url) {
            $('#st-save').disabled = true;
            $('#st-save').textContent = T('stTesting');
            if (!(await tryStream(url))) { fail('stNoAnswer'); return; }
        }
        const s = { id: editing?.id || 'u-' + hash(url), name, url, icon: '', tags: T('stCustom'), cc: '', codec: '', br: 0, hls: /\.m3u8$/i.test(u.pathname), custom: true };
        const i = data.favs.findIndex((f) => f.id === s.id);
        if (i >= 0) data.favs[i] = s; else data.favs.push(s);
        save();
        dlg.close();
        if (now?.kind === 'radio' && now.station.id === s.id) now.station = s;
        if (!editing) { gleam.ui.toast(T('stAdded', { name })); playStation(s, data.favs.slice()); } else { render(true); drawNow(); }
    });
    $('#st-cancel').addEventListener('click', () => dlg.close());
    $('#st-remove').addEventListener('click', async () => {
        if (!editing || !(await gleam.ui.confirm(T('stRemoveAsk', { name: editing.name })))) return;
        data.favs = data.favs.filter((f) => f.id !== editing.id);
        save();
        dlg.close();
        render(true);
        drawNow();
    });

    // ── Folders ──────────────────────────────────────────────────────────────────────────────────────────
    async function addFolderAsk() {
        let got;
        try { got = await gleam.files.openFolder({ types: TYPES }); } catch (e) { gleam.ui.toast(e.message); return; }
        if (!got) return;
        const key = await gleam.files.remember(got);
        addFolder(got, key);
        if (got.truncated) gleam.ui.toast(T('truncated', { name: got.name }));
        if (!got.files.some(isAudio)) gleam.ui.toast(T('noAudioIn', { name: got.name }));
        save();
        setView('folder', got.id);
        scanAll();
    }
    async function removeFolder(f) {
        if (!(await gleam.ui.confirm(T('removeFolder', { name: f.name })))) return;
        data.folders = data.folders.filter((x) => x.id !== f.id);
        save();
        if (view === 'folder' && arg === f.id) view = phone.matches ? 'folders' : 'songs';
        await loadLibrary();
    }

    // ── Controls, menus, keys ────────────────────────────────────────────────────────────────────────────
    const actions = {
        add: addFolderAsk,
        refresh: loadLibrary,
        play: toggle,
        prev: () => step(-1),
        next: () => step(1),
        back30: () => { if (now?.kind === 'file') au.currentTime = Math.max(0, au.currentTime - 30); },
        fwd30: () => { if (now?.kind === 'file') au.currentTime = Math.min(au.duration || 0, au.currentTime + 30); },
        speed: () => {
            const rates = [1, 1.25, 1.5, 1.75, 2, 0.75];
            data.rate = rates[(rates.indexOf(data.rate) + 1) % rates.length];
            if (now?.kind === 'file' && isLong(now.track)) au.playbackRate = data.rate;
            save();
            drawNow();
        },
        shuffle: () => {
            data.shuffle = !data.shuffle;
            if (now && order.length) { const cur = order[at]; order = data.shuffle ? shuffled(ordered, cur) : ordered.slice(); at = order.indexOf(cur); }
            save();
            drawNow();
        },
        repeat: () => { data.repeat = { off: 'all', all: 'one', one: 'off' }[data.repeat] || 'off'; save(); drawNow(); },
        fav: () => { if (now?.kind === 'radio') toggleFav(now.station); },
        mute: () => { au.muted = !au.muted; data.muted = au.muted; save(); drawVolume(); },
        sheet: () => { $('#app').classList.toggle('sheet-open'); $('#sheet').style.removeProperty('--dy'); },
        back,
        addStation: () => stationDialog(),
        queue: () => { const q = $('#queue'); q.hidden = !q.hidden; $('#app').classList.toggle('queue-open', !q.hidden); if (!q.hidden) drawQueue(); },
        'seg-favs': () => setView('favs', null, 'root'),
        'seg-radio': () => setView('radio', null, 'root'),
        'v-songs': () => setView('songs'), 'v-albums': () => setView('albums'),
        'v-playlist': () => setView('playlist'), 'v-radio': () => setView('radio'), 'v-favs': () => setView('favs'),
    };
    document.addEventListener('click', (e) => {
        const b = e.target.closest('[data-act]');
        if (b) { actions[b.dataset.act]?.(); return; }
        const tb = e.target.closest('[data-tab]');
        if (tb) { tab(tb.dataset.tab); return; }
        const v = e.target.closest('[data-view]');
        if (v) setView(v.dataset.view);
    });
    gleam.on('menu', (a) => actions[a]?.());

    // ── The playlist: songs added by dragging or with a right click; it plays from the top ──────────────
    let dragging = null; // the id of the song being dragged
    function plAdd(ids, name) {
        const add = ids.filter((id) => !data.playlist.includes(id));
        if (!add.length) return;
        data.playlist.push(...add);
        save(true);
        gleam.ui.toast(T('plAdded', { name }));
        if (view === 'playlist' || view === 'home') render(true);
    }
    function plRemove(id) {
        data.playlist = data.playlist.filter((x) => x !== id);
        save(true);
        render(true);
    }
    function plClear() {
        data.playlist = [];
        fromPlaylist = false;
        save(true);
        render(true);
    }
    /** a song of the playlist moved before another (null: to the end) */
    function plMove(id, before) {
        if (id === before) return;
        const pl = data.playlist.filter((x) => x !== id);
        const i = before == null ? -1 : pl.indexOf(before);
        pl.splice(i < 0 ? pl.length : i, 0, id);
        data.playlist = pl;
        save(true);
        render(true);
    }
    const plSide = $('#side [data-view="playlist"]');
    plSide.addEventListener('dragover', (e) => { if (dragging == null) return; e.preventDefault(); e.dataTransfer.dropEffect = 'copy'; plSide.classList.add('is-drop'); });
    plSide.addEventListener('dragleave', () => plSide.classList.remove('is-drop'));
    plSide.addEventListener('drop', (e) => {
        e.preventDefault();
        plSide.classList.remove('is-drop');
        const t = tracks.get(dragging);
        if (t) plAdd([t.id], t.t);
    });

    // ── Menus of the theme (Bluegleam's .gleam-menu): a right click, the key of the menu, a long press ───
    function songMenu(t, items) {
        if (view === 'playlist') return [
            { label: T('play'), action: () => playPlaylist(t) },
            { label: T('plRemove'), action: () => plRemove(t.id) },
            '-',
            { label: T('plClear'), danger: true, action: plClear },
        ];
        return [
            { label: T('play'), action: () => playTrack(t, items) },
            data.playlist.includes(t.id) ? { label: T('plRemove'), action: () => plRemove(t.id) } : { label: T('plAdd'), action: () => plAdd([t.id], t.t) },
        ];
    }
    function albumMenu(a) {
        return [
            { label: T('play'), action: () => playTrack(a.tracks[0], a.tracks) },
            { label: T('plAdd'), action: () => plAdd(a.tracks.map((t) => t.id), a.name) },
        ];
    }
    function stationMenu(s, items) {
        return [
            { label: T('listen'), action: () => playStation(s, items) },
            { label: isFav(s) ? T('unfav') : T('fav'), action: () => toggleFav(s) },
            ...(isFav(s) ? [{ label: T('editStation'), action: () => stationDialog(s) }] : []),
        ];
    }
    onMenu($('#list'), '.album[data-key], .tile[data-id]', (box, x, y) => {
        if (box.matches('.album')) { const a = albums().find((v) => v.key === box.dataset.key); if (a) popMenu(x, y, albumMenu(a)); return; }
        const s = data.favs.find((v) => String(v.id) === box.dataset.id);
        if (s) popMenu(x, y, stationMenu(s, data.favs.slice()));
    });
    // the bar of what plays, on a computer: on top or at the bottom (a right click on it chooses)
    const drawBar = () => $('#app').classList.toggle('bar-top', data.bar === 'top');
    drawBar();
    const whole = matchMedia('(min-width: 641px) and (min-height: 301px)');
    onMenu($('#top'), '#top', (b, x, y) => {
        if (!whole.matches) return;
        popMenu(x, y, [
            { label: T('barTop'), checked: data.bar === 'top', action: () => { data.bar = 'top'; save(true); drawBar(); } },
            { label: T('barBottom'), checked: data.bar !== 'top', action: () => { data.bar = 'bottom'; save(true); drawBar(); } },
        ]);
    });
    onMenu($('#side'), '[data-view="playlist"]', (b, x, y) => popMenu(x, y, [
        { label: T('play'), disabled: !data.playlist.some((id) => tracks.has(id)), action: () => { const t = data.playlist.map((id) => tracks.get(id)).find(Boolean); if (t) playPlaylist(t); } },
        '-',
        { label: T('plClear'), danger: true, disabled: !data.playlist.length, action: plClear },
    ]));
    const vol = $('#vol');
    function drawVolume() {
        vol.value = au.muted ? 0 : au.volume;
        vol.style.setProperty('--at', vol.value);
        $('#mute').classList.toggle('is-muted', au.muted || au.volume === 0);
        $('#mute').classList.toggle('is-low', !au.muted && au.volume > 0 && au.volume < 0.5);
    }
    vol.addEventListener('input', () => { au.volume = +vol.value; au.muted = false; data.vol = au.volume; data.muted = false; drawVolume(); save(); });
    drawVolume();
    $('#cc').addEventListener('change', (e) => { data.radio.cc = e.target.value; save(); searchRadio(); });
    let typing = null;
    $('#q').addEventListener('input', () => {
        clearTimeout(typing);
        if (view === 'radio') typing = setTimeout(searchRadio, 600); else render();
    });
    $('#q').addEventListener('keydown', (e) => {
        if (e.key === 'Enter' && view === 'radio') { clearTimeout(typing); searchRadio(); }
        if (e.key === 'Escape' && e.target.value) { e.target.value = ''; e.target.dispatchEvent(new Event('input')); }
        if (e.key === 'ArrowDown') { e.preventDefault(); $('#list .rows')?.focus(); }
    });
    document.addEventListener('keydown', (e) => {
        const typingIn = e.target.closest('input, select, textarea');
        if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === 'f') { e.preventDefault(); $('#q').focus(); $('#q').select(); return; }
        if (typingIn) return;
        if (e.key === ' ' && !e.target.closest('button')) { e.preventDefault(); toggle(); }
        else if ((e.ctrlKey || e.metaKey) && e.key === 'ArrowRight') { e.preventDefault(); step(1); }
        else if ((e.ctrlKey || e.metaKey) && e.key === 'ArrowLeft') { e.preventDefault(); step(-1); }
        else if (e.key === 'MediaPlayPause') toggle();
        else if (e.key === 'MediaTrackNext') step(1);
        else if (e.key === 'MediaTrackPrevious') step(-1);
        else if (e.key === 'Escape') $('#app').classList.remove('sheet-open');
    });
    phone.addEventListener('change', () => { if (phone.matches && ['songs', 'albums'].includes(view) && !stack.length) stack = [['home', null]]; render(true); });
    // a song opened from Files with Gleamp: it plays at once (it doesn't join the library)
    // going away (the window closed, hidden, the tab left): what is waiting is saved now, not in a moment
    const leave = () => { keepPlace(); if (unsaved) save(true); };
    window.addEventListener('pagehide', leave);
    document.addEventListener('visibilitychange', () => { if (document.visibilityState === 'hidden') leave(); });

    $('#q').placeholder = view === 'radio' ? T('searchRadio') : T('search');
    render();
    drawNow();
    if (view === 'radio') { loadCountries(); searchRadio(); }
    const opened = gleam.launch.file;
    await loadLibrary();
    if (opened && isAudio(opened)) {
        const t = tracks.get(opened.id) || { id: opened.id, file: opened, dir: '', folder: 0, parent: '', scanned: false, ...fields(opened, null, '') };
        if (!tracks.has(t.id)) readTags(opened).then((tg) => { Object.assign(t, fields(opened, tg, '')); drawNow(); }).catch(() => {});
        playTrack(t, [t]);
    }
})();
]]></script>
</gleam-app>
