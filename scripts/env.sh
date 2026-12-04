#!/usr/bin/env sh
set -o errexit
set -o nounset
set -o pipefail

# Reads all environment variables starting with PRIME_
# and puts them in an env.js file in the public directory.
# Importing env.js exposes the variables as `window.env`.

if [ -f .env ]; then
  set -a
  source .env
  set +a
fi

PUBLIC_DIR="${PUBLIC_DIR:-public}"
mkdir -p "$PUBLIC_DIR/js"

cat <<EOF > "$PUBLIC_DIR/js/env.js"
window.env = Object.fromEntries(
  \`$(printenv | grep "^PRIME_")\`
    .split(/\r?\n/g)
    .filter(line => line)
    .map(line => [
      line.slice(0, line.indexOf("=")),
      line.slice(line.indexOf("=") + 1),
    ])
);
EOF
