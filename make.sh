#!/bin/bash
echo "<!DOCTYPE html>
<html lang=\"en\">
<head>
<meta charset=\"UTF-8\" />
<title>Drachenfel SRD</title>
<meta name=\"viewport\" content=\"width=device-width,initial-scale=1\" />
<meta name=\"description\" content=\"\" />
<link rel=\"stylesheet\" href=\"styles.css\">
<link rel=\"icon\" href=\"favicon.png\">
</head>
<body>
$(pandoc -f markdown index.md --toc)
</body>
</html>" > docs/index.html
