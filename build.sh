#!/bin/bash
cd "$(dirname "$0")"
gcc -std=c11 -ffast-math -g -O3 parser.c littlec.c lclib.c -o interpreter -lm
