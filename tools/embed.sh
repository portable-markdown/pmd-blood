#!/bin/sh
# Writes the constants that hold files, for all files that the packages
# embed. Run it from the top directory after a change to one of them.
set -eu

embed() { blood run tools/embed.blood -- "$@"; }

embed pkg/pmd/entity_names.blood pmd text \
    priv:ENTITY_NAMES=pkg/pmd/entities.txt
embed pkg/style/default.blood pmd.style text \
    DEFAULT_STYLESHEET=pkg/style/default.css
