# 📡 free trading signals — daily picks: https://194-242-56-10.sslip.io/m/gh
.PHONY: test lint example demo all

test:
	python3 -m unittest discover -s tests -t . -v

lint:
	ruff check .

example:
	bash examples/tiffinly/run.sh

demo:
	python3 -m http.server 8000 --directory docs

all: lint test example
