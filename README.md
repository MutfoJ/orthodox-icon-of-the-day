# Iconița zilei · Orthodox Icon of the Day

A moving Windows desktop wallpaper that shows **the icon of the day from the Orthodox calendar** (new style), with the feast, the saints, the fasting rule, the Tone and the day's readings in small, discreet corners. It changes by itself every day. Available in **Romanian** (Romanian Orthodox calendar) and **English** (OCA calendar).

**[🇷🇴 Română](#-română) · [🇬🇧 English](#-english)**

![Iconița zilei demo](docs/demo.gif)

---

## 🇷🇴 Română

Un wallpaper animat pentru Windows care arată **icoana zilei după calendarul ortodox românesc** (stil nou). În colțuri, discret:

- **sus:** postul zilei (de ex. *Postul Nașterii Domnului — dezlegare la pește*), glasul săptămânii și câte zile mai sunt până la următorul praznic împărătesc;
- **jos:** sărbătoarea sau sfinții zilei (cu cruce roșie ✝ pentru praznice), Apostolul și Evanghelia zilei.

Se schimbă singur în fiecare zi, la miezul nopții.

### Instalare (2 minute)

1. Apasă butonul verde **Code** de mai sus → **Download ZIP**.
2. Dezarhivează fișierul descărcat (clic dreapta → **Extrage tot**).
3. Deschide folderul și fă **dublu-clic pe `install.cmd`** (pentru varianta în engleză: `install-english.cmd`).
   - Dacă Windows afișează „Windows a protejat computerul”, apasă **Mai multe informații → Executare oricum**.
   - Instalarea pune automat și programul gratuit **Lively Wallpaper** (care afișează wallpaper-ul). Este posibil să ți se ceară o confirmare de administrator — apasă **Da**.
4. Gata! Icoana apare pe desktop (apasă **Windows + D** ca să o vezi).

### Întrebări

- **Trebuie să fac ceva în fiecare zi?** Nu. Icoana se schimbă singură, iar calendarul se actualizează automat zilnic.
- **Funcționează fără internet?** Da, cu ultima icoană descărcată. Pentru o icoană nouă are nevoie de internet.
- **Pot pune propria mea icoană pentru o zi anume?** Da. Pune o imagine în `%LOCALAPPDATA%\IconitaZilei\icons\`, cu numele zilei, de ex. `12-06.jpg` pentru Sfântul Nicolae. Aceasta va fi folosită întotdeauna în acea zi.
- **Cum îl dezinstalez?** Dublu-clic pe `uninstall.cmd`. (Lively Wallpaper rămâne instalat; îl poți șterge din *Setări → Aplicații*.)

---

## 🇬🇧 English

A moving Windows wallpaper showing **the icon of the day from the Orthodox calendar** (Revised Julian / new style). Small, discreet text in the corners:

- **top right:** the fasting rule, the Tone of the week, and a countdown to the next great feast;
- **bottom right:** the feast or saints of the day (red cross ✝ for great feasts), with the day's Epistle and Gospel readings.

It changes by itself every day at midnight. There are two versions:

| Version | Installer | Calendar |
|---|---|---|
| **English** | `install-english.cmd` | Orthodox Church in America calendar, from [orthocal.info](https://orthocal.info) |
| Romanian | `install.cmd` | Romanian Orthodox calendar, from [doxologia.ro](https://doxologia.ro/calendar-ortodox), with the Romanian saints |

### Install (2 minutes)

1. Click the green **Code** button above → **Download ZIP**.
2. Extract the ZIP (right-click → **Extract All**).
3. Open the folder and **double-click `install-english.cmd`** (or `install.cmd` for the Romanian version).
   - If Windows shows "Windows protected your PC", click **More info → Run anyway**.
   - The installer also installs the free, open-source **[Lively Wallpaper](https://www.rocksdanister.com/lively/)**, which displays the wallpaper. Windows may ask for administrator permission — click **Yes**.
4. Done. Press **Windows + D** to see your desktop.

### How it works

| Part | What it does |
|---|---|
| `index.html` | The wallpaper itself: a local web page that Lively Wallpaper draws behind your desktop icons. |
| English data | Read live from [orthocal.info](https://orthocal.info) (feasts, saints, fasting, Tone, readings), with the last day kept for offline use. |
| `update-calendar.ps1` | Romanian version: downloads the Romanian Orthodox calendar (saints, readings, Tone, fish days) from [doxologia.ro](https://doxologia.ro/calendar-ortodox) to your PC. A scheduled task runs it once a day. |
| Icons | Found on [Wikimedia Commons](https://commons.wikimedia.org) (public-domain and freely licensed images). Your own pictures in `icons\MM-DD.jpg` always take priority. |
| Fasting | English: as given by the OCA calendar. Romanian: follows the Romanian rule: fast seasons, Wednesdays and Fridays, harți weeks, and the fish days marked in the doxologia.ro calendar. Wine-and-oil days are worked out from the usual rule (Saturdays and Sundays in a fast). |

Pascha, the movable feasts and the Tone are calculated locally for any year, so nothing needs updating each year. Without the downloaded calendar, the wallpaper still shows the major feasts from a built-in list.

**Files are installed to** `%LOCALAPPDATA%\IconitaZilei`. **Uninstall:** double-click `uninstall.cmd`.

**Switch language:** just run the other installer. **Try another day** (for testing): serve the folder locally and open `index.html?date=2027-01-06` (add `&lang=en` for English).

### Credits

- English calendar: [orthocal.info](https://orthocal.info) (Orthodox Church in America calendar).
- Romanian calendar: [doxologia.ro](https://doxologia.ro/calendar-ortodox) (Mitropolia Moldovei și Bucovinei). The calendar is downloaded on your own PC for personal use; it is not redistributed in this repository.
- Icons: [Wikimedia Commons](https://commons.wikimedia.org) contributors.
- Wallpaper engine: [Lively Wallpaper](https://github.com/rocksdanister/lively) by rocksdanister.

### License

[MIT](LICENSE) — for the code in this repository.
