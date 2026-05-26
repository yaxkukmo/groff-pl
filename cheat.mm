.PH ""
.PF ""
.DF CB
.S +4 +4
.B "GROFF, memorandum macro (mm) ściągawka"
.S
.DE
.SP
.BB
.ft TGCR
 .PH "'Tekst po lewej' Numer strony: % 'Tekst po prawej'"
 .PF "'Inny tekst po lewej' % 'Inny tekst po prawej'"
.ft P
.EB
.SP
Nagłówek i stopka dla każdej strony.
.SP 2
.BB
.ft TGCR
 .OH "'Tekst po lewej'Tekst srodkowy'%'"
 .OF "'' 'Tylko tekst po prawej'"
 .EH "" 
 .EF "'Tylko lewa strona' ''"
.ft P
.EB
.SP
Nagłówek dla nieparzystej i parzystej strony.
.SP 2
.BB
.ft TGCR
 .HU "Nagłówek nienumerowany"
 .H 1 "Nagłówek pierwszego poziomu"
 .H 2 "Nagłówek drugiego poziomu"
.ft P
.EB
.SP
Nagłówek i stopka dla strony i efekt:.
.HU "Nagłówek nienumerowany"
.H 1 "Nagłówek pierwszego poziomu"
.H 2 "Nagłówek drugiego poziomu"
.SP 2
.BB
.ft TGCR
 .P
Tekst nowego paragrafu... 
.ft P
.EB
.SP
Definicja paragrafu i efekt.
.P
Tekst nowego paragrafu... 
.SP 2
.BB
.ft TGCR
 Nowa linia,
 .br
 kontynuacja złamanej linii.
 .SP
 Zacznij tą linię po odstępie 1 linii.
 .SP 2
 Odstęp 2 linii.
.ft P
.EB
.SP
Złamanie linii, odstęp n linii i efekt:

Nowa linia,
.br
kontynuacja złamanej linii.
.SP
Zacznij tą linię po odstępie 1 linii.
.SP 2
Odstęp 2 linii.

.BB
.ft TGCR
 .P
 Paragraf z 
 .B różnymi
 krojami
 .I czcionek.
 .S +3 +3
 Powiększamy font.
 .S
 Wracamy do domyślnej wielkości.
.ft P
.EB
.SP
Fonty i efekt:
.P
Paragraf z 
.B różnymi
krojami
.I czcionek.
.S +3 +3
Powiększamy font.
.S
Wracamy do domyślnej wielkości.
.SP 2
.BB
.ft TGCR
 .DF CB
 Tekst wyśrodkowany
 .DE
 .DS R
 Tekst wyrównany do prawej
 .DE
.ft P
.EB
.SP
Wyrównanie tekstu i efekt:
.DF CB
Tekst wyśrodkowany
.DE
.DS R
Tekst wyrównany do prawej
.DE

.BB
.ft TGCR
 .BL
 .LI
 Element listy numer 1
 .LI
 Element listy numer 2
 .LE
.ft P
.EB
.SP
Lista i efekt:
.BL
.LI
Element listy numer 1
.LI
Element listy numer 2
.LE

.BB
.ft TGCR
 .TS
 center tab(;);
 lB|lB
 -|-
 l|l.
 Kolumna1;Kolumna2
 dane;dane
 .TE
 .TB "Tytuł tabeli"
.EB
.SP
Tabela i efekt:
.TS
center tab(;);
lB|lB
-|-
l|l.
Kolumna1;Kolumna2
dane;dane
.TE
.TB "Tytuł tabeli"

.BB
 .LT
 .TC
.EB
.SP
Spis treści oraz spis tabel, jest na końcu tego dokumentu.
.LT
.TC
