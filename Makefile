# Usage: make <target> [BOOK=players]. Windows: make.bat <target> [book]
BOOK ?=
PY ?= python

.PHONY: help install build watch placeholders pages clean

help:
	@echo "make install            install Python packages (install Typst separately)"
	@echo "make build [BOOK=x]     build every book, or one, into output/"
	@echo "make watch BOOK=x       rebuild one book on every change"
	@echo "make placeholders       regenerate placeholder art and page textures"
	@echo "make pages [BOOK=x]     render a book's pages to PNG in build/pages/"
	@echo "make clean              delete build/ and output/"

install:
	$(PY) -m pip install pyyaml pillow

build:
	$(PY) tools/build.py $(BOOK)

watch:
	$(PY) tools/build.py --watch $(or $(BOOK),players)

placeholders:
	$(PY) tools/make_assets.py --force

pages:
	$(PY) tools/build.py --pages $(or $(BOOK),players)

clean:
	rm -rf build output
