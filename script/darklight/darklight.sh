#!/bin/bash

file="$HOME/.config/cosmic/com.system76.CosmicTheme.Mode/v1/is_dark"
is_dark=$(cat $file)

if  [[ $is_dark == "true" ]]; then
  echo "false" > $file
else
  echo "true" > $file
fi
