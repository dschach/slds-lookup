#!/usr/bin/env sh

printf '<link href="assets/styling.css" rel="stylesheet" />' > "doc-assets/readme.html"
echo >> "doc-assets/readme.html"
npx marked -i README.md --breaks >> "doc-assets/readme.html"

# sed -i '' 's|/images/|/assets/|g' doc-assets/README.html

# sed -i '' 's|href="./|target="_blank" href="https://github.com/SalesforceLabs/ActionPlansV4/tree/main/|g' doc-assets/README.html

# sed -i '' 's|src="force-app/main/default/staticresources/ActionPlan_Resources/about_images|class="readmeimage" src="assets|g' doc-assets/README.html