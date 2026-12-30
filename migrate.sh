#!/bin/bash

# check yq command
if ! command -v yq >/dev/null 2>&1; then
  echo "error: yq command not found" >&2
  exit 1
fi

# migrate sources
yq -i '.sources.openmaptiles.url = "mbtiles://planet.mbtiles"' style.yml
yq -i 'del(.sources.attribution)' style.yml
yq -i '.sources.takeshima.type = "vector"' style.yml
yq -i '.sources.takeshima.url = "mbtiles://takeshima.mbtiles"' style.yml
yq -i '.sources.hoppo.type = "vector"' style.yml
yq -i '.sources.hoppo.url = "mbtiles://hoppo.mbtiles"' style.yml
# migrate sprite
yq -i '.sprite = "{style}"' style.yml
# migrate layers
yq -i '.layers += ("layers/hoppo/island-hoppo.yml" | . tag = "!!inc/file")' style.yml
yq -i '.layers += ("layers/hoppo/island-hoppo-name.yml" | . tag = "!!inc/file")' style.yml
yq -i '.layers += ("layers/takeshima/island-takeshima.yml" | . tag = "!!inc/file")' style.yml
yq -i '.layers += ("layers/takeshima/island-takeshima-name.yml" | . tag = "!!inc/file")' style.yml
yq -i '.layers += ("layers/takeshima/island-takeshima-poi.yml" | . tag = "!!inc/file")' style.yml
# migrate text-field
for file in layers/*.yml; do yq -i '(select(has("layout")) | .layout | select(has("text-field")) | ."text-field" | select(tag == "!!seq" and .[0] == "coalesce")) = "{name:latin}\n{name:nonlatin}"' "$file"; done

# copy to preview
cp style.yml style-preview.yml
yq -i '.sources.openmaptiles.url = "https://tile.openstreetmap.jp/data/planet.json"' style-preview.yml
yq -i '.sources.takeshima.url = "https://tile.openstreetmap.jp/data/takeshima.json"' style-preview.yml
yq -i '.sources.hoppo.url = "https://tile.openstreetmap.jp/data/hoppo.json"' style-preview.yml
yq -i '.glyphs = "https://tile.openstreetmap.jp/fonts/{fontstack}/{range}.pbf"' style-preview.yml
yq -i '.sprite = "https://tile.openstreetmap.jp/styles/openmaptiles/sprite"' style-preview.yml
