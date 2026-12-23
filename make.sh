#!/bin/bash
pandoc -f markdown index.md --template=template.html --toc -o docs/index.html
