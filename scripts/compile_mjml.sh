#!/usr/bin/env bash
# Usage: ./compile_mjml.sh templates/v1.mjml templates/v1.html
mjml "$1" -o "$2"
