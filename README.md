# Spolszczenie groff

Spolszczenie systemu składu [groff](https://www.gnu.org/software/groff/), skierowane
przede wszystkim na pakiet **mm**. Zawiera polskie makra lokalizacyjne, wzorce przenoszenia
wyrazów oraz czcionkę TeXGyreTermes z pełną obsługą polskich znaków diakrytycznych.

## Wymagania

- `groff` 1.22.4 lub nowszy
- `ghostscript` (czcionki systemowe w `devpdf/download`)

## Szybki start

```sh
make init   # generuje pliki download z bezwzględnymi ścieżkami do czcionek
make        # buduje wszystkie pliki *.mm i *.ms jako PDF
```

Ręczne wywołanie groff:

```sh
groff -M ./groff/tmac -F ./groff -Tpdf -Kutf8 -mm -m pl dokument.mm > dokument.pdf
```

## Struktura repozytorium

```
groff/
├── devpdf/          deskryptory czcionek dla wyjścia PDF (gropdf)
├── devps/           deskryptory czcionek dla wyjścia PostScript
├── devX100/         deskryptory czcionek dla podglądu X (gxditview)
├── devdvi/          deskryptory czcionek dla wyjścia DVI
├── font/            pliki czcionek TeXGyreTermes (.pfb, .pfa)
└── tmac/            makra i wzorce przenoszenia
```

## Opis plików

### `tmac/pl.tmac`

Główne makro spolszczenia. Ładowane opcją `-m pl`.

Wspierane pakiety:

| Pakiet | Poziom wsparcia |
|--------|-----------------|
| **mm** | pełne — czcionka, data, tłumaczenia wszystkich ciągów (spis treści, tabel, ilustracji, rozdziałów, nagłówki listów itp.) |
| **ms** | częściowe — czcionka, przenoszenie, format daty |
| **me** | częściowe — czcionka, przenoszenie, format daty |

Wspólne dla wszystkich pakietów:

- rodzina czcionek **TeXGyreTermes** (skrót `TGT`) we wszystkich środowiskach,
- polskie przenoszenie wyrazów z kodami dla liter diakrytycznych,
- format daty zgodny z polską konwencją.

Plik zawiera też makra `BB`/`EB` (Begin Box / End Box) — otwierają i zamykają
obramowany blok tekstu z konfigurowalnymi marginesami wewnętrznymi:

```nroff
.BB
Treść w pudełku.
.EB
```

### `tmac/hyphen.pl`

Wzorce przenoszenia wyrazów dla języka polskiego, pochodne od `hyph-pl.tex`
z pakietu hyph-utf8 (CTAN). Autorzy: H. Kołodziejska, B. Jackowski, M. Rycko.
Licencja: MIT.

Plik jest ładowany przez `pl.tmac` — nie wymaga osobnej instalacji w katalogu systemowym.

### `tmac/troffrc`

Lokalny plik startowy groff. Ładuje polskie wzorce przenoszenia dla wszystkich
dokumentów budowanych z tego katalogu (niezależnie od użytego pakietu makr).

### `tmac/a5.tmac`

Ustawia format papieru A5 (18 cm wysokości, margines 1 cm).

### `tmac/l.tmac`

Ustawia długość linii na 10 cm.

### `devpdf/TGTS`

Uzupełniający font specjalny (flaga `special`) oparty na TeXGyreTermes-Regular.
Dostarcza znaki `\(sq` (kwadrat), `\(ul` i `\(ru` (linia pozioma), które groff 1.22.4
nie potrafi automatycznie odnaleźć w fontach przez mapowanie Unicode.

### `devpdf/download.in` i `devps/download.in`

Szablony plików `download` z znacznikiem `@FONTSDIR@`. Cel `make init` (lub `make all`)
podstawia bezwzględną ścieżkę do katalogu `groff/font/` i generuje pliki `download`.
Ścieżki do czcionek systemowych (GhostScript, DejaVu, Liberation, TeXGyreCursor)
pozostają niezmienione — są zależne od systemu.

### `devpdf/text-pl.enc`

Kodowanie PostScript z pełnym zestawem polskich liter diakrytycznych,
używane przez deskryptory czcionek TGT\*.

### `font/`

Pliki czcionki **TeXGyreTermes** w formatach PFB i PFA (Type 1):

| Plik | Odmiana |
|------|---------|
| `texgyretermes-regular.pfb/.pfa` | Regular |
| `texgyretermes-bold.pfb/.pfa` | Bold |
| `texgyretermes-italic.pfb/.pfa` | Italic |
| `texgyretermes-bolditalic.pfb/.pfa` | Bold Italic |

TeXGyreTermes to szeryfowa czcionka z rodziny TeX Gyre, zgodna metrami
z Times New Roman, zawierająca pełen zestaw znaków łacińskich w tym polskie
diakrytyki.

## Czcionki

| Skrót groff | Czcionka | Źródło |
|-------------|----------|--------|
| `TGT` | TeXGyreTermes (domyślna) | bundlowana w repozytorium |
| `DV` | DejaVu Serif | `/usr/share/fonts/TTF/` |
| `LM` | Liberation Mono | `/usr/share/fonts/TTF/` |
| `TGC` | TeXGyreCursor | `/usr/share/texmf-dist/fonts/` |

## Cele Makefile

| Cel | Opis |
|-----|------|
| `make` / `make all` | buduje wszystkie PDF-y; generuje pliki `download` jeśli brak |
| `make init` | generuje tylko pliki `download` |
| `make clean` | usuwa wygenerowane PDF-y |
| `make distclean` | usuwa PDF-y i wygenerowane pliki `download` |
