#!/bin/sh
GROFF_FONT_PATH=$PWD/fonts groff -rHY=1 -M ./fonts/tmac -F ./fonts -s -t -TX100 -Kutf8 -m pl -mm "$1"
