GROFF_FONT_PATH=/home/old/projects/groff/fonts \
groff -mm -t -F fonts -Tpdf -Kutf8 cv.mm | \
gs -dBATCH -dNOPAUSE -dQUIET -sDEVICE=pdfwrite \
  -dSubsetFonts=true -dCompressFonts=true \
  -sOutputFile=cv.pdf -
