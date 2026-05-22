#!/bin/bash

# Create an output directory if it doesn't exist
mkdir -p output

# Define your custom retro color palette
DARK_HEX="#0E380A"   # Your new dark green for shadows
LIGHT_HEX="#99bc14"  # The bright green for highlights

for file in *.png; do
    # Skip the green block template if it's in the folder
    if [ "$file" != "Rectangle 7.png" ]; then
        # 1. Convert to grayscale
        # 2. Map original blacks to DARK_HEX, and highlights to LIGHT_HEX
        magick "$file" -colorspace gray +level-colors "$DARK_HEX,$LIGHT_HEX" "output/$file"
    fi
done

echo "Processing complete! Your dual-tone images are in the 'output' folder."