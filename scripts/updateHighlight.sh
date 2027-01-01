#!/bin/sh

# Download to temporary files first. A failed download then keeps the current highlight.js.
TMP_DIR=$(mktemp -d)

if curl -fsSL "https://cdn.jsdelivr.net/gh/highlightjs/cdn-release@11/build/highlight.min.js" -o "$TMP_DIR/highlight.js" &&
	curl -fsSL "https://cdn.jsdelivr.net/npm/highlightjs-apex/dist/apex.min.js" -o "$TMP_DIR/apex.js"; then
	{
		cat "$TMP_DIR/highlight.js"
		echo
		cat "$TMP_DIR/apex.js"
	} > "doc-assets/highlight.js"
	git add doc-assets/highlight.js
else
	echo "Warning: the highlight.js download failed. doc-assets/highlight.js did not change." >&2
fi

rm -rf "$TMP_DIR"
