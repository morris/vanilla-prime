#!/usr/bin/env bash
set -o errexit
set -o nounset
set -o pipefail
set -x

rm -rf build dist
mkdir -p build

bash scripts/vendor.sh
bash scripts/env.sh

cp public/index.html build
tsc --project tsconfig.build.json
sass --no-source-map --style=compressed src/css/main.scss build/css/main.css
cp public/js/env.js build/js

bash scripts/minify.sh
cbst build dist cbst.json
cp build/js/env.js dist/js
