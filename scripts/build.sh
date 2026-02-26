#!/bin/sh
# Build the game

# Zip the game
mkdir -p build
zip -9 -r build/game.love main.lua conf.lua src/ vendor/ assets/

# TODO: combine .love file with love2d for different platforms
