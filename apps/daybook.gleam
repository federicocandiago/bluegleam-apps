<?xml version="1.0" encoding="UTF-8"?>
<!--
  daybook.gleam — Diary («Diario»): a journal with a calendar, one page a day, in the look of the desktop's theme.
  Its own menu bar with hot keys (Esc or Alt, the F keys), the month on the left with the diary under it and the week of
  the year at its foot, the page on the right, a status line with the keys and the line and column; a zen mode with only
  the page (F9). Drawn with Bluegleam's own pieces: .gleam-menu, dialog.gleam-dialog, .btn, .field, .segmented, the
  colours of the theme, light and dark.
  <window bar="none">: the app has its own menu bar on a computer; a phone keeps Bluegleam's bar and ☰.
  The pages are kept in ONE file of the user's Files (Journal.diary, JSON inside, up to 99 diaries), opened again with
  gleam.files.remember / reopen; the settings (size and font of the page) are the app's data (gleam.data).
-->
<gleam-app id="net.bluegleam.daybook" version="1.0.0" author="Bluegleam">

  <translations>
    <lang code="en" default="true"><![CDATA[{
      "name": "Diary",
      "description": "A diary with a calendar, one page a day.",
      "info": "Write a page for each day; the calendar shows the days you wrote. Several diaries, find, print and export.\nYour pages are kept in one file of your Files (Journal.diary): create it or open it the first time.\nKeys: F1 help, F2 calendar, Shift+F2 six months, Ctrl+F find, F3 find next, F4 print a range, F5 open a diary; Esc or Alt for the menus.",
      "file": "Diary", "newBook": "New diary", "openBook": "Open a diary", "properties": "Properties", "import": "Import a text file", "printDay": "Print the day", "printRange": "Print a range", "export": "Export",
      "calendarMenu": "Calendar", "calendar": "Calendar", "six": "Six months", "jump": "Go to date",
      "find": "Find", "findNext": "Find next",
      "optionsMenu": "Options", "view": "Page", "zen": "Zen mode", "backup": "Backup", "datafile": "Data file",
      "helpMenu": "Help", "index": "Help", "keys": "Keys",

      "mb.file": "&File", "mb.calendar": "&Calendar", "mb.options": "&Options", "mb.help": "&Help",
      "m.new": "&New diary...", "m.open": "&Open a diary...", "m.properties": "Proper&ties...", "m.import": "&Import a text file...", "m.printDay": "&Print the day", "m.printRange": "Print a ran&ge...", "m.export": "&Export...",
      "m.calendar": "&Calendar", "m.six": "&Six months", "m.jump": "&Go to date...",
      "m.find": "&Find...", "m.findNext": "Find &next",
      "m.view": "&Page...", "m.zen": "&Zen mode", "m.backup": "&Backup...", "m.datafile": "Data &file...",
      "m.index": "&Help", "m.keys": "&Keys", "m.about": "&About Diary",
      "d.new": "Start a new diary", "d.open": "Open another diary", "d.properties": "Change the name of this diary", "d.import": "Insert a text file at the cursor", "d.printDay": "Print the page of this day", "d.printRange": "Print the pages between two dates", "d.export": "Save the pages between two dates in a file",
      "d.calendar": "Choose a day in the calendar", "d.six": "Choose a day among six months", "d.jump": "Go straight to a date",
      "d.find": "Find text in the diary", "d.findNext": "Go to the next place with the same text",
      "d.view": "Size and font of the page", "d.zen": "Only the page, nothing around it", "d.backup": "Save a copy of the data file", "d.datafile": "Choose the file of your diaries",
      "d.index": "The subjects of the help", "d.keys": "The keys of Diary", "d.about": "About Diary",

      "s.help": "F1-Help", "s.calendar": "F2-Calendar", "s.find": "Ctrl+F-Find", "s.menu": "Esc or Alt-Menu", "s.month": "Ctrl ←→-Month", "s.year": "Page Up/Down-Year", "s.enter": "Enter-Write on the day", "s.wait": "Opening the data file…",

      "i.current": "Diary", "i.number": "Diary # {n}", "i.created": "created {date}",
      "firstBook": "My diary", "lc": "Line {l}, column {c}", "prev": "The day before", "next": "The day after", "today": "Today", "showCalendar": "Calendar", "saved": "Saved.", "week": "Week {n}", "dayOfYear": "day {d} of {t}", "zen.enter": "Zen mode (F9)", "zen.exit": "Leave zen mode (Esc)",

      "b.ok": "OK", "b.cancel": "Cancel", "b.close": "Close", "b.delete": "Delete", "b.create": "Create Journal.diary", "b.open": "Open", "b.openFile": "Open a file", "b.openOther": "Open another", "b.newFile": "New file", "b.print": "Print", "b.export": "Export", "b.exportResults": "Export the results", "b.subjects": "Subjects", "b.back": "Back",

      "df.welcome": "Welcome to Diary", "df.intro": "Your diaries are kept in one file of your Files, Journal.diary. Create it now, or open the one you already have.", "df.title": "Data file", "df.current": "Your diaries are kept in", "df.none": "(no file)", "df.hint": "You can open another data file or start a new one.", "df.bad": "«{name}» is not a Diary data file, or it is damaged.", "df.readonly": "«{name}» is read only for you: your changes can't be saved there. Make a copy with Options › Backup, then open the copy.",
      "lb.newTitle": "New diary", "lb.propTitle": "Diary properties", "lb.openTitle": "Open a diary", "lb.name": "Name", "lb.default": "Open it when Diary starts", "lb.available": "Your diaries", "lb.noName": "Give the diary a name.", "lb.full": "There are already 99 diaries.", "lb.last": "This is your only diary: it can't be deleted.", "lb.delete1": "Delete the diary «{title}» and all its pages?", "lb.delete2": "Are you sure? The pages can't be brought back.",
      "j.title": "Go to date", "j.enter": "Date", "j.bad": "Choose a date between 1900 and 2099.",
      "pr.title": "Print a range", "ex.title": "Export", "pr.from": "From", "pr.to": "To", "pr.order": "The second date comes before the first.", "ex.format": "Format", "ex.md": "Markdown (.md)", "ex.txt": "Text (.txt)",
      "p.nothing": "There is nothing to print.", "ex.nothing": "There is nothing to export.", "ex.saved": "Saved in «{name}».",
      "f.title": "Find", "f.enter": "Text to find", "f.case": "Match upper and lower case", "f.count": "{n} days", "f.one": "1 day", "f.none": "No page has this text.", "f.type": "Write what you are looking for: the days that have it are listed here, the latest first.", "f.noMore": "No more «{q}».", "f.more": "+{n} more in this day",
      "vw.title": "Page", "vw.size": "Text size", "vw.font": "Font", "vw.theme": "The theme's", "vw.mono": "Monospace", "vw.sample": "Dear diary, today the sun came out at last.",
      "bk.done": "A copy of your diaries is in «{name}».",
      "ab.title": "About Diary", "ab.text": "Diary {v}\nA journal with a calendar, one page a day, in the look of your desktop.\nData file: {file}",
      "err.save": "The page could not be saved: {msg}",

      "h.index.title": "Help",
      "h.editor.title": "Writing", "h.editor": "Write the page of the day on the right: what you write belongs to the date above it.\nThe page is saved by itself a moment after you stop typing, and when you change day or diary; Ctrl+S saves at once. The line and column of the cursor are at the bottom right.\nSee also [keys|Keys] and [calendar|Calendar].",
      "h.keys.title": "Keys", "h.keys": "*F1* help, *F2* calendar, *Shift+F2* six months, *Ctrl+F* find, *F3* find next, *F4* print a range, *F5* open a diary, *F9* zen mode.\n*Esc* or *Alt* open the menus; *Alt* and the underlined letter opens one.\nThe other keys work as in every text box: Ctrl+C, Ctrl+V, Ctrl+Z…",
      "h.menu.title": "Menus", "h.menu": "Press *Esc* or *Alt* to open the menu bar, or hold Alt and press the underlined letter of a menu (Alt+F for File). Move with the arrows, press *Enter* to choose, or the underlined letter of an item; the status line explains the item you are on.\nOn a phone the same commands are in ☰.",
      "h.calendar.title": "Calendar", "h.calendar": "The calendar on the left shows the month of the page. The day of the page is coloured; the days with a page are bold with a dot, today has a ring. Click a day to write on it.\nWith the keyboard press *F2*: *arrows* a day or a week, *Ctrl+←/→* or *Tab* a month, *Page Up/Down* a year, *Space* today; *Enter* writes on the chosen day, *Esc* goes back to the day you were on.\nSee also [six|Six months] and [jump|Go to date].",
      "h.six.title": "Six months", "h.six": "*Shift+F2* shows six months at a time: click a day, or move with the arrows and press *Enter*.",
      "h.jump.title": "Go to date", "h.jump": "*Calendar › Go to date* takes you straight to a date.",
      "h.logbooks.title": "Diaries", "h.logbooks": "Pages can be kept apart in several diaries: work, travels, dreams...\n*File › New diary* starts one; the one marked to open at start is opened when Diary starts.\n*File › Open a diary* (F5) lists them; *Delete* there erases a diary and all its pages.\n*File › Properties* changes the name of the open diary.",
      "h.import.title": "Importing a text file", "h.import": "*File › Import a text file* puts a text file of your Files at the cursor: old notes, a page written elsewhere.",
      "h.print.title": "Printing and exporting", "h.print": "*File › Print the day* prints the page of the day, *Print a range* (F4) the pages between two dates; the print window of your browser can make a PDF too.\n*File › Export* saves the pages between two dates in a file of your Files, Markdown or plain text.",
      "h.find.title": "Finding text", "h.find": "*Calendar › Find* (Ctrl+F) lists, as you type, the days that have the text, the latest first, with the words around it. Click one to go there: the text is marked.\n*Find next* (F3) goes to the next place with the same text. *Export the results* saves those days in a file.",
      "h.zen.title": "Zen mode", "h.zen": "*F9*, the button above the page or *Options › Zen mode* leave only the page, in a column in the middle, the date above it. Move the mouse towards the edges for the day before and the day after, towards the top for the button that brings everything back; *Esc* or *F9* do it too. Your pages are saved as always.",
      "h.view.title": "Page", "h.view": "*Options › Page*: the size of the letters, and the font — the one of your theme, or a monospace one, as on a typewriter. The colours are always those of your theme, light or dark.",
      "h.datafile.title": "The data file", "h.datafile": "All your diaries are in one file of your Files, *Journal.diary* unless you named it otherwise. Diary remembers it and opens it by itself.\n*Options › Data file* opens another one or makes a new one; a .diary file opens from Files too, with *Open with*. Files keeps the older versions of it.\nSee also [backup|Backup].",
      "h.backup.title": "Backup", "h.backup": "*Options › Backup* saves a copy of the data file where you choose in your Files. To use a copy, open it with *Options › Data file*.",
      "h.dialogs.title": "Dialog boxes", "h.dialogs": "*Tab* moves to the next field, *Shift+Tab* to the one before. *Enter* does what the blue button says, *Esc* cancels. *F1* explains the box.",
      "h.about.title": "About Diary", "h.about": "Diary is a Dotgleam of Bluegleam: a journal with a calendar, one page a day. Your pages stay in your Files, encrypted like everything in Bluegleam."
    }]]></lang>
    <lang code="it"><![CDATA[{
      "name": "Diario",
      "description": "Un diario con il calendario, una pagina al giorno.",
      "info": "Scrivi una pagina per ogni giorno; il calendario mostra i giorni scritti. Più diari, ricerca, stampa ed esportazione.\nLe pagine stanno in un file dei tuoi File (Journal.diary): la prima volta lo crei o lo apri.\nTasti: F1 aiuto, F2 calendario, Maiusc+F2 sei mesi, Ctrl+F trova, F3 trova successivo, F4 stampa un intervallo, F5 apri un diario; Esc o Alt per i menu.",
      "file": "Diario", "newBook": "Nuovo diario", "openBook": "Apri un diario", "properties": "Proprietà", "import": "Importa un file di testo", "printDay": "Stampa il giorno", "printRange": "Stampa un intervallo", "export": "Esporta",
      "calendarMenu": "Calendario", "calendar": "Calendario", "six": "Sei mesi", "jump": "Vai alla data",
      "find": "Trova", "findNext": "Trova successivo",
      "optionsMenu": "Opzioni", "view": "Pagina", "zen": "Modalità zen", "backup": "Copia di sicurezza", "datafile": "File dati",
      "helpMenu": "Aiuto", "index": "Aiuto", "keys": "Tasti",

      "mb.file": "&File", "mb.calendar": "&Calendario", "mb.options": "&Opzioni", "mb.help": "&Aiuto",
      "m.new": "&Nuovo diario...", "m.open": "&Apri un diario...", "m.properties": "&Proprietà...", "m.import": "&Importa un file di testo...", "m.printDay": "Stampa il &giorno", "m.printRange": "Stampa un i&ntervallo...", "m.export": "&Esporta...",
      "m.calendar": "&Calendario", "m.six": "&Sei mesi", "m.jump": "&Vai alla data...",
      "m.find": "&Trova...", "m.findNext": "Trova s&uccessivo",
      "m.view": "&Pagina...", "m.zen": "Modalità &zen", "m.backup": "&Copia di sicurezza...", "m.datafile": "&File dati...",
      "m.index": "&Aiuto", "m.keys": "&Tasti", "m.about": "In&formazioni sul Diario",
      "d.new": "Comincia un nuovo diario", "d.open": "Apri un altro diario", "d.properties": "Cambia il nome di questo diario", "d.import": "Inserisci un file di testo al cursore", "d.printDay": "Stampa la pagina di questo giorno", "d.printRange": "Stampa le pagine fra due date", "d.export": "Salva in un file le pagine fra due date",
      "d.calendar": "Scegli un giorno nel calendario", "d.six": "Scegli un giorno fra sei mesi", "d.jump": "Vai dritto a una data",
      "d.find": "Trova un testo nel diario", "d.findNext": "Vai al punto successivo con lo stesso testo",
      "d.view": "Grandezza e carattere della pagina", "d.zen": "Solo la pagina, niente intorno", "d.backup": "Salva una copia del file dati", "d.datafile": "Scegli il file dei tuoi diari",
      "d.index": "Gli argomenti dell'aiuto", "d.keys": "I tasti del Diario", "d.about": "Informazioni sul Diario",

      "s.help": "F1-Aiuto", "s.calendar": "F2-Calendario", "s.find": "Ctrl+F-Trova", "s.menu": "Esc o Alt-Menu", "s.month": "Ctrl ←→-Mese", "s.year": "Pag Su/Giù-Anno", "s.enter": "Invio-Scrivi nel giorno", "s.wait": "Apro il file dati…",

      "i.current": "Diario", "i.number": "Diario n. {n}", "i.created": "creato il {date}",
      "firstBook": "Il mio diario", "lc": "Riga {l}, colonna {c}", "prev": "Il giorno prima", "next": "Il giorno dopo", "today": "Oggi", "showCalendar": "Calendario", "saved": "Salvato.", "week": "Settimana {n}", "dayOfYear": "giorno {d} di {t}", "zen.enter": "Modalità zen (F9)", "zen.exit": "Esci dalla modalità zen (Esc)",

      "b.ok": "OK", "b.cancel": "Annulla", "b.close": "Chiudi", "b.delete": "Elimina", "b.create": "Crea Journal.diary", "b.open": "Apri", "b.openFile": "Apri un file", "b.openOther": "Apri un altro", "b.newFile": "Nuovo file", "b.print": "Stampa", "b.export": "Esporta", "b.exportResults": "Esporta i risultati", "b.subjects": "Argomenti", "b.back": "Indietro",

      "df.welcome": "Benvenuto nel Diario", "df.intro": "I tuoi diari stanno in un file dei tuoi File, Journal.diary. Crealo adesso, oppure apri quello che hai già.", "df.title": "File dati", "df.current": "I tuoi diari stanno in", "df.none": "(nessun file)", "df.hint": "Puoi aprire un altro file dati o cominciarne uno nuovo.", "df.bad": "«{name}» non è un file dati del Diario, oppure è rovinato.", "df.readonly": "«{name}» per te è in sola lettura: le modifiche non si possono salvare lì. Fanne una copia con Opzioni › Copia di sicurezza e apri la copia.",
      "lb.newTitle": "Nuovo diario", "lb.propTitle": "Proprietà del diario", "lb.openTitle": "Apri un diario", "lb.name": "Nome", "lb.default": "Aprilo all'avvio del Diario", "lb.available": "I tuoi diari", "lb.noName": "Dai un nome al diario.", "lb.full": "Ci sono già 99 diari.", "lb.last": "È il tuo unico diario: non si può eliminare.", "lb.delete1": "Eliminare il diario «{title}» con tutte le sue pagine?", "lb.delete2": "Sicuro? Le pagine non si possono recuperare.",
      "j.title": "Vai alla data", "j.enter": "Data", "j.bad": "Scegli una data fra il 1900 e il 2099.",
      "pr.title": "Stampa un intervallo", "ex.title": "Esporta", "pr.from": "Dal", "pr.to": "Al", "pr.order": "La seconda data viene prima della prima.", "ex.format": "Formato", "ex.md": "Markdown (.md)", "ex.txt": "Testo (.txt)",
      "p.nothing": "Non c'è niente da stampare.", "ex.nothing": "Non c'è niente da esportare.", "ex.saved": "Salvato in «{name}».",
      "f.title": "Trova", "f.enter": "Testo da cercare", "f.case": "Distingui maiuscole e minuscole", "f.count": "{n} giorni", "f.one": "1 giorno", "f.none": "Nessuna pagina contiene questo testo.", "f.type": "Scrivi quello che cerchi: qui compaiono i giorni che lo contengono, i più recenti per primi.", "f.noMore": "Non ci sono altri «{q}».", "f.more": "+{n} altri in questo giorno",
      "vw.title": "Pagina", "vw.size": "Grandezza del testo", "vw.font": "Carattere", "vw.theme": "Quello del tema", "vw.mono": "Monospazio", "vw.sample": "Caro diario, oggi finalmente è uscito il sole.",
      "bk.done": "Una copia dei tuoi diari è in «{name}».",
      "ab.title": "Informazioni sul Diario", "ab.text": "Diario {v}\nUn diario con il calendario, una pagina al giorno, con l'aspetto della tua scrivania.\nFile dati: {file}",
      "err.save": "La pagina non è stata salvata: {msg}",

      "h.index.title": "Aiuto",
      "h.editor.title": "Scrivere", "h.editor": "Scrivi la pagina del giorno a destra: quello che scrivi appartiene alla data sopra.\nLa pagina si salva da sola un attimo dopo che smetti di scrivere, e quando cambi giorno o diario; Ctrl+S salva subito. Riga e colonna del cursore sono in basso a destra.\nVedi anche [keys|Tasti] e [calendar|Calendario].",
      "h.keys.title": "Tasti", "h.keys": "*F1* aiuto, *F2* calendario, *Maiusc+F2* sei mesi, *Ctrl+F* trova, *F3* trova successivo, *F4* stampa un intervallo, *F5* apri un diario, *F9* modalità zen.\n*Esc* o *Alt* aprono i menu; *Alt* e la lettera sottolineata ne aprono uno.\nGli altri tasti funzionano come in ogni casella di testo: Ctrl+C, Ctrl+V, Ctrl+Z…",
      "h.menu.title": "Menu", "h.menu": "Premi *Esc* o *Alt* per aprire la barra dei menu, oppure tieni premuto Alt e premi la lettera sottolineata di un menu (Alt+F per File). Muoviti con le frecce, premi *Invio* per scegliere, o la lettera sottolineata di una voce; la riga di stato spiega la voce su cui sei.\nSul telefono gli stessi comandi sono in ☰.",
      "h.calendar.title": "Calendario", "h.calendar": "Il calendario a sinistra mostra il mese della pagina. Il giorno della pagina è colorato; i giorni con una pagina sono in grassetto con un puntino, oggi ha un anello. Fai clic su un giorno per scriverci.\nCon la tastiera premi *F2*: *frecce* un giorno o una settimana, *Ctrl+←/→* o *Tab* un mese, *Pag Su/Giù* un anno, *barra spaziatrice* oggi; *Invio* scrive nel giorno scelto, *Esc* torna al giorno di prima.\nVedi anche [six|Sei mesi] e [jump|Vai alla data].",
      "h.six.title": "Sei mesi", "h.six": "*Maiusc+F2* mostra sei mesi insieme: fai clic su un giorno, oppure muoviti con le frecce e premi *Invio*.",
      "h.jump.title": "Vai alla data", "h.jump": "*Calendario › Vai alla data* ti porta dritto a una data.",
      "h.logbooks.title": "Diari", "h.logbooks": "Le pagine si possono tenere separate in più diari: lavoro, viaggi, sogni...\n*File › Nuovo diario* ne comincia uno; quello segnato per l'avvio si apre quando parte il Diario.\n*File › Apri un diario* (F5) li elenca; lì *Elimina* cancella un diario con tutte le sue pagine.\n*File › Proprietà* cambia il nome del diario aperto.",
      "h.import.title": "Importare un file di testo", "h.import": "*File › Importa un file di testo* inserisce al cursore un file di testo dei tuoi File: vecchi appunti, una pagina scritta altrove.",
      "h.print.title": "Stampare ed esportare", "h.print": "*File › Stampa il giorno* stampa la pagina del giorno, *Stampa un intervallo* (F4) le pagine fra due date; la finestra di stampa del browser fa anche il PDF.\n*File › Esporta* salva le pagine fra due date in un file dei tuoi File, Markdown o testo semplice.",
      "h.find.title": "Trovare un testo", "h.find": "*Calendario › Trova* (Ctrl+F) elenca, mentre scrivi, i giorni che contengono il testo, i più recenti per primi, con le parole intorno. Fai clic su uno per andarci: il testo è segnato.\n*Trova successivo* (F3) va al punto successivo con lo stesso testo. *Esporta i risultati* salva quei giorni in un file.",
      "h.zen.title": "Modalità zen", "h.zen": "*F9*, il pulsante sopra la pagina oppure *Opzioni › Modalità zen* lasciano solo la pagina, in una colonna al centro, con la data sopra. Avvicina il mouse ai bordi per il giorno prima e il giorno dopo, in alto per il pulsante che riporta tutto; anche *Esc* o *F9* lo fanno. Le pagine si salvano come sempre.",
      "h.view.title": "Pagina", "h.view": "*Opzioni › Pagina*: la grandezza delle lettere e il carattere, quello del tuo tema oppure uno monospazio, come a macchina. I colori sono sempre quelli del tuo tema, chiaro o scuro.",
      "h.datafile.title": "Il file dati", "h.datafile": "Tutti i tuoi diari stanno in un file dei tuoi File, *Journal.diary* se non l'hai chiamato diversamente. Il Diario se lo ricorda e lo apre da solo.\n*Opzioni › File dati* ne apre un altro o ne crea uno nuovo; un file .diary si apre anche da File, con *Apri con*. File ne conserva le versioni precedenti.\nVedi anche [backup|Copia di sicurezza].",
      "h.backup.title": "Copia di sicurezza", "h.backup": "*Opzioni › Copia di sicurezza* salva una copia del file dati dove scegli nei tuoi File. Per usare una copia, aprila con *Opzioni › File dati*.",
      "h.dialogs.title": "Finestre di dialogo", "h.dialogs": "*Tab* va al campo dopo, *Maiusc+Tab* a quello prima. *Invio* fa quello che dice il pulsante blu, *Esc* annulla. *F1* spiega la finestra.",
      "h.about.title": "Informazioni sul Diario", "h.about": "Il Diario è una Dotgleam di Bluegleam: un diario con il calendario, una pagina al giorno. Le tue pagine restano nei tuoi File, cifrate come tutto in Bluegleam."
    }]]></lang>
  </translations>

  <icon><![CDATA[<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 48 48"><defs><linearGradient id="c" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#5b606e"/><stop offset=".55" stop-color="#363a46"/><stop offset="1" stop-color="#1f222a"/></linearGradient><linearGradient id="p" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#ffffff"/><stop offset="1" stop-color="#ebe6da"/></linearGradient><linearGradient id="g" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff" stop-opacity=".6"/><stop offset="1" stop-color="#fff" stop-opacity="0"/></linearGradient><linearGradient id="au" x1="0" x2="1"><stop offset="0" stop-color="#ffe58a"/><stop offset=".5" stop-color="#f2c14e"/><stop offset="1" stop-color="#c58d1f"/></linearGradient><linearGradient id="s" x1="0" x2="1"><stop offset="0" stop-color="#46404c"/><stop offset=".6" stop-color="#2a2530"/><stop offset="1" stop-color="#1c1820"/></linearGradient><pattern id="cloth" width="2" height="2" patternUnits="userSpaceOnUse" patternTransform="rotate(45)"><path d="M0 0h2" stroke="#000" stroke-opacity=".07" stroke-width=".8"/></pattern></defs><rect x="9" y="6" width="34" height="38" rx="3" fill="url(#p)" stroke="#c9bfa8" stroke-width=".8"/><path d="M11 42.2h31M11 43.3h31M41.4 9v31M42.4 9v31" stroke="#d9d0bd" stroke-width=".5"/><rect x="5" y="4" width="34" height="38" rx="3.5" fill="url(#c)" stroke="#15171d" stroke-width=".9"/><rect x="5" y="4" width="34" height="38" rx="3.5" fill="url(#cloth)"/><path d="M5 7.5A3.5 3.5 0 0 1 8.5 4H13v38H8.5A3.5 3.5 0 0 1 5 38.5Z" fill="url(#s)"/><path d="M6 10.5h6.4M6 12h6.4M6 34h6.4M6 35.5h6.4" stroke="#c9a34a" stroke-width=".7"/><path d="M30.5 4h5A3.5 3.5 0 0 1 39 7.5v5Z" fill="url(#s)"/><path d="M39 33.5v5a3.5 3.5 0 0 1-3.5 3.5h-5Z" fill="url(#s)"/><g transform="translate(26 23.5) scale(.62) rotate(38) translate(-27 -23)"><path d="M27 39 18.6 23.4C18 15.6 22 10.4 27 7c5 3.4 9 8.6 8.4 16.4Z" fill="url(#au)" stroke="#8a6212" stroke-width="1.1" stroke-linejoin="round"/><path d="M19.8 17.6Q27 14.6 34.2 17.6" fill="none" stroke="#8a6212" stroke-width="1"/><path d="M27 39V26.4" stroke="#6b4a0f" stroke-width="1.5"/><circle cx="27" cy="24.2" r="2.6" fill="#6b4a0f"/></g><path d="M13 5.2h22.4A3.4 3.4 0 0 1 38.8 8.6v4C30 9.8 21 10.4 13 13.4Z" fill="url(#g)"/><path d="M31 39.6h4.6v7.4l-2.3-1.8-2.3 1.8Z" fill="#e2553f" stroke="#a5321f" stroke-width=".6" stroke-linejoin="round"/></svg>]]></icon>

  <window width="980" height="640" bar="none"/>

  <opens types=".diary"/>

  <menu>
    <menu label="file">
      <item label="newBook" action="new" icon="new"/>
      <item label="openBook" action="open" shortcut="F5" icon="open"/>
      <item label="properties" action="properties" icon="edit"/>
      <item label="import" action="import" icon="upload"/>
      <separator/>
      <item label="printDay" action="printDay" icon="print"/>
      <item label="printRange" action="printRange" shortcut="F4" icon="print"/>
      <item label="export" action="export" icon="download"/>
    </menu>
    <menu label="calendarMenu" icon="month">
      <item label="calendar" action="calendar" shortcut="F2"/>
      <item label="six" action="six" shortcut="Shift+F2"/>
      <item label="jump" action="jump"/>
      <separator/>
      <item label="find" action="find" shortcut="Ctrl+F"/>
      <item label="findNext" action="findNext" shortcut="F3"/>
    </menu>
    <menu label="optionsMenu" icon="settings">
      <item label="view" action="view"/>
      <item label="zen" action="zen" shortcut="F9"/>
      <separator/>
      <item label="backup" action="backup"/>
      <item label="datafile" action="datafile"/>
    </menu>
    <menu label="helpMenu" icon="help">
      <item label="index" action="index" shortcut="F1"/>
      <item label="keys" action="keys"/>
    </menu>
  </menu>

  <style><![CDATA[
    html, body { height: 100%; overflow: hidden; }
    [hidden] { display: none !important; }
    #app { position: absolute; inset: 0; display: grid; grid-template-rows: auto minmax(0, 1fr) auto; color: var(--gleam-text); background: var(--gleam-bg); }
    #menubar { grid-row: 1; }
    #main { grid-row: 2; }
    #status { grid-row: 3; }

    /* the menu bar of the app, with the hot keys underlined */
    #menubar { display: flex; align-items: center; gap: 2px; padding: 3px 6px; background: var(--gleam-surface); border-bottom: 1px solid var(--gleam-border); }
    #menubar .mb { padding: 4px 10px; font: inherit; color: inherit; background: none; border: 0; border-radius: var(--gleam-radius-small); cursor: default; }
    #menubar .mb:hover { background: var(--gleam-hover); }
    #menubar .mb.is-open { background: var(--gleam-selected); }
    #menubar .mb:focus-visible { outline: none; box-shadow: var(--gleam-focus); }
    #menubar .is-right { margin-left: auto; }
    #menubar.is-idle .mb { color: var(--gleam-muted); }
    .hk { text-decoration: underline; text-underline-offset: 2px; }
    .gleam-menu kbd { border: 0; background: none; padding: 0 0 0 18px; }

    /* the month and the log book on the left, the page on the right */
    #main { display: grid; grid-template-columns: 276px minmax(0, 1fr); gap: 12px; min-height: 0; padding: 12px; }
    #side { display: flex; flex-direction: column; gap: 12px; min-height: 0; overflow: auto; }
    .panel { background: var(--gleam-surface); border: 1px solid var(--gleam-border); border-radius: var(--gleam-radius); }
    #cal { padding: 10px 10px 12px; }
    #cal.is-active { border-color: var(--gleam-accent); box-shadow: var(--gleam-focus); }
    .month-head { display: flex; align-items: center; gap: 4px; margin-bottom: 6px; }
    .month-head strong { flex: 1; text-align: center; font-size: 1.02em; }
    .month-head .icon-btn { width: 28px; height: 28px; padding: 0; font-size: 18px; line-height: 1; }
    .days { display: grid; grid-template-columns: repeat(7, minmax(0, 1fr)); gap: 2px; text-align: center; }
    .wd { padding: 2px 0 4px; font-size: .78em; font-weight: 600; color: var(--gleam-muted); }
    .day { position: relative; height: 30px; padding: 0; font: inherit; font-variant-numeric: tabular-nums; color: inherit; background: none; border: 0; border-radius: var(--gleam-radius-small); cursor: pointer; }
    .day:hover { background: var(--gleam-hover); }
    .day.is-dated { font-weight: 700; color: var(--gleam-accent); }
    .day.is-dated::after { content: ""; position: absolute; left: 50%; bottom: 3px; width: 4px; height: 4px; margin-left: -2px; border-radius: 50%; background: currentColor; }
    .day.is-today { box-shadow: inset 0 0 0 1.5px var(--gleam-accent); }
    .day.is-current { color: var(--gleam-accent-text); background: var(--gleam-primary); text-shadow: 0 -1px 0 rgba(0, 0, 0, .2); }
    .day.is-current::after { background: var(--gleam-accent-text); }
    .day:focus-visible { outline: none; box-shadow: var(--gleam-focus); }
    #info { display: grid; gap: 2px; padding: 12px 14px; }
    /* the week and the day of the year of the page shown, quiet, at the foot of the column */
    #when { margin-top: auto; padding: 0 6px 2px; color: var(--gleam-muted); font-size: .84em; line-height: 1.5; opacity: .8; }
    #info .book-title { justify-self: start; max-width: 100%; margin: 0 -6px; padding: 1px 6px; font: inherit; font-size: 1.05em; font-weight: 600; text-align: left; color: inherit; overflow-wrap: anywhere; background: none; border: 0; border-radius: var(--gleam-radius-small); }
    #info button.book-title { cursor: pointer; }
    #info button.book-title:hover { background: var(--gleam-hover); }
    #info button.book-title:focus-visible { outline: none; box-shadow: var(--gleam-focus); }

    #page { position: relative; display: flex; flex-direction: column; min-height: 0; overflow: hidden; }
    #page-head { display: grid; grid-template-columns: minmax(0, 1fr) minmax(0, max-content) minmax(0, 1fr); align-items: center; align-self: stretch; gap: 4px; width: 100%; box-sizing: border-box; max-width: none; margin: 0; padding: 6px 8px; border-bottom: 1px solid var(--gleam-border); }
    #page-head .head-side { display: flex; align-items: center; gap: 4px; }
    #page-head .head-side.is-end { justify-content: flex-end; }
    #page-head .icon-btn { width: 30px; height: 30px; padding: 0; font-size: 18px; line-height: 1; }
    #date { min-width: 0; margin: 0 4px; overflow: hidden; font-size: 1.04em; font-weight: 600; text-align: center; white-space: nowrap; text-overflow: ellipsis; }
    #cal-toggle { display: none; transition: transform .18s; }
    #app.cal-open #cal-toggle { transform: rotate(180deg); }
    :root[data-motion="reduced"] #cal-toggle { transition: none; }
    #page #text { flex: 1; min-height: 0; width: 100%; box-sizing: border-box; margin: 0; padding: 14px 18px; resize: none; color: var(--gleam-text);
      font: var(--page-size, 16px)/1.6 var(--gleam-font); background: transparent; border: 0; border-radius: 0 0 var(--gleam-radius) var(--gleam-radius); box-shadow: none; outline: none; }
    #page #text.is-mono { font-family: var(--gleam-mono); }
    #page #text[readonly] { cursor: default; }
    /* the status line: the keys of the moment (a click works too), what a menu item does, the clock */
    #status { display: flex; align-items: center; gap: 2px; min-height: 30px; padding: 2px 8px; font-size: .84em; color: var(--gleam-muted); background: var(--gleam-surface); border-top: 1px solid var(--gleam-border); }
    #status .hint { display: inline-flex; align-items: center; gap: 5px; padding: 2px 8px; font: inherit; color: inherit; background: none; border: 0; border-radius: var(--gleam-radius-small); }
    #status button.hint { cursor: pointer; }
    #status button.hint:hover { color: var(--gleam-text); background: var(--gleam-hover); }
    #status .desc { padding: 0 8px; color: var(--gleam-text); }
    #status .spacer { flex: 1; }
    #status .book { min-width: 0; padding: 2px 8px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; font: inherit; color: inherit; background: none; border: 0; border-radius: var(--gleam-radius-small); cursor: pointer; }
    #status .book:hover { color: var(--gleam-text); background: var(--gleam-hover); }
    #status .lc { padding: 0 6px 0 12px; white-space: nowrap; font-variant-numeric: tabular-nums; border-left: 1px solid var(--gleam-border); }
    #status kbd, .keys kbd { padding: 0 5px; font: inherit; font-size: .92em; color: var(--gleam-text); background: var(--gleam-sunken); border: 1px solid var(--gleam-border); border-radius: 4px; }

    /* dialog boxes: Bluegleam's, a few of the app's own pieces in them */
    dialog.gleam-dialog.is-wide { width: min(640px, calc(100% - 24px)); }
    dialog.gleam-dialog.is-six { width: min(860px, calc(100% - 24px)); }
    .dialog-body { display: grid; gap: 14px; }
    .dialog-body p { margin: 0; line-height: 1.5; }
    .dialog-body .segmented { justify-self: start; }
    .field > .segmented { justify-self: start; }
    .listbox { max-height: 260px; overflow: auto; padding: 4px; background: var(--gleam-surface); border: 1px solid var(--gleam-border); border-radius: var(--gleam-radius-small); }
    .listbox:focus-visible { outline: none; box-shadow: var(--gleam-focus); }
    .listbox .opt { display: flex; gap: 10px; padding: 7px 10px; border-radius: 4px; cursor: pointer; }
    .listbox .opt:hover { background: var(--gleam-hover); }
    .listbox .opt.is-on { background: var(--gleam-selected); font-weight: 600; }
    .listbox .opt small { margin-left: auto; color: var(--gleam-muted); font-weight: 400; }
    .six { display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 14px; }
    .six .month { padding: 8px; border: 1px solid var(--gleam-border); border-radius: var(--gleam-radius-small); }
    .six .month.is-active { border-color: var(--gleam-accent); }
    .six .month-head { justify-content: center; }
    .six .day { height: 26px; }
    .six-nav { display: flex; align-items: center; justify-content: center; gap: 8px; }
    .results { display: grid; gap: 2px; max-height: min(46vh, 380px); overflow: auto; margin: -4px -6px 0; padding: 0 2px; }
    .result { display: grid; gap: 2px; padding: 8px 10px; font: inherit; color: inherit; text-align: left; background: none; border: 0; border-radius: var(--gleam-radius-small); cursor: pointer; }
    .result:hover { background: var(--gleam-hover); }
    .result:focus-visible { outline: none; background: var(--gleam-selected); }
    .result .when { font-weight: 600; }
    .result .what { color: var(--gleam-muted); overflow-wrap: anywhere; }
    .result mark { color: inherit; background: color-mix(in srgb, var(--gleam-accent) 30%, transparent); border-radius: 2px; }
    .result small { color: var(--gleam-muted); }
    .preview { max-height: min(60vh, 520px); margin: 0; padding: 12px 14px; overflow: auto; font: 13px/1.5 var(--gleam-mono); white-space: pre-wrap; background: var(--gleam-sunken); border-radius: var(--gleam-radius-small); }
    .sizes { display: flex; align-items: center; gap: 8px; }
    .sizes output { min-width: 48px; text-align: center; font-variant-numeric: tabular-nums; }
    .sample { padding: 10px 14px; line-height: 1.6; background: var(--gleam-sunken); border-radius: var(--gleam-radius-small); }
    .welcome-icon { display: block; width: 64px; height: 64px; margin: 2px auto 0; }
    .help-body { min-height: 180px; max-height: min(56vh, 460px); overflow: auto; }
    .help-body p { margin: 0 0 .8em; }
    .help-body strong { font-weight: 650; }
    .link { padding: 0; font: inherit; color: var(--gleam-accent); text-decoration: underline; text-underline-offset: 2px; background: none; border: 0; cursor: pointer; }
    .link:focus-visible { outline: none; box-shadow: var(--gleam-focus); border-radius: 3px; }
    .letters { display: grid; grid-template-columns: repeat(13, minmax(0, 1fr)); gap: 4px; }
    .letters button { padding: 4px 0; font: inherit; font-weight: 600; color: var(--gleam-accent); background: none; border: 0; border-radius: 4px; cursor: pointer; }
    .letters button:hover { background: var(--gleam-hover); }
    .letters button.is-on { color: var(--gleam-accent-text); background: var(--gleam-primary); }
    .letters button:disabled { color: var(--gleam-muted); opacity: .4; cursor: default; background: none; }
    .topics { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); justify-items: start; gap: 8px 24px; }

    /* zen: only the page, a column in the middle, the date above; the edges and the way out show near the mouse */
    #page-head #zen-btn svg { display: block; }
    .zen-only { display: none; }
    #app.is-zen { grid-template-rows: minmax(0, 1fr); }
    #app.is-zen #menubar, #app.is-zen #side, #app.is-zen #status, #app.is-zen #page-head { display: none !important; }
    #app.is-zen #main { grid-row: 1; grid-template-columns: minmax(0, 1fr); grid-template-rows: minmax(0, 1fr); gap: 0; padding: 0; }
    #app.is-zen #page { grid-row: 1; border: 0; border-radius: 0; background: var(--gleam-surface); }
    #app.is-zen .zen-only { display: block; }
    #app.is-zen #zen-date { position: absolute; top: 22px; left: 50%; transform: translateX(-50%); max-width: calc(100% - 120px); overflow: hidden; color: var(--gleam-muted); font-size: .88em; letter-spacing: .02em; white-space: nowrap; text-overflow: ellipsis; opacity: .8; }
    #app.is-zen #page #text { align-self: center; max-width: 68ch; padding: 64px 28px 18vh; font-size: calc(var(--page-size, 16px) * 1.15); line-height: 1.75; border-radius: 0; }
    #app.is-zen .zen-edge, #app.is-zen #zen-exit { position: absolute; z-index: 2; display: grid; place-items: center; width: 40px; height: 40px; padding: 0; font-size: 22px; line-height: 1; color: var(--gleam-muted); opacity: 0; transition: opacity .2s; }
    #app.is-zen .zen-edge { top: 50%; transform: translateY(-50%); }
    #app.is-zen .zen-edge.is-prev { left: 12px; }
    #app.is-zen .zen-edge.is-next { right: 12px; }
    #app.is-zen #zen-exit { top: 12px; right: 12px; }
    #app.is-zen.near-left .zen-edge.is-prev, #app.is-zen.near-right .zen-edge.is-next, #app.is-zen.near-top #zen-exit, #app.is-zen .zen-only:focus-visible { opacity: 1; }
    @media (pointer: coarse) {
      #app.is-zen .zen-edge, #app.is-zen #zen-exit { opacity: .45; }
      #app.is-zen .zen-edge { top: auto; bottom: 14px; transform: none; }
    }
    :root[data-motion="reduced"] #app.is-zen .zen-edge, :root[data-motion="reduced"] #app.is-zen #zen-exit { transition: none; }

    #print { display: none; }
    @media print {
      #app, dialog { display: none !important; }
      #print { display: block; margin: 0; font: 11pt/1.5 Georgia, "Times New Roman", serif; color: #000; background: #fff; }
      #print h1 { margin: 0 0 14pt; font-size: 18pt; }
      #print h2 { margin: 16pt 0 4pt; font-size: 12pt; break-after: avoid; }
      #print p { margin: 0; white-space: pre-wrap; }
    }

    /* a phone: Bluegleam's bar with ☰ above, one column, the month when the date is tapped */
    @media (max-width: 640px) {
      #menubar { display: none; }
      #main { grid-template-columns: minmax(0, 1fr); grid-template-rows: auto minmax(0, 1fr); gap: 8px; padding: 8px; }
      #side { grid-row: 1; }
      #page { grid-row: 2; }
      #app:not(.cal-open) #main { grid-template-rows: 0 minmax(0, 1fr); gap: 0 8px; }
      #app.is-zen #main, #app.is-zen:not(.cal-open) #main { grid-template-rows: minmax(0, 1fr); gap: 0; padding: 0; }
      #app.is-zen #page #text { padding: 56px 20px 12vh; }
      #side { display: none; }
      #app.cal-open #side { display: flex; }
      #info, #when { display: none; }
      #cal-toggle { display: inline-grid; }
      #status .hint { display: none; }
      .six { grid-template-columns: minmax(0, 1fr); }
      .topics { grid-template-columns: minmax(0, 1fr); }
    }
  ]]></style>

  <body><![CDATA[
    <div id="app">
      <nav id="menubar" role="menubar"></nav>
      <div id="main">
        <aside id="side">
          <section class="panel" id="cal"></section>
          <section class="panel" id="info"></section>
          <div id="when"></div>
        </aside>
        <section class="panel" id="page">
          <header id="page-head">
            <span class="head-side"><button type="button" class="icon-btn" id="prev">‹</button></span>
            <h2 id="date"></h2>
            <span class="head-side is-end"><button type="button" class="icon-btn" id="zen-btn"><svg viewBox="0 0 16 16" width="16" height="16" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M2 6V2h4M10 2h4v4M14 10v4h-4M6 14H2v-4"/></svg></button><button type="button" class="icon-btn" id="cal-toggle" aria-expanded="false">▾</button><button type="button" class="icon-btn" id="next">›</button></span>
          </header>
          <div id="zen-date" class="zen-only"></div>
          <textarea id="text" spellcheck="false" autocomplete="off" readonly></textarea>
          <button type="button" class="icon-btn zen-only zen-edge is-prev" id="zen-prev">‹</button>
          <button type="button" class="icon-btn zen-only zen-edge is-next" id="zen-next">›</button>
          <button type="button" class="icon-btn zen-only" id="zen-exit"><svg viewBox="0 0 16 16" width="16" height="16" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M6 2v4H2M14 6h-4V2M10 14v-4h4M2 10h4v4"/></svg></button>
        </section>
      </div>
      <footer id="status"></footer>
    </div>
    <div id="print"></div>
  ]]></body>

  <script><![CDATA[(() => {
    'use strict';

    // ═══════════════ Texts, numbers, dates ═══════════════
    const t = (key, vars) => gleam.t(key, vars);
    const lang = String(gleam.lang || 'en').slice(0, 2);
    const clamp = (v, lo, hi) => Math.max(lo, Math.min(hi, v));
    const p2 = (n) => String(n).padStart(2, '0');
    const len = (s) => [...String(s)].length;
    const mk = (y, m, d) => { const x = new Date(2000, 0, 1, 12); x.setFullYear(y, m, d); return x; };
    const today = () => { const n = new Date(); return mk(n.getFullYear(), n.getMonth(), n.getDate()); };
    const keyOf = (d) => `${d.getFullYear()}-${p2(d.getMonth() + 1)}-${p2(d.getDate())}`;
    const fromKey = (k) => { const [y, m, d] = k.split('-').map(Number); return mk(y, m - 1, d); };
    const addDays = (d, n) => mk(d.getFullYear(), d.getMonth(), d.getDate() + n);
    const addMonths = (d, n) => { const last = mk(d.getFullYear(), d.getMonth() + n + 1, 0).getDate(); return mk(d.getFullYear(), d.getMonth() + n, Math.min(d.getDate(), last)); };
    const inRange = (d) => d.getFullYear() >= 1900 && d.getFullYear() <= 2099;
    const DAY_KEY = /^\d{4}-\d{2}-\d{2}$/;
    const capital = (s) => s.charAt(0).toLocaleUpperCase(lang) + s.slice(1);
    const wdFormat = new Intl.DateTimeFormat(lang, { weekday: 'short' });
    const monthFormat = new Intl.DateTimeFormat(lang, { month: 'long' });
    const weekday = (d) => capital(wdFormat.format(d).replace(/\./g, '')).slice(0, 3);
    const monthTitle = (y, m) => `${capital(monthFormat.format(mk(y, m, 1)))} ${y}`;
    const FIRST_DAY = lang === 'en' ? 0 : 1; // the week starts on Sunday in English, as in the original; on Monday elsewhere
    const dayNames = [0, 1, 2, 3, 4, 5, 6].map((i) => capital(wdFormat.format(mk(2023, 0, 1 + ((FIRST_DAY + i) % 7))).replace(/\./g, '')).slice(0, 2));

    // dates as the user's language writes them (10/12/2026 in Italian, 12/10/2026 in English)
    const shortDate = new Intl.DateTimeFormat(lang, { day: '2-digit', month: '2-digit', year: 'numeric' });
    const fmtDate = (d) => shortDate.format(d);
    const dateTitle = (d) => `${weekday(d)} ${fmtDate(d)}`;
    /** "&File" → the text and the position of the hot key */
    const hot = (label) => { const i = label.indexOf('&'); return i < 0 ? { text: label, at: -1, key: '' } : { text: label.slice(0, i) + label.slice(i + 1), at: i, key: label.charAt(i + 1).toLocaleUpperCase(lang) }; };
    const plain = (label) => hot(label).text;

    // ═══════════════ Settings: the app's data ═══════════════
    const DEFAULTS = { size: 16, font: 'theme' };
    let state = null, prefs = { ...DEFAULTS };
    function loadState(saved) {
      const s = saved && typeof saved === 'object' ? saved : {};
      const p = { ...DEFAULTS, ...(s.prefs && typeof s.prefs === 'object' ? s.prefs : {}) };
      p.size = clamp(Math.round(Number(p.size) || 16), 12, 26);
      if (!['theme', 'mono'].includes(p.font)) p.font = 'theme';
      state = { fileKey: typeof s.fileKey === 'string' ? s.fileKey : '', fileName: String(s.fileName || ''), export: s.export && typeof s.export === 'object' ? s.export : null, prefs: p };
      prefs = { size: p.size, font: p.font };
      state.prefs = prefs;
    }
    let prefsTimer = 0;
    function savePrefs() {
      clearTimeout(prefsTimer);
      prefsTimer = setTimeout(() => gleam.data.set(state, { force: true }).catch((e) => gleam.ui.toast(e.message)), 250);
    }

    // ═══════════════ The data file: every log book, in one JSON file of the user's Files ═══════════════
    let file = null; // the file given to this window: { id, name, type, size, revision, editable }
    let db = null;   // { format, version, default, books: [{ n, title, created, days: { "2026-12-10": "text" } }] }
    const newDb = () => ({ format: 'Diary', version: 1, default: 1, books: [{ n: 1, title: t('firstBook'), created: keyOf(today()), days: {} }] });
    const serialize = (d) => JSON.stringify(d, null, 1) + '\n';
    function parseDb(text) {
      const raw = JSON.parse(String(text).replace(/^﻿/, ''));
      if (!raw || typeof raw !== 'object' || !Array.isArray(raw.books)) throw new Error('format');
      const books = [];
      raw.books.forEach((b) => {
        if (!b || typeof b !== 'object') return;
        let n = Number(b.n);
        if (!Number.isInteger(n) || n < 1 || n > 99 || books.some((x) => x.n === n)) n = [...Array(99).keys()].map((i) => i + 1).find((i) => !books.some((x) => x.n === i)) || 0;
        if (!n) return;
        const days = {};
        if (b.days && typeof b.days === 'object') Object.entries(b.days).forEach(([k, v]) => { if (DAY_KEY.test(k) && typeof v === 'string' && v !== '' && inRange(fromKey(k))) days[k] = v; });
        books.push({ n, title: String(b.title ?? '').slice(0, 40) || `#${n}`, created: DAY_KEY.test(String(b.created)) ? String(b.created) : keyOf(today()), days });
      });
      if (!books.length) throw new Error('format');
      books.sort((a, b) => a.n - b.n);
      return { format: 'Diary', version: 1, default: books.some((b) => b.n === raw.default) ? raw.default : 0, books };
    }
    const findBook = (d, n) => d.books.find((b) => b.n === n);
    const book = () => (db ? findBook(db, bookN) || db.books[0] : null);
    const hasText = (b, k) => !!(b && b.days[k] && b.days[k].trim());
    const freeNumber = (d) => [...Array(99).keys()].map((i) => i + 1).find((i) => !findBook(d, i)) || 0;
    const pageCount = (d) => d.books.reduce((sum, b) => sum + Object.values(b.days).filter((v) => v.trim()).length, 0);

    // changes wait a moment, then the whole file is written; if another window wrote it meanwhile, the file is read
    // again and the changes of this window are made once more on it (ops and pages), then written
    let pendingOps = [];
    const pendingDays = new Map(); // "n|2026-12-10" → text
    let writeTimer = 0, flushing = null, again = false;
    const hasPending = () => pendingOps.length > 0 || pendingDays.size > 0;
    let dirtyShown = false;
    const showDirty = (on) => { if (dirtyShown !== on) { dirtyShown = on; gleam.ui.dirty(on); } };
    function changed() { showDirty(true); clearTimeout(writeTimer); writeTimer = setTimeout(flush, 1200); }
    function op(fn) { fn(db); pendingOps.push(fn); changed(); }
    function putDay(target, n, k, text) { const b = findBook(target, n); if (!b) return; if (text === '') delete b.days[k]; else b.days[k] = text; }
    function setDay(n, k, text) { putDay(db, n, k, text); pendingDays.set(`${n}|${k}`, text); changed(); }
    function replay(target, ops, days) {
      ops.forEach((fn) => fn(target));
      days.forEach((text, nk) => { const i = nk.indexOf('|'); putDay(target, Number(nk.slice(0, i)), nk.slice(i + 1), text); });
    }
    async function writeOnce() {
      if (!file || !hasPending()) return;
      const ops = pendingOps.splice(0), days = new Map(pendingDays);
      pendingDays.clear();
      try {
        file = await gleam.files.write(file, serialize(db));
      } catch (e) {
        if (e.code === 'conflict') {
          try {
            const fresh = parseDb(await gleam.files.read(file, 'text'));
            replay(fresh, ops, days);
            replay(fresh, pendingOps, pendingDays);
            db = fresh;
            file = await gleam.files.write(file, serialize(db), { force: true });
            if (!findBook(db, bookN)) bookN = db.books[0].n;
            const here = (book().days[keyOf(day)] || '');
            if (here !== ta.value && !pendingDays.has(`${book().n}|${keyOf(day)}`)) { const at = ta.selectionStart; ta.value = here; ta.setSelectionRange(Math.min(at, here.length), Math.min(at, here.length)); }
            drawCalendar();
            drawInfo();
            return;
          } catch (e2) { e = e2; }
        }
        pendingOps.unshift(...ops);
        days.forEach((v, k) => { if (!pendingDays.has(k)) pendingDays.set(k, v); });
        throw e;
      }
    }
    let lastError = '';
    async function flush() {
      clearTimeout(writeTimer);
      if (flushing) { again = true; return flushing; }
      flushing = (async () => {
        try {
          do { again = false; await writeOnce(); } while (again && hasPending());
          lastError = '';
        } catch (e) {
          if (e.code === 'readonly') { if (lastError !== 'readonly') message(t('df.title'), t('df.readonly', { name: file.name })); lastError = 'readonly'; }
          else { lastError = e.message; gleam.ui.toast(t('err.save', { msg: e.message })); clearTimeout(writeTimer); writeTimer = setTimeout(flush, 15000); }
        }
      })();
      try { await flushing; } finally { flushing = null; }
      showDirty(hasPending());
    }

    // ═══════════════ What the window shows ═══════════════
    const $ = (id) => document.getElementById(id);
    /** an element: h('button', { class, text, onclick, …attributes }, …children) */
    function h(tag, props = {}, ...kids) {
      const e = document.createElement(tag);
      Object.entries(props).forEach(([k, v]) => {
        if (v == null || v === false) return;
        if (k === 'class') e.className = v;
        else if (k === 'text') e.textContent = v;
        else if (k.startsWith('on')) e.addEventListener(k.slice(2), v);
        else e.setAttribute(k, v === true ? '' : v);
      });
      e.append(...kids.flat().filter((x) => x != null && x !== false));
      return e;
    }
    /** "&File": File, with its hot key underlined */
    function hotLabel(label) {
      const k = hot(label);
      if (k.at < 0) return [k.text];
      const ch = [...k.text];
      return [ch.slice(0, k.at).join(''), h('span', { class: 'hk', text: ch[k.at] }), ch.slice(k.at + 1).join('')];
    }
    const app = $('app'), menubar = $('menubar'), ta = $('text');
    let bookN = 1, day = today(), focus = 'editor', calOrigin = null, lastFind = null, menu = null;
    const dialogs = []; // the open dialog boxes, the last one on top
    const phone = matchMedia('(max-width: 640px)');
    const fine = matchMedia('(pointer: fine)');
    const longDate = new Intl.DateTimeFormat(lang, { weekday: 'long', day: 'numeric', month: 'long', year: 'numeric' });

    function restoreFocus() {
      if (dialogs.length || menu) return;
      if (focus === 'calendar') { const b = $('cal').querySelector('.day[tabindex="0"]'); if (b) b.focus({ preventScroll: true }); return; }
      if (db && (fine.matches || document.activeElement === ta)) ta.focus({ preventScroll: true });
    }
    function applyView() {
      app.style.setProperty('--page-size', prefs.size + 'px');
      ta.classList.toggle('is-mono', prefs.font === 'mono');
    }

    // ── the menu bar and its pull-down menus (.gleam-menu, as Bluegleam's) ──
    const MENUS = [
      { key: 'file', items: [['new'], ['open', 'F5'], ['properties'], ['import'], '-', ['printDay'], ['printRange', 'F4'], ['export']] },
      { key: 'calendar', items: [['calendar', 'F2'], ['six', 'Shift+F2'], ['jump'], '-', ['find', 'Ctrl+F'], ['findNext', 'F3']] },
      { key: 'options', items: [['view'], ['zen', 'F9'], '-', ['backup'], ['datafile']] },
      { key: 'help', right: true, items: [['index', 'F1'], ['keys'], '-', ['about']] },
    ];
    const ALWAYS = ['view', 'zen', 'datafile', 'index', 'keys', 'about'];
    function enabled(id) {
      if (!db && !ALWAYS.includes(id)) return false;
      if (id === 'findNext') return !!lastFind;
      return true;
    }
    const menuByLetter = (letter) => MENUS.findIndex((m) => hot(t('mb.' + m.key)).key === letter.toLocaleUpperCase(lang));
    function drawMenubar() {
      menubar.replaceChildren(...MENUS.map((m, i) => h('button', {
        type: 'button', class: 'mb' + (m.right ? ' is-right' : '') + (menu && menu.index === i ? ' is-open' : ''), role: 'menuitem', 'aria-haspopup': 'true', tabindex: -1,
        onpointerdown: (e) => { e.preventDefault(); if (menu && menu.index === i) closeMenu(); else openMenu(i, false); },
        onpointerenter: () => { if (menu && menu.index !== i) openMenu(i, false); },
      }, hotLabel(t('mb.' + m.key)))));
      menubar.classList.toggle('is-idle', focus !== 'editor' || !db);
    }
    function openMenu(index, keyboard) {
      if (phone.matches || dialogs.length) return;
      if (zen) setZen(false);
      if (menu) { menu.list.remove(); menu = null; }
      const m = MENUS[index], list = h('ul', { class: 'gleam-menu', role: 'menu', tabindex: -1 });
      m.items.forEach((it) => {
        if (it === '-') { list.append(h('li', { role: 'separator' }, h('hr'))); return; }
        const [id, key] = it;
        list.append(h('li', {}, h('button', {
          type: 'button', role: 'menuitem', 'data-id': id, disabled: !enabled(id),
          onclick: () => { closeMenu(); command(id); },
          onfocus: () => drawStatus(t('d.' + id)),
          onpointerenter: (e) => { if (!e.currentTarget.disabled) e.currentTarget.focus({ preventScroll: true }); },
        }, h('span', {}, hotLabel(t('m.' + id))), key ? h('kbd', { text: key }) : null)));
      });
      document.body.append(list);
      const r = menubar.children[index].getBoundingClientRect();
      list.style.left = Math.max(4, Math.min(r.left, innerWidth - list.offsetWidth - 4)) + 'px';
      list.style.top = r.bottom + 2 + 'px';
      menu = { index, list };
      drawMenubar();
      const first = list.querySelector('button:not(:disabled)');
      if (keyboard && first) first.focus(); else list.focus({ preventScroll: true });
      drawStatus(first ? t('d.' + first.dataset.id) : '');
    }
    function closeMenu() {
      if (!menu) return;
      menu.list.remove();
      menu = null;
      drawMenubar();
      drawStatus();
      restoreFocus();
    }
    function menuKey(e) {
      const items = [...menu.list.querySelectorAll('button:not(:disabled)')], i = items.indexOf(document.activeElement), n = items.length;
      if (e.key === 'Escape') { closeMenu(); return true; }
      if (e.key === 'ArrowDown' && n) { items[(i + 1) % n].focus(); return true; }
      if (e.key === 'ArrowUp' && n) { items[i <= 0 ? n - 1 : i - 1].focus(); return true; }
      if (e.key === 'ArrowLeft' || e.key === 'ArrowRight') { openMenu((menu.index + (e.key === 'ArrowLeft' ? MENUS.length - 1 : 1)) % MENUS.length, true); return true; }
      if (e.key === 'Enter' || e.key === ' ') { if (i >= 0) items[i].click(); return true; }
      if (e.key === 'F1') { help(TOPIC_OF[document.activeElement && document.activeElement.dataset.id] || 'menu'); return true; }
      if (e.altKey && /^Key[A-Z]$/.test(e.code)) { const j = menuByLetter(e.code.slice(3)); if (j >= 0) openMenu(j, true); return true; }
      if (e.key.length === 1 && !e.ctrlKey && !e.metaKey) {
        const k = e.key.toLocaleUpperCase(lang), b = items.find((x) => hot(t('m.' + x.dataset.id)).key === k);
        if (b) b.click();
        return true;
      }
      return e.key === 'Tab';
    }
    document.addEventListener('pointerdown', (e) => { if (menu && !menu.list.contains(e.target) && !menubar.contains(e.target)) closeMenu(); }, true);

    // ── the month: a calendar of the theme, the day of the page in its colour ──
    function monthGrid(cursor, opts = {}) {
      const yy = cursor.getFullYear(), mm = cursor.getMonth(), b = book(), now = keyOf(today());
      const head = h('div', { class: 'month-head' },
        opts.nav ? h('button', { type: 'button', class: 'icon-btn', title: t('prev'), text: '‹', tabindex: -1, onclick: () => opts.nav(-1) }) : null,
        h('strong', { text: monthTitle(yy, mm) }),
        opts.nav ? h('button', { type: 'button', class: 'icon-btn', title: t('next'), text: '›', tabindex: -1, onclick: () => opts.nav(1) }) : null);
      const grid = h('div', { class: 'days', role: 'grid' }, dayNames.map((n) => h('span', { class: 'wd', text: n })));
      const offset = (mk(yy, mm, 1).getDay() - FIRST_DAY + 7) % 7, last = mk(yy, mm + 1, 0).getDate();
      for (let i = 0; i < offset; i++) grid.append(h('span'));
      for (let d = 1; d <= last; d++) {
        const k = keyOf(mk(yy, mm, d)), here = opts.mark !== false && d === cursor.getDate();
        grid.append(h('button', {
          type: 'button', class: 'day' + (here ? ' is-current' : '') + (k === now ? ' is-today' : '') + (hasText(b, k) ? ' is-dated' : ''),
          'data-day': k, tabindex: here ? 0 : -1, 'aria-pressed': here ? 'true' : 'false', text: String(d),
          onclick: () => opts.pick && opts.pick(fromKey(k)),
        }));
      }
      return h('div', { class: 'month' + (opts.active ? ' is-active' : '') }, head, grid);
    }
    function drawCalendar() {
      const cal = $('cal');
      cal.classList.toggle('is-active', focus === 'calendar');
      cal.replaceChildren(monthGrid(day, {
        nav: (n) => goDay(addMonths(day, n)),
        pick: (d) => { goDay(d); if (focus === 'calendar') leaveCalendar(false); else { showCalendar(false); restoreFocus(); } },
      }));
      if (focus === 'calendar') { const b = cal.querySelector('.day[tabindex="0"]'); if (b) b.focus({ preventScroll: true }); }
    }
    /** the ISO week of a day (the one used in Italy), and its place in the year */
    function isoWeek(d) {
      const x = new Date(Date.UTC(2000, 0, 1));
      x.setUTCFullYear(d.getFullYear(), d.getMonth(), d.getDate());
      x.setUTCDate(x.getUTCDate() + 4 - (x.getUTCDay() || 7));
      const start = new Date(Date.UTC(2000, 0, 1));
      start.setUTCFullYear(x.getUTCFullYear(), 0, 1);
      return Math.ceil(((x - start) / 86400000 + 1) / 7);
    }
    function drawWhen() {
      const y = day.getFullYear(), first = mk(y, 0, 1), length = mk(y, 1, 29).getMonth() === 1 ? 366 : 365;
      const n = Math.round((mk(y, day.getMonth(), day.getDate()) - first) / 86400000) + 1;
      $('when').replaceChildren(h('div', { text: t('week', { n: isoWeek(day) }) }), h('div', { text: t('dayOfYear', { d: n, t: length }) }));
    }
    function drawInfo() {
      drawWhen();
      const b = book();
      $('info').replaceChildren(...[
        h('div', { class: 'muted small', text: t('i.current') }),
        b ? h('button', { type: 'button', class: 'book-title', title: t('properties'), text: b.title, onclick: () => command('properties') }) : h('div', { class: 'book-title', text: '—' }),
        b ? h('div', { class: 'muted small', text: `${t('i.number', { n: b.n })} · ${t('i.created', { date: fmtDate(fromKey(b.created)) })}` }) : null].filter(Boolean));
    }
    function drawHead() {
      $('date').textContent = capital(longDate.format(day));
      $('zen-date').textContent = capital(longDate.format(day));
      $('zen-btn').title = t('zen.enter');
      $('zen-exit').title = t('zen.exit');
      $('zen-prev').title = t('prev');
      $('zen-next').title = t('next');
      $('prev').title = t('prev');
      $('next').title = t('next');
      $('cal-toggle').title = t('showCalendar');
      drawLC();
    }
    function drawLC() {
      const el = $('lc');
      if (!el) return;
      const pos = ta.selectionStart, v = ta.value;
      el.textContent = db ? t('lc', { l: v.slice(0, pos).split('\n').length, c: pos - v.lastIndexOf('\n', pos - 1) }) : '';
    }
    // ── the status line ──
    function drawStatus(desc) {
      const s = $('status');
      s.replaceChildren();
      const hint = (key, act) => {
        const text = t(key), at = text.lastIndexOf('-');
        return h(act ? 'button' : 'span', { type: act ? 'button' : null, class: 'hint', tabindex: act ? -1 : null, onclick: act || null }, h('kbd', { text: text.slice(0, at) }), text.slice(at + 1));
      };
      if (desc) s.append(h('span', { class: 'desc', text: desc }));
      else if (!db) s.append(h('span', { class: 'desc', text: t('s.wait') }));
      else if (focus === 'calendar') s.append(hint('s.help', () => help('calendar')), hint('s.month'), hint('s.year'), hint('s.enter', () => leaveCalendar(false)));
      else s.append(hint('s.help', () => help('editor')), hint('s.calendar', () => command('calendar')), hint('s.find', () => command('find')), hint('s.menu', () => openMenu(0, true)));
      s.append(h('span', { class: 'spacer' }));
      if (db && phone.matches) s.append(h('button', { type: 'button', class: 'book', title: t('properties'), text: book().title, onclick: () => command('properties') }));
      s.append(h('span', { class: 'lc', id: 'lc' }));
      drawLC();
    }
    function drawAll() { applyView(); drawMenubar(); drawCalendar(); drawInfo(); drawHead(); drawStatus(); }

    // ═══════════════ Days and log books ═══════════════
    function loadDay() {
      const b = book();
      ta.value = (b && b.days[keyOf(day)]) || '';
      ta.setSelectionRange(0, 0);
      ta.scrollTop = 0;
      gleam.ui.title(b ? `${b.title} — ${t('name')}` : t('name'));
      drawCalendar(); drawInfo(); drawHead(); drawStatus(); syncStates();
    }
    function goDay(d) {
      if (!d || !inRange(d)) return;
      day = d;
      loadDay();
    }
    function switchBook(n) {
      if (!db || !findBook(db, n)) return;
      bookN = n;
      loadDay();
    }
    // zen: only the page; the menus, the month, the status line give way until Esc, F9 or the button at the top
    let zen = false;
    function setZen(on) {
      if (on && focus === 'calendar') leaveCalendar(false);
      zen = on;
      app.classList.toggle('is-zen', on);
      app.classList.remove('near-left', 'near-right', 'near-top');
      if (on) showCalendar(false);
      gleam.ui.state('zen', { checked: on });
      restoreFocus();
    }
    app.addEventListener('pointermove', (e) => {
      if (!zen) return;
      const r = app.getBoundingClientRect(), x = e.clientX - r.left, y = e.clientY - r.top;
      app.classList.toggle('near-left', x < 90);
      app.classList.toggle('near-right', x > r.width - 90);
      app.classList.toggle('near-top', y < 70);
    });
    app.addEventListener('pointerleave', () => app.classList.remove('near-left', 'near-right', 'near-top'));
    $('zen-btn').addEventListener('click', () => setZen(true));
    $('zen-exit').addEventListener('click', () => setZen(false));
    $('zen-prev').addEventListener('click', () => { goDay(addDays(day, -1)); restoreFocus(); });
    $('zen-next').addEventListener('click', () => { goDay(addDays(day, 1)); restoreFocus(); });
    $('prev').addEventListener('click', () => goDay(addDays(day, -1)));
    $('next').addEventListener('click', () => goDay(addDays(day, 1)));
    function showCalendar(open) {
      app.classList.toggle('cal-open', open);
      $('cal-toggle').setAttribute('aria-expanded', String(open));
    }
    $('cal-toggle').addEventListener('click', () => showCalendar(!app.classList.contains('cal-open')));
    $('date').addEventListener('click', () => { if (phone.matches) showCalendar(!app.classList.contains('cal-open')); });
    ta.addEventListener('input', () => {
      if (!db) return;
      const k = keyOf(day), b = book(), had = hasText(b, k);
      setDay(b.n, k, ta.value);
      if (had !== hasText(b, k)) drawCalendar();
      drawLC(); syncStates();
    });
    ta.addEventListener('focus', () => { if (focus !== 'editor') { focus = 'editor'; calOrigin = null; drawCalendar(); drawMenubar(); drawStatus(); } });
    document.addEventListener('selectionchange', () => { if (document.activeElement === ta) { drawLC(); syncStates(); } });
    function insertText(s) {
      ta.focus();
      if (!document.execCommand('insertText', false, s)) {
        ta.setRangeText(s, ta.selectionStart, ta.selectionEnd, 'end');
        ta.dispatchEvent(new Event('input'));
      }
    }
    let shownNext = null;
    function syncStates() {
      const off = !enabled('findNext');
      if (shownNext !== off) { shownNext = off; gleam.ui.state('findNext', { disabled: off }); }
    }

    // ═══════════════ Dialog boxes: Bluegleam's dialog.gleam-dialog ═══════════════
    const read = (form) => {
      const v = {};
      [...form.elements].forEach((x) => {
        if (!x.name) return;
        if (x.type === 'checkbox') v[x.name] = x.checked;
        else if (x.type === 'radio') { if (x.checked) v[x.name] = x.value; }
        else v[x.name] = x.value;
      });
      return v;
    };
    /**
     * A dialog box: its title, what build() puts in it, its buttons [[id, label, primary?, danger?]]; resolves
     * { button, values } or null (Cancel, Esc, ✕). check(button, values) may answer a message: the box stays open.
     */
    function dialog({ title, topic, build, buttons, check, size, noClose, onButton }) {
      return new Promise((resolve) => {
        let result = null;
        const err = h('p', { class: 'notice is-error', hidden: true });
        const body = h('div', { class: 'dialog-body' });
        const form = h('form', { method: 'dialog', class: 'form' });
        const d = h('dialog', { class: 'gleam-dialog' + (size ? ' is-' + size : '') }, form);
        const primary = (buttons.find((b) => b[2]) || buttons[buttons.length - 1])[0];
        const L = { d, topic: topic || 'dialogs' };
        L.finish = (id) => {
          if (id === 'cancel') { d.close(); return; }
          if (onButton && onButton(id, L) === false) return;
          const values = read(form);
          const msg = check && check(id, values);
          if (msg) { err.textContent = msg; err.hidden = false; return; }
          result = { button: id, values };
          d.close();
        };
        L.enter = () => L.finish(primary);
        form.addEventListener('submit', (e) => { e.preventDefault(); L.finish(e.submitter ? e.submitter.value : primary); });
        form.addEventListener('keydown', (e) => {
          if (e.key === 'Enter' && e.target.matches('input:not([type=checkbox]):not([type=radio]):not([type=button]), select')) { e.preventDefault(); L.enter(); }
        });
        form.append(
          h('header', { class: 'dialog-head' }, h('h2', { text: title }), noClose ? null : h('button', { type: 'button', class: 'icon-btn dialog-x', title: t('b.close'), 'aria-label': t('b.close'), text: '✕', onclick: () => d.close() })),
          body, err,
          h('div', { class: 'actions' }, buttons.map(([id, label, main, danger]) => h('button', {
            class: 'btn' + (main ? ' is-primary' : '') + (danger ? ' is-danger' : ''), type: 'button', value: id, text: label, onclick: () => L.finish(id),
          }))));
        build(body, L);
        d.addEventListener('cancel', (e) => { e.preventDefault(); if (!noClose) d.close(); });
        d.addEventListener('close', () => {
          d.remove();
          const i = dialogs.indexOf(L);
          if (i >= 0) dialogs.splice(i, 1);
          resolve(result);
          setTimeout(restoreFocus, 0);
        });
        document.body.append(d);
        dialogs.push(L);
        d.showModal();
        const first = body.querySelector('[data-focus]') || body.querySelector('input:not([type=hidden]):not([type=radio]):not([type=checkbox]), select, textarea, .listbox, .day[tabindex="0"]');
        if (first) { first.focus(); if (first.select && first.type === 'text') first.select(); } else d.querySelector('.actions .is-primary')?.focus();
      });
    }
    const OK_CANCEL = () => [['cancel', t('b.cancel')], ['ok', t('b.ok'), true]];
    const field = (label, ...control) => h('label', { class: 'field' }, h('span', { text: label }), ...control);
    const group = (label, ...control) => h('div', { class: 'field' }, h('span', { text: label }), ...control);
    const textInput = (name, value, attrs = {}) => h('input', { type: 'text', name, value, autocomplete: 'off', spellcheck: 'false', ...attrs });
    const checkbox = (name, label, on) => h('label', { class: 'check' }, h('input', { type: 'checkbox', name, checked: on }), h('span', { text: label }));
    const segmented = (name, options, value, onChange) => h('div', { class: 'segmented' }, options.map(([v, label]) => h('label', {},
      h('input', { type: 'radio', name, value: v, checked: String(v) === String(value), onchange: onChange ? () => onChange(v) : null }), h('span', { text: label }))));
    /** a list to choose one of: arrows, a click; a double click (or Enter) does the box's main button */
    function listbox(name, options, value, L) {
      const hidden = h('input', { type: 'hidden', name, value });
      const box = h('div', { class: 'listbox', role: 'listbox', tabindex: 0 });
      const draw = () => {
        box.replaceChildren(...options.map(([v, label, note]) => h('div', {
          class: 'opt' + (String(v) === hidden.value ? ' is-on' : ''), role: 'option', 'aria-selected': String(String(v) === hidden.value),
          onclick: () => { hidden.value = v; draw(); }, ondblclick: () => L.enter(),
        }, h('span', { text: label }), note ? h('small', { text: note }) : null)));
        const on = box.querySelector('.is-on');
        if (on) on.scrollIntoView({ block: 'nearest' });
      };
      box.addEventListener('keydown', (e) => {
        const i = options.findIndex(([v]) => String(v) === hidden.value);
        const n = { ArrowDown: i + 1, ArrowUp: i - 1, Home: 0, End: options.length - 1, PageDown: i + 8, PageUp: i - 8 }[e.key];
        if (e.key === 'Enter') { e.preventDefault(); L.enter(); return; }
        if (n == null) return;
        e.preventDefault();
        hidden.value = options[clamp(n, 0, options.length - 1)][0];
        draw();
      });
      draw();
      return [box, hidden];
    }
    function message(title, body) {
      return dialog({ title, build: (b) => String(body).split('\n').forEach((line) => b.append(h('p', { text: line }))), buttons: [['ok', t('b.ok'), true]] });
    }
    const ask = (text) => gleam.ui.confirm(text);

    // ═══════════════ Keys ═══════════════
    let altAlone = false;
    window.addEventListener('keydown', (e) => {
      altAlone = e.key === 'Alt' && !e.repeat;
      if (dialogs.length) {
        const L = dialogs[dialogs.length - 1];
        if (e.key === 'F1') { e.preventDefault(); e.stopPropagation(); help(L.topic); return; }
        if (L.onKey && L.onKey(e)) { e.preventDefault(); e.stopPropagation(); }
        return;
      }
      if (menu) { e.stopPropagation(); if (menuKey(e)) e.preventDefault(); return; }
      if (!db) { if (/^F\d+$/.test(e.key)) { e.preventDefault(); e.stopPropagation(); } return; }
      if (zen && e.key === 'Escape') { e.preventDefault(); e.stopPropagation(); setZen(false); return; }
      if (e.altKey && !e.ctrlKey && !e.metaKey && /^Key[A-Z]$/.test(e.code) && !phone.matches) {
        const i = menuByLetter(e.code.slice(3));
        if (i >= 0) { e.preventDefault(); e.stopPropagation(); openMenu(i, true); return; }
      }
      if ((e.ctrlKey || e.metaKey) && !e.shiftKey && !e.altKey && e.key.toLowerCase() === 's') { e.preventDefault(); e.stopPropagation(); flush().then(() => gleam.ui.toast(t('saved'))); return; }
      if (e.key === 'F1') { e.preventDefault(); e.stopPropagation(); help(focus === 'calendar' ? 'calendar' : 'editor'); return; }
      if (focus === 'calendar') { if (calendarKey(e)) { e.preventDefault(); e.stopPropagation(); } return; }
      if (e.key === 'Escape' && !phone.matches) { e.preventDefault(); e.stopPropagation(); openMenu(0, true); }
    }, true);
    // while a box is open the keys of the menus wait: the event stops before the window, where gleam's shortcuts are
    document.addEventListener('keydown', (e) => { if (dialogs.length) e.stopPropagation(); });
    window.addEventListener('keyup', (e) => {
      if (e.key === 'Alt' && altAlone && !dialogs.length && !menu && db && !phone.matches) { altAlone = false; e.preventDefault(); openMenu(0, true); }
    }, true);

    function calMove(d, e) {
      switch (e.key) {
        case 'ArrowLeft': return e.ctrlKey ? addMonths(d, -1) : addDays(d, -1);
        case 'ArrowRight': return e.ctrlKey ? addMonths(d, 1) : addDays(d, 1);
        case 'ArrowUp': return addDays(d, -7);
        case 'ArrowDown': return addDays(d, 7);
        case 'Tab': return addMonths(d, e.shiftKey ? -1 : 1);
        case 'PageUp': return addMonths(d, 12);
        case 'PageDown': return addMonths(d, -12);
        case ' ': return today();
        case 'Home': return mk(d.getFullYear(), d.getMonth(), 1);
        case 'End': return mk(d.getFullYear(), d.getMonth() + 1, 0);
        default: return null;
      }
    }
    function calendarKey(e) {
      const nd = calMove(day, e);
      if (nd) { goDay(nd); return true; }
      if (e.key === 'Enter') { leaveCalendar(false); return true; }
      if (e.key === 'Escape') { leaveCalendar(true); return true; }
      return e.key.length === 1 && !e.ctrlKey && !e.metaKey;
    }
    function enterCalendar() {
      if (!db) return;
      if (phone.matches) { showCalendar(true); return; }
      if (focus !== 'calendar') calOrigin = day;
      focus = 'calendar';
      drawCalendar(); drawMenubar(); drawStatus();
    }
    function leaveCalendar(cancel) {
      if (cancel && calOrigin) goDay(calOrigin);
      calOrigin = null;
      focus = 'editor';
      drawCalendar(); drawMenubar(); drawStatus();
      ta.focus({ preventScroll: true });
    }

    // ═══════════════ The commands (the menu bar, Bluegleam's ☰, the keys) ═══════════════
    const TOPIC_OF = { new: 'logbooks', open: 'logbooks', properties: 'logbooks', import: 'import', printDay: 'print', printRange: 'print', export: 'print',
      calendar: 'calendar', six: 'six', jump: 'jump', find: 'find', findNext: 'find', view: 'view', zen: 'zen', backup: 'backup', datafile: 'datafile',
      index: 'index', keys: 'keys', about: 'about' };
    const editOnly = (fn) => { if (focus === 'calendar') leaveCalendar(false); fn(); };
    const COMMANDS = {
      new: newBook, open: openBook, properties, import: importText, printDay, printRange, export: exportRange,
      calendar: () => { if (zen) setZen(false); enterCalendar(); }, six: sixMonths, jump,
      find, findNext, view: viewOptions, zen: () => setZen(!zen), backup, datafile,
      index: () => help('index'), keys: () => help('keys'), about,
    };
    function command(id) {
      if (!db && !ALWAYS.includes(id)) return;
      const fn = COMMANDS[id];
      if (fn) fn();
    }
    gleam.on('menu', (id) => {
      // a command of ☰ or a key: what is open gives way (but not the box that asks for the data file)
      if (dialogs.some((L) => L.firstRun)) return;
      [...dialogs].reverse().forEach((L) => L.d.close());
      closeMenu();
      if (focus === 'calendar' && id !== 'calendar') leaveCalendar(false);
      setTimeout(() => command(id), 0);
    });

    // ── File ──
    async function newBook() {
      if (db.books.length >= 99) { message(t('lb.newTitle'), t('lb.full')); return; }
      const r = await dialog({ title: t('lb.newTitle'), topic: 'logbooks', buttons: OK_CANCEL(),
        build: (b) => b.append(field(t('lb.name'), textInput('title', '', { maxlength: 30 })), checkbox('def', t('lb.default'), false)),
        check: (btn, v) => (btn === 'ok' && !v.title.trim() ? t('lb.noName') : '') });
      if (!r) return;
      const n = freeNumber(db), title = r.values.title.trim(), created = keyOf(today()), def = r.values.def;
      op((d) => { const m = findBook(d, n) ? freeNumber(d) : n; if (!m) return; d.books.push({ n: m, title, created, days: {} }); d.books.sort((a, b) => a.n - b.n); if (def) d.default = m; });
      switchBook(n);
      flush();
    }
    async function openBook() {
      const r = await dialog({ title: t('lb.openTitle'), topic: 'logbooks',
        buttons: [['delete', t('b.delete'), false, true], ['cancel', t('b.cancel')], ['ok', t('b.open'), true]],
        build: (b, L) => b.append(group(t('lb.available'), ...listbox('n', db.books.map((x) => [x.n, x.title, `#${x.n}`]), bookN, L))) });
      if (!r) return;
      const n = Number(r.values.n);
      if (r.button === 'delete') { await deleteBook(n); return; }
      switchBook(n);
    }
    async function deleteBook(n) {
      const b = findBook(db, n);
      if (!b) return;
      if (db.books.length === 1) { gleam.ui.toast(t('lb.last')); return; }
      if (!(await ask(t('lb.delete1', { title: b.title })))) return;
      if (!(await ask(t('lb.delete2')))) return;
      [...pendingDays.keys()].forEach((k) => { if (k.startsWith(n + '|')) pendingDays.delete(k); });
      op((d) => { d.books = d.books.filter((x) => x.n !== n); if (!d.books.length) d.books.push(newDb().books[0]); if (d.default === n) d.default = 0; });
      if (bookN === n) bookN = db.books[0].n;
      loadDay();
      flush();
    }
    async function properties() {
      const b = book(), n = b.n;
      const r = await dialog({ title: t('lb.propTitle'), topic: 'logbooks', buttons: OK_CANCEL(),
        build: (x) => x.append(field(t('lb.name'), textInput('title', b.title, { maxlength: 30 })), checkbox('def', t('lb.default'), db.default === n)),
        check: (btn, v) => (btn === 'ok' && !v.title.trim() ? t('lb.noName') : '') });
      if (!r) return;
      const title = r.values.title.trim(), def = r.values.def;
      op((d) => { const x = findBook(d, n); if (!x) return; x.title = title; if (def) d.default = n; else if (d.default === n) d.default = 0; });
      loadDay();
      flush();
    }
    async function importText() {
      let f;
      try { f = await gleam.files.open({ types: ['.txt', '.text', '.md', 'text/*'] }); } catch (e) { gleam.ui.toast(e.message); return; }
      if (!f) return;
      let s;
      try { s = await gleam.files.read(f, 'text'); } catch (e) { gleam.ui.toast(e.message); return; }
      s = s.replace(/^﻿/, '').replace(/\r\n?/g, '\n').replace(/[\u0000-\u0008\u000B-\u001F\u007F]/g, '');
      editOnly(() => insertText(s));
    }
    // ── Calendar ──
    async function sixMonths() {
      let cursor = day;
      const r = await dialog({ title: t('six'), topic: 'six', size: 'six', buttons: [['cancel', t('b.cancel')], ['ok', t('b.ok'), true]],
        build: (body, L) => {
          const draw = () => {
            const idx = cursor.getFullYear() * 12 + cursor.getMonth(), start = idx - (idx % 6);
            body.replaceChildren(h('div', { class: 'six' }, [0, 1, 2, 3, 4, 5].map((i) => {
              const m = start + i, y = Math.floor(m / 12), mo = m % 12, here = y === cursor.getFullYear() && mo === cursor.getMonth();
              return monthGrid(here ? cursor : mk(y, mo, 1), { mark: here, active: here, pick: (d) => { cursor = d; L.finish('ok'); } });
            })), h('div', { class: 'six-nav' },
              h('button', { type: 'button', class: 'btn is-small', text: '‹', tabindex: -1, onclick: () => { cursor = addMonths(cursor, -6); draw(); } }),
              h('button', { type: 'button', class: 'btn is-small', text: t('today'), tabindex: -1, onclick: () => { cursor = today(); draw(); } }),
              h('button', { type: 'button', class: 'btn is-small', text: '›', tabindex: -1, onclick: () => { cursor = addMonths(cursor, 6); draw(); } })));
            const b = body.querySelector('.day[tabindex="0"]');
            if (b) b.focus({ preventScroll: true });
          };
          L.onKey = (e) => {
            if (e.key === 'Enter' && document.activeElement && document.activeElement.classList.contains('day')) { L.finish('ok'); return true; }
            const nd = calMove(cursor, e);
            if (nd && inRange(nd)) { cursor = nd; draw(); return true; }
            return false;
          };
          draw();
        } });
      if (r) goDay(cursor);
    }
    async function jump() {
      const r = await dialog({ title: t('j.title'), topic: 'jump', buttons: OK_CANCEL(),
        build: (b) => b.append(field(t('j.enter'), h('input', { type: 'date', name: 'd', value: keyOf(day), min: '1900-01-01', max: '2099-12-31' }))),
        check: (btn, v) => (btn === 'ok' && !(DAY_KEY.test(v.d) && inRange(fromKey(v.d))) ? t('j.bad') : '') });
      if (r) { if (focus === 'calendar') leaveCalendar(false); goDay(fromKey(r.values.d)); }
    }

    // ── Search: the days with a text, listed as it is typed ──
    const snippetOf = (text, at, n) => {
      const a = Math.max(0, at - 40), b = Math.min(text.length, at + n + 60);
      return { before: (a > 0 ? '…' : '') + text.slice(a, at).replace(/\s+/g, ' '), match: text.slice(at, at + n), after: text.slice(at + n, b).replace(/\s+/g, ' ') + (b < text.length ? '…' : '') };
    };
    /** every day of the diary with the text, the latest first: where it is first, and how many times */
    function searchAll(q, cs) {
      const b = book(), norm = (s) => (cs ? s : s.toLocaleLowerCase(lang)), nq = norm(q), out = [];
      if (!q) return out;
      Object.keys(b.days).sort().reverse().forEach((k) => {
        const text = b.days[k], low = norm(text);
        let i = low.indexOf(nq), times = 0;
        const first = i;
        while (i >= 0) { times++; i = low.indexOf(nq, i + nq.length); }
        if (times) out.push({ key: k, start: first, end: first + q.length, times, ...snippetOf(text, first, q.length) });
      });
      return out;
    }
    function select(s, e) {
      ta.focus({ preventScroll: true });
      ta.setSelectionRange(s, s);
      ta.blur();
      ta.focus();
      ta.setSelectionRange(s, e);
      drawLC();
    }
    async function find() {
      if (focus === 'calendar') leaveCalendar(false);
      let results = [], chosen = null;
      const r = await dialog({ title: t('f.title'), topic: 'find', size: 'wide', buttons: [['export', t('b.exportResults')], ['cancel', t('b.close'), true]],
        onButton: (id) => (id === 'export' ? (results.length ? true : (gleam.ui.toast(t('ex.nothing')), false)) : true),
        build: (body, L) => {
          const q = textInput('q', lastFind ? lastFind.q : '', { maxlength: 80 });
          const cs = h('input', { type: 'checkbox', name: 'cs', checked: !!(lastFind && lastFind.cs) });
          const count = h('p', { class: 'muted small' });
          const list = h('div', { class: 'results', role: 'listbox' });
          const pick = (res) => { chosen = res; L.finish('go'); };
          const draw = () => {
            results = searchAll(q.value, cs.checked);
            lastFind = q.value ? { q: q.value, cs: cs.checked } : lastFind;
            count.textContent = !q.value ? t('f.type') : !results.length ? t('f.none') : results.length === 1 ? t('f.one') : t('f.count', { n: results.length });
            list.replaceChildren(...results.slice(0, 300).map((res) => h('button', { type: 'button', class: 'result', onclick: () => pick(res) },
              h('span', { class: 'when', text: dateTitle(fromKey(res.key)) }),
              h('span', { class: 'what' }, res.before, h('mark', { text: res.match }), res.after),
              res.times > 1 ? h('small', { text: t('f.more', { n: res.times - 1 }) }) : null)));
          };
          let timer = 0;
          q.addEventListener('input', () => { clearTimeout(timer); timer = setTimeout(draw, 120); });
          cs.addEventListener('change', draw);
          body.append(field(t('f.enter'), q), h('label', { class: 'check' }, cs, h('span', { text: t('f.case') })), count, list);
          L.enter = () => { if (results[0]) pick(results[0]); };
          L.onKey = (e) => {
            if (e.key !== 'ArrowDown' && e.key !== 'ArrowUp') return false;
            const items = [...list.querySelectorAll('.result')], i = items.indexOf(document.activeElement);
            if (!items.length) return false;
            if (e.key === 'ArrowDown') items[Math.min(items.length - 1, i + 1)].focus();
            else if (i <= 0) q.focus(); else items[i - 1].focus();
            return true;
          };
          L.results = () => results;
          draw();
        } });
      syncStates();
      if (r && r.button === 'export') { exportDialog(t('b.exportResults'), results.slice().reverse().map((res) => fromKey(res.key)), lastFind.q); return; }
      if (!chosen) return;
      goDay(fromKey(chosen.key));
      select(chosen.start, chosen.end);
    }
    /** the next place with the same text: further in the day, then in the days before (the order of the list) */
    function findNext() {
      if (!lastFind) { find(); return; }
      if (focus === 'calendar') leaveCalendar(false);
      const b = book(), norm = (s) => (lastFind.cs ? s : s.toLocaleLowerCase(lang)), q = norm(lastFind.q), cur = keyOf(day);
      let i = norm(b.days[cur] || '').indexOf(q, ta.selectionEnd > ta.selectionStart ? ta.selectionStart + 1 : ta.selectionStart);
      if (i >= 0) { select(i, i + lastFind.q.length); return; }
      const k = Object.keys(b.days).sort().reverse().find((x) => x < cur && norm(b.days[x]).includes(q));
      if (!k) { gleam.ui.toast(t('f.noMore', { q: lastFind.q })); return; }
      goDay(fromKey(k));
      i = norm(b.days[k]).indexOf(q);
      select(i, i + lastFind.q.length);
    }

    // ── Print (the browser's own window, which makes a PDF too) and Export (a file of Files) ──
    const pagesBetween = (a, z) => { const b = book(); return Object.keys(b.days).filter((k) => k >= a && k <= z && b.days[k].trim()).sort().map(fromKey); };
    function printPages(days) {
      const b = book(), sheet = $('print');
      if (!days.length) { gleam.ui.toast(t('p.nothing')); return; }
      sheet.replaceChildren(h('h1', { text: b.title }), ...days.map((d) => h('section', {}, h('h2', { text: capital(longDate.format(d)) }), h('p', { text: (b.days[keyOf(d)] || '').replace(/\s+$/, '') }))));
      window.print();
    }
    function printDay() { printPages(book().days[keyOf(day)] ? [day] : []); }
    function rangeFields(b) {
      b.append(
        field(t('pr.from'), h('input', { type: 'date', name: 'a', value: keyOf(mk(day.getFullYear(), day.getMonth(), 1)), min: '1900-01-01', max: '2099-12-31' })),
        field(t('pr.to'), h('input', { type: 'date', name: 'b', value: keyOf(day), min: '1900-01-01', max: '2099-12-31' })));
    }
    const checkRange = (btn, v) => {
      if (btn === 'cancel') return '';
      if (!DAY_KEY.test(v.a) || !DAY_KEY.test(v.b)) return t('j.bad');
      return v.a > v.b ? t('pr.order') : '';
    };
    async function printRange() {
      const r = await dialog({ title: t('pr.title'), topic: 'print', buttons: [['cancel', t('b.cancel')], ['ok', t('b.print'), true]], build: rangeFields, check: checkRange });
      if (r) printPages(pagesBetween(r.values.a, r.values.b));
    }
    async function exportRange() {
      const r = await dialog({ title: t('ex.title'), topic: 'print', buttons: [['cancel', t('b.cancel')], ['ok', t('b.export'), true]], check: checkRange,
        build: (b) => { rangeFields(b); b.append(group(t('ex.format'), segmented('format', [['md', t('ex.md')], ['txt', t('ex.txt')]], (state.export && state.export.format) || 'md'))); } });
      if (r) await saveExport(pagesBetween(r.values.a, r.values.b), r.values.format, `${r.values.a} – ${r.values.b}`);
    }
    async function exportDialog(title, days, label) {
      const r = await dialog({ title, topic: 'find', buttons: [['cancel', t('b.cancel')], ['ok', t('b.export'), true]],
        build: (b) => b.append(group(t('ex.format'), segmented('format', [['md', t('ex.md')], ['txt', t('ex.txt')]], (state.export && state.export.format) || 'md'))) });
      if (r) await saveExport(days, r.values.format, label);
    }
    async function saveExport(days, format, label) {
      if (!days.length) { gleam.ui.toast(t('ex.nothing')); return; }
      state.export = { format };
      savePrefs();
      const b = book(), md = format === 'md', out = md ? [`# ${b.title}`, ''] : [b.title, '='.repeat(Math.max(4, len(b.title))), ''];
      days.forEach((d) => {
        const head = capital(longDate.format(d)), body = (b.days[keyOf(d)] || '').replace(/\s+$/, '');
        if (md) out.push(`## ${head}`, '', body, ''); else out.push(head, '-'.repeat(len(head)), body, '');
      });
      const name = `${b.title} ${label}`.replace(/[\/\\:*?"<>|]+/g, '-').trim() + (md ? '.md' : '.txt');
      let f;
      try { f = await gleam.files.saveAs(out.join('\n'), { name, types: [md ? '.md' : '.txt'], type: md ? 'text/markdown' : 'text/plain' }); } catch (e) { gleam.ui.toast(e.message); return; }
      if (f) gleam.ui.toast(t('ex.saved', { name: f.name }));
    }

    // ── Options ──
    async function viewOptions() {
      const was = { size: prefs.size, font: prefs.font };
      let size = prefs.size;
      const r = await dialog({ title: t('vw.title'), topic: 'view', buttons: OK_CANCEL(),
        build: (b) => {
          const out = h('output', { text: size + ' px' });
          const sample = h('div', { class: 'sample', text: t('vw.sample') });
          const show = () => { out.textContent = size + ' px'; prefs.size = size; applyView(); sample.style.font = `${size}px/1.6 ${prefs.font === 'mono' ? 'var(--gleam-mono)' : 'var(--gleam-font)'}`; };
          b.append(
            group(t('vw.size'), h('div', { class: 'sizes' },
              h('button', { type: 'button', class: 'btn', text: 'A−', onclick: () => { size = clamp(size - 1, 12, 26); show(); } }), out,
              h('button', { type: 'button', class: 'btn', text: 'A+', onclick: () => { size = clamp(size + 1, 12, 26); show(); } }))),
            group(t('vw.font'), segmented('font', [['theme', t('vw.theme')], ['mono', t('vw.mono')]], prefs.font, (v) => { prefs.font = v; show(); })),
            sample);
          show();
        } });
      if (!r) { prefs.size = was.size; prefs.font = was.font; applyView(); return; }
      prefs.size = size;
      prefs.font = r.values.font;
      savePrefs();
      applyView();
    }
    async function backup() {
      await flush();
      let f;
      try { f = await gleam.files.saveAs(serialize(db), { name: `Journal ${keyOf(today())}.diary`, types: ['.diary'] }); } catch (e) { gleam.ui.toast(e.message); return; }
      if (f) gleam.ui.toast(t('bk.done', { name: f.name }));
    }
    async function datafile() {
      const r = await dialog({ title: t('df.title'), topic: 'datafile',
        buttons: [['cancel', t('b.cancel')], ['create', t('b.newFile')], ['open', t('b.openOther'), true]],
        build: (b) => b.append(group(t('df.current'), h('strong', { text: file ? file.name : t('df.none') })), h('p', { class: 'muted', text: t('df.hint') })) });
      if (r) await pickFile(r.button);
    }
    async function pickFile(how) {
      let f = null;
      try {
        f = how === 'create' ? await gleam.files.saveAs(serialize(newDb()), { name: 'Journal.diary', types: ['.diary'] }) : await gleam.files.open({ types: ['.diary'] });
      } catch (e) { gleam.ui.toast(e.message); return false; }
      return f ? useFile(f) : false;
    }
    /** this file becomes the one of the log books, remembered for the next times */
    async function useFile(f) {
      let raw;
      try { raw = await gleam.files.read(f, 'text'); } catch (e) { gleam.ui.toast(e.message); return false; }
      let parsed;
      try { parsed = raw.trim() ? parseDb(raw) : newDb(); } catch { await message(t('df.title'), t('df.bad', { name: f.name })); return false; }
      if (db) await flush();
      file = f;
      db = parsed;
      pendingOps = [];
      pendingDays.clear();
      lastError = '';
      if (!raw.trim()) op(() => {});
      try { state.fileKey = await gleam.files.remember(f); state.fileName = f.name; savePrefs(); } catch { /* it works for this window anyway */ }
      bookN = db.books.some((b) => b.n === db.default) ? db.default : db.books[0].n;
      day = today();
      ta.readOnly = false;
      focus = 'editor';
      drawAll();
      loadDay();
      restoreFocus();
      if (!f.editable) message(t('df.title'), t('df.readonly', { name: f.name }));
      return true;
    }
    async function chooseFile() {
      for (;;) {
        const r = await dialog({ title: t('df.welcome'), topic: 'datafile', noClose: true,
          buttons: [['open', t('b.openFile')], ['create', t('b.create'), true]],
          build: (b, L) => { L.firstRun = true; b.append(h('p', { text: t('df.intro') })); } });
        if (r && await pickFile(r.button)) return;
      }
    }

    // ── Help: a dialog box of its own; its subjects, and links between them ──
    const TOPICS = ['editor', 'keys', 'menu', 'calendar', 'six', 'jump', 'logbooks', 'import', 'print', 'find', 'view', 'zen', 'datafile', 'backup', 'dialogs', 'about'];
    let helpBox = null;
    function help(topic) {
      if (helpBox) { helpBox.go(topic); return; }
      const history = [];
      let current = topic;
      dialog({ title: '', topic: 'index', size: 'wide', buttons: [['index', t('b.subjects')], ['back', t('b.back')], ['ok', t('b.close'), true]],
        onButton: (id) => { if (id === 'index') { go('index'); return false; } if (id === 'back') { back(); return false; } return true; },
        build: (body, L) => {
          const title = L.d.querySelector('.dialog-head h2');
          const draw = () => {
            title.textContent = t(`h.${current}.title`);
            const box = h('div', { class: 'help-body' });
            if (current === 'index') {
              box.append(h('div', { class: 'topics' }, TOPICS.map((tp) => h('button', { type: 'button', class: 'link', text: t(`h.${tp}.title`), onclick: () => go(tp) }))));
            } else {
              t(`h.${current}`).split('\n').forEach((para) => {
                const p = h('p');
                const re = /\*([^*]+)\*|\[([a-z]+)\|([^\]]+)\]/g;
                let at = 0, m;
                while ((m = re.exec(para))) {
                  if (m.index > at) p.append(para.slice(at, m.index));
                  if (m[1] != null) p.append(h('strong', { text: m[1] }));
                  else { const tp = m[2]; p.append(h('button', { type: 'button', class: 'link', text: m[3], onclick: () => go(tp) })); }
                  at = re.lastIndex;
                }
                if (at < para.length) p.append(para.slice(at));
                box.append(p);
              });
            }
            body.replaceChildren(box);
            const backBtn = L.d.querySelector('.actions [value=back]'), indexBtn = L.d.querySelector('.actions [value=index]');
            if (backBtn) backBtn.disabled = !history.length;
            if (indexBtn) indexBtn.disabled = current === 'index';
          };
          const go = (tp) => { if (tp !== current) history.push(current); current = tp; draw(); };
          const back = () => { if (!history.length) return; current = history.pop(); draw(); };
          L.onKey = (e) => {
            if (e.key === 'Backspace' && !(e.target && e.target.matches && e.target.matches('input, textarea'))) { back(); return true; }
            return false;
          };
          helpBox = { go };
          draw();
        } }).then(() => { helpBox = null; });
    }
    function about() {
      message(t('ab.title'), t('ab.text', { v: gleam.version, file: file ? file.name : t('df.none') }));
    }

    // ═══════════════ Start ═══════════════
    gleam.on('data', async () => {
      // another window changed the settings: the same formats and page here
      const saved = await gleam.data.get().catch(() => null);
      if (!saved) return;
      const keep = state.fileKey;
      loadState(saved);
      if (file) state.fileKey = keep;
      drawAll();
    });
    document.addEventListener('visibilitychange', () => { if (document.hidden) flush(); });
    window.addEventListener('pagehide', () => { flush(); });
    phone.addEventListener('change', () => { closeMenu(); showCalendar(false); if (focus === 'calendar') leaveCalendar(false); drawAll(); });

    (async () => {
      loadState(await gleam.data.get().catch(() => null));
      drawAll();
      let f = gleam.launch.file || null;
      if (!f && state.fileKey) { try { f = await gleam.files.reopen(state.fileKey); } catch { f = null; } }
      if (!(f && await useFile(f))) await chooseFile();
    })();
  })();]]></script>
</gleam-app>
