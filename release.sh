#!/bin/bash

TARGET_DIR=../tileserver-gl-site

# generate style
pnpm build

# copy style.json
cp style.json $TARGET_DIR/styles/openmaptiles.json

# copy sprite
cp build/style/sprite.json $TARGET_DIR/sprites/openmaptiles.json
cp build/style/sprite.png $TARGET_DIR/sprites/openmaptiles.png
cp build/style/sprite@2x.json $TARGET_DIR/sprites/openmaptiles@2x.json
cp build/style/sprite@2x.png $TARGET_DIR/sprites/openmaptiles@2x.png
