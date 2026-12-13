{ lib, theme }:

lib.concatStringsSep "," [
  "fg:${theme.palette.foreground.hex}"
  "fg+:${theme.palette.foreground.hex}"
  "bg+:${theme.palette.surfaceLight.hex}"
  "hl:${theme.palette.accent.hex}"
  "hl+:${theme.palette.accent.hex}"
  "pointer:${theme.palette.accent.hex}"
  "header:${theme.palette.accent.hex}"
  "info:${theme.palette.separator.hex}"
  "prompt:${theme.palette.separator.hex}"
]
