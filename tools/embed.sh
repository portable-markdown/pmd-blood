#!/bin/sh
# Writes the constants that hold files, for all files that the packages
# embed. Run it from the top directory after a change to one of them.
set -eu

embed() { blood run tools/embed.blood -- "$@"; }

embed pkg/pmd/entity_names.blood pmd text \
    priv:ENTITY_NAMES=pkg/pmd/entities.txt
embed pkg/style/default.blood pmd.style text \
    DEFAULT_STYLESHEET=pkg/style/default.css

fonts=pkg/compile/fonts
embed $fonts/faces.blood pmd.compile bytes \
    priv:SERIF_REGULAR=$fonts/serif-regular.ttf \
    priv:SERIF_ITALIC=$fonts/serif-italic.ttf \
    priv:SERIF_BOLD=$fonts/serif-bold.ttf \
    priv:SERIF_BOLD_ITALIC=$fonts/serif-bold-italic.ttf \
    priv:MONO_REGULAR=$fonts/mono-regular.ttf
embed $fonts/whole/serif.blood pmd.compile bytes \
    priv:WHOLE_SERIF_REGULAR=$fonts/whole/NotoSerif-Regular.ttf \
    priv:WHOLE_SERIF_ITALIC=$fonts/whole/NotoSerif-Italic.ttf \
    priv:WHOLE_SERIF_BOLD=$fonts/whole/NotoSerif-Bold.ttf \
    priv:WHOLE_SERIF_BOLD_ITALIC=$fonts/whole/NotoSerif-BoldItalic.ttf
embed $fonts/whole/sans.blood pmd.compile bytes \
    priv:WHOLE_MONO_REGULAR=$fonts/whole/NotoSansMono-Regular.ttf \
    priv:WHOLE_MATH=$fonts/whole/NotoSansMath-Regular.ttf \
    priv:WHOLE_SYMBOLS_2=$fonts/whole/NotoSansSymbols2-Regular.ttf \
    priv:WHOLE_SYMBOLS=$fonts/whole/NotoSansSymbols-Regular.ttf \
    priv:WHOLE_EMOJI=$fonts/whole/NotoEmoji-Regular.ttf
