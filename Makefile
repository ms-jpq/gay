MAKEFLAGS += --check-symlink-times
MAKEFLAGS += --jobs
MAKEFLAGS += --no-builtin-rules
MAKEFLAGS += --no-builtin-variables
MAKEFLAGS += --shuffle
MAKEFLAGS += --warn-undefined-variables
SHELL := bash
.DELETE_ON_ERROR:
.ONESHELL:
.SHELLFLAGS := --norc --noprofile -Eeuo pipefail -O inherit_errexit -O dotglob -O nullglob -O extglob -O failglob -O globstar -c

.DEFAULT_GOAL := help

.PHONY: clean clobber lint test fmt release

clean:
	shopt -u failglob
	rm -v -rf -- .mypy_cache/ *.egg-info/ build/ dist/

clobber: clean
	shopt -u failglob
	rm -v -rf -- .venv/

.venv/bin/python3:
	python3 -m venv -- .venv

.venv/bin/mypy: .venv/bin/python3
	'$<' -m pip install --requirement requirements.dev.txt

lint: .venv/bin/mypy
	'$<' -- ./gay

fmt: .venv/bin/mypy
	.venv/bin/isort --profile=black --gitignore -- . ./gay
	.venv/bin/black -- . ./gay

test:
	./docker/ci.sh

release: .venv/bin/mypy
	.venv/bin/python3 <<EOF
	from setuptools import setup
	from sys import argv
	argv.extend(("sdist", "bdist_wheel"))
	setup()
	EOF
