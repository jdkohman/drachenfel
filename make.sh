#!/bin/bash
pandoc -f markdown index.md --template=template.html --toc --toc-depth=2 -o docs/index.html
