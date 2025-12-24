#!/bin/bash

WALLPAPER_DIRECTORY=~/.dotfiles/hypr/.config/hypr/wallpaper

WALLPAPER=$(find "$WALLPAPER_DIRECTORY" -type f | shuf -n 1)


for ((;;))
do
	WALLPAPER=$(find "$WALLPAPER_DIRECTORY" -type f | shuf -n 1)

	hyprctl hyprpaper preload "$WALLPAPER"
	hyprctl hyprpaper wallpaper ",$WALLPAPER"

	sleep 1

	hyprctl hyprpaper unload unused
	sleep 600
done
