#!/bin/bash

tz=$(curl -fsS https://ipinfo.io/timezone)
echo "Timezone: $tz"
read -rn1 -p "Set timezone? [y/N] " a
[[ $a == [yY] ]] && echo && sudo timedatectl set-timezone "$tz" && echo "Timezone updated to $tz."
