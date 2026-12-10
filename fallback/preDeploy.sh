#!/bin/bash

PROJECT_DIR="./$(dirname "$1")"
SITES_DIR="$PROJECT_DIR/resource/sites"

# admin
localPublicFolder="$SITES_DIR/admin/public"

if [[ ! -d "$localPublicFolder" ]]; then
	mkdir -p "$localPublicFolder"
elif [[ "$(find "$localPublicFolder" -mindepth 1 | wc -l)" -gt 0 ]]; then
	rm -vr "${localPublicFolder:?}"/*
fi

cp -vr "$PWD/admin/src"/* "$localPublicFolder"

# wordsrain
publicFolder=/home/wordsrain/www/public
localPublicFolder="$SITES_DIR/wordsrain/public"

if [[ ! -d "$localPublicFolder" ]]; then
	mkdir -p "$localPublicFolder"
elif [[ "$(find "$localPublicFolder" -mindepth 1 | wc -l)" -gt 0 ]]; then
	rm -vr "${localPublicFolder:?}"/*
fi

if [[ -d $publicFolder && "$(find $publicFolder | wc -l)" -gt 0 ]]; then
	cp -vr $publicFolder/* "$localPublicFolder/"
fi