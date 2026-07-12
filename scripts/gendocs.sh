#!/usr/bin/env bash

nvim --headless -c ''' :lua 
assert(require("gruvium.docs"), "Failed to load `gruvium.docs`")
    .makeVimdocs("docs/gruvium-auto.txt")
''' -c ':x'
echo
