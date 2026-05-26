GROFF       = groff
GROFF_FLAGS = -M ./groff/tmac -F ./groff -s -t -e -p -Tpdf -Kutf8
FONTSDIR    = $(CURDIR)/groff/font

GS          = gs
GS_FLAGS    = -dBATCH -dNOPAUSE -sDEVICE=pdfwrite \
              -dSubsetFonts=true -dEmbedAllFonts=true -q

MM_SOURCES  = $(wildcard *.mm)
MS_SOURCES  = $(wildcard *.ms)
ALL_PDFS    = $(MM_SOURCES:.mm=.pdf) $(MS_SOURCES:.ms=.pdf)

.PHONY: all clean init

all: groff/devpdf/download groff/devps/download $(ALL_PDFS)

groff/devpdf/download: groff/devpdf/download.in
	sed 's|@FONTSDIR@|$(FONTSDIR)|g' $< > $@

groff/devps/download: groff/devps/download.in
	sed 's|@FONTSDIR@|$(FONTSDIR)|g' $< > $@

init: groff/devpdf/download groff/devps/download

%.pdf: %.mm
	$(GROFF) $(GROFF_FLAGS) -mm -m pl $< > $@.tmp
	$(GS) $(GS_FLAGS) -sOutputFile=$@ $@.tmp
	rm $@.tmp

%.pdf: %.ms
	$(GROFF) $(GROFF_FLAGS) -ms -m pl $< > $@.tmp
	$(GS) $(GS_FLAGS) -sOutputFile=$@ $@.tmp
	rm $@.tmp

clean:
	rm -f $(ALL_PDFS)

distclean: clean
	rm -f groff/devpdf/download groff/devps/download
