#!/bin/bash

# Share the LaTeX target and personal settings across build entry points.
if [[ -d "$HOME/.linuxbrew" ]]; then
  PATH=/usr/bin:$PATH
fi

MAIN=cv-main

source data/personal-settings.sh
