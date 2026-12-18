# SPDX-License-Identifier: AGPL-3.0

#    -----------------------------------------------------
#    Copyright © 2024, 2025, 2026  Pellegrino Prevete
#
#    All rights reserved
#    -----------------------------------------------------
#
#    This program is free software: you can redistribute
#    it and/or modify it under the terms of the
#    GNU Affero General Public License as published by
#    the Free Software Foundation, either version 3 of
#    the License, or (at your option) any later version.
#
#    This program is distributed in the hope that it
#    will be useful, but WITHOUT ANY WARRANTY;
#    without even the implied warranty of
#    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
#    See the GNU Affero General Public License for
#    more details.
#
#    You should have received a copy of the
#    GNU Affero General Public License
#    along with this program.
#    If not, see <https://www.gnu.org/licenses/>.

SHELL ?= bash
_NPM ?= true
_DOCS ?= true
PREFIX ?= /usr/local
_PROJECT=crash-js
_GHPAGES_CUSTOM_DOMAIN ?= true
_DOMAIN_ROOT ?= humaninstrumentalityproject.org
_DOMAIN ?= $(_PROJECT).$(_DOMAIN_ROOT)
_GITHUB_NS ?= themartiancompany
_GHPAGES_HTTP_URL ?= https://$(_GITHUB_NS).github.io/$(_PROJECT)
_HTTP_URL ?= https://$(_DOMAIN)
HTML_GENERATOR ?= pandoc
_PROJECT_NPM=$(_PROJECT)
DOC_DIR=$(DESTDIR)$(PREFIX)/share/doc/$(_PROJECT)
USR_DIR=$(DESTDIR)$(PREFIX)
BIN_DIR=$(DESTDIR)$(PREFIX)/bin
LIB_DIR=$(DESTDIR)$(PREFIX)/lib/lib$(_PROJECT)
MAN_DIR?=$(DESTDIR)$(PREFIX)/share/man
NODE_DIR=$(DESTDIR)$(PREFIX)/lib/node_modules/$(_PROJECT)/$(_PROJECT)
AHSI_DIR=$(PREFIX)/lib/node_modules/ahsi
BUILD_NPM_DIR=build
BUILD_HTML_DIR=build-html

_INSTALL_FILE=\
  install \
    -vDm644
_INSTALL_EXE=\
  install \
    -vDm755
_INSTALL_DIR=\
  install \
    -vdm755
_MAKE_EXE=\
  chmod \
    755
_MAKE_LINK=\
  ln \
    -sv

RST_FILES=\
  $(wildcard \
      *.rst)
MD_FILES=\
  $(wildcard \
      *.md)

DOC_FILES=\
  $(wildcard \
      *.rst) \
  $(wildcard \
      *.md)

SCRIPT_FILES=\
  $(wildcard \
      $(_PROJECT)/*)
NPM_FILES=\
  "$(_PROJECT)" \
  "README.md" \
  "COPYING" \
  "AUTHORS.rst" \
  "dist" \
  "eslint.config.mjs" \
  "fs-worker.webpack.config.cjs" \
  "package.json" \
  "webpack.config.cjs"

_BUILD_TARGETS:=\
  build \
  build-man \
  build-npm \
  build-webpack \
  gh-pages \
  html
_BUILD_TARGETS_ALL:=\
  all \
  $(_BUILD_TARGETS)
_CHECK_TARGETS=\
  eslint
_CHECK_TARGETS_ALL=\
  check \
  $(_CHECK_TARGETS)
_CLEAN_TARGETS_ALL:=\
  clean
_INSTALL_TARGETS=\
  install-scripts \
  install-doc \
  install-examples \
  install-man
_INSTALL_TARGETS_ALL=\
  install \
  $(_INSTALL_TARGETS)
_PREPARE_TARGETS:=\
  prepare-all \
  prepare-docs \
  prepare-examples \
  prepare-man
_PREPARE_TARGETS_ALL:=\
  prepare \
  $(_PREPARE_TARGETS)
_PUBLISH_TARGETS:=\
  gh-pages \
  publish-gh-pages
_UNINSTALL_TARGETS:=\
  uninstall-man
_UNINSTALL_TARGETS_ALL:=\
  $(_UNINSTALL_TARGETS) \
  uninstall
_PHONY_TARGETS:=\
  $(_BUILD_TARGETS_ALL) \
  $(_CHECK_TARGETS_ALL) \
  $(_INSTALL_TARGETS_ALL) \
  $(_PREPARE_TARGET_ALL) \
  $(_PUBLISH_TARGET_ALL) \
  $(_UNINSTALL_TARGETS_ALL)

all: $(_BUILD_TARGETS)

clean:

	rm \
	  -rf \
	  "$(BUILD_HTML_DIR)"

prepare:

	make \
	  prepare-examples; \
	git \
	  submodule \
	    update \
	      --init \
	      "examples/ahsi" || \
	true
	if [[ "$(_DOCS)" == "true" ]]; then \
	  make \
	    prepare-docs; \
	fi

prepare-all:

	git \
	  submodule \
	  init \
	  --recursive

prepare-examples:

	git \
	  submodule \
	    update \
	      --init \
	      "examples/ahsi" || \
	true

prepare-docs:

	git \
	  submodule \
	    update \
	      --init \
	      "docs" || \
	true

prepare-man:

	git \
	  submodule \
	    update \
	    --init \
	      "man" || \
	true

check: $(_CHECK_TARGETS)

eslint:

	npm \
	  run \
	    lint

install: install-scripts install-doc install-examples install-man

build:

	if [[ "$(_NPM)" == "false" ]]; then \
	  make \
	    build-webpack; \
	elif [[ "$(_NPM)" == "true" ]]; then \
	  make \
	    build-npm; \
	else \
	  echo \
	   "Invalid value for '$(_NPM)'." \
	   1>&2; \
	   exit \
	     1; \
	fi
	make \
	  build-man

build-man:

	make \
	  prepare
	mkdir \
	  -p \
	  "build/man"
	rst2man \
	  "man/lib$(_PROJECT).1.rst" \
	  "build/man/lib$(_PROJECT).1"

build-webpack:

	make \
	  prepare
	$(INSTALL_DIR) \
	  "build/dist/$(_PROJECT)"
	cp \
	  -r \
	  "$(_PROJECT)" \
	  "webpack.config.cjs" \
	  "build"
	_webpack=( \
	  "$$(command \
	        -v \
	        "webpack")"; \
	if [[ "${_webpack}" == "" ]]; then \
	  _webpack=(
	    npx
	      webpack); \
	fi; \
	cd \
	  "build"; \
        "${_webpack[@]}" \
	  --mode \
	    'production' \
	  --config \
	  'fs-worker.webpack.config.cjs' \
	  --stats-error-details; \
	mv \
	  'fs-worker.js' \
	  'dist/$(_PROJECT)/fs-worker.js'; \
        "${_webpack[@]}" \
	  --mode \
	    'production' \
	  --config \
	    'webpack.config.cjs' \
	  --stats-error-details; \
	mv \
	  "$(_PROJECT).js" \
	  "dist/$(_PROJECT)"

build-npm:

	make \
	  prepare
	mkdir \
	  -p \
	  "build/man"
	rst2man \
	  "man/lib$(_PROJECT).1.rst" \
	  "build/lib$(_PROJECT).1"
	_version="$$( \
	  npm \
	    view \
	      "$${PWD}" \
	      "version")"; \
	cp \
	  -r \
	  $(NPM_FILES) \
	  "build"; \
	cd \
	  "build"; \
	npm \
	  install \
	    --save-dev; \
	npm \
	  install \
	    --include="optional"; \
	rm \
	  -rf \
	  "$(_PROJECT).js"; \
	npm \
	  run \
	    build; \
	npm \
	  pack; \
	mv \
	  "$(_PROJECT)-$${_version}.tgz" \
	  ".."

html:

	make \
	  prepare-man
	mkdir \
	  -p \
	  "$(BUILD_HTML_DIR)"
	sed \
	  "s/insert.version.here/$(_VERSION)/g" \
	  "variables.rst" > \
	  "$(BUILD_HTML_DIR)/variables.rst"; \
	_HTTP_URL="$(_HTTP_URL)"; \
	if [[ "$(_GHPAGES_CUSTOM_DOMAIN)" == "true" ]]; then \
	  _MAN_URL="$(_GHPAGES_HTTP_URL)"; \
	fi; \
	sed \
	  "s|insert.domain.here|$${_HTTP_URL}|g" \
	  -i \
	  "$(BUILD_HTML_DIR)/variables.rst"; \
	cp \
	  -r \
	  "COPYING" \
	  $(MD_FILES) \
	  $(RST_FILES) \
	  *".html" \
	  *".tags" \
	  "build/dist/$(_PROJECT)/$(_PROJECT).js" \
	  "build/dist/$(_PROJECT)/fs-worker.js" \
	  "$(BUILD_HTML_DIR)"; \
	cp \
	  "$${PWD}/man/dark-mode.css" \
	  "$(BUILD_HTML_DIR)/dark-mode.html"; \
	for _file in *"tags.html"; do \
	  sed \
	    "s|insert.domain.here|$${_HTTP_URL}|g" \
	    -i \
	    "$(BUILD_HTML_DIR)/$${_file}"; \
	done; \
	make \
	  build-html-md-$(HTML_GENERATOR); \
	make \
	  build-html-rst-$(HTML_GENERATOR); \
	cp \
	  "$(BUILD_HTML_DIR)/README.html" \
	  "$(BUILD_HTML_DIR)/index.html"; \
	rm \
	  -vf \
	  "$${PWD}/$(BUILD_HTML_DIR)/dark-mode.html" \
	  "$${PWD}/$(BUILD_HTML_DIR)/"*.md \
	  "$${PWD}/$(BUILD_HTML_DIR)/"*.rst;

build-html-md-pandoc:

	cd \
	  "$(BUILD_HTML_DIR)"; \
	for _file in $(MD_FILES); do \
	  _msg=( \
	    "Processing $${_file}" \
	  ); \
	  echo \
	    "$${_msg[*]}"; \
	  sed \
	    "s/.md)/.html)/g" \
	    -i \
	    "$${PWD}/$${_file}"; \
	  sed \
	    "s/.rst)/.html)/g" \
	    -i \
	    "$${PWD}/$${_file}"; \
	  cat \
	    "$${PWD}/$${_file%.md}.tags" \
	    "$${PWD}/$${_file}" > \
	    "$${PWD}/$${_file%.md}.web.md"; \
	  pandoc \
	    --verbose \
	    -s \
	      "$${PWD}/$${_file%.md}.web.md" \
	    -H \
	      "$${PWD}/$${_file%.md}.tags.html" \
	    -H \
	      "$${PWD}/dark-mode.html" \
	    -V \
	      title:"" \
	    -o \
	      "$${PWD}/$${_file%.md}.html"; \
	done; \
	echo \
	  "Re-building index file to include the library."; \
	pandoc \
	  --verbose \
	  -s \
	    "$${PWD}/README.web.md" \
	  -B \
	    "$${PWD}/../build/dist/crash-js/index.html" \
	  -H \
	    "$${PWD}/README.tags.html" \
	  -H \
	    "$${PWD}/dark-mode.html" \
	  -V \
	    title:"" \
	  -o \
	    "$${PWD}/$${_file%.md}.html"; \


build-html-rst-pandoc:

	cd \
	  "$(BUILD_HTML_DIR)"; \
	for _file in $(DOCS_RST_FILES); do \
	  _msg=( \
	    "Processing $${_file}" \
	  ); \
	  echo \
	    "$${_msg[*]}"; \
	  rst2html \
	    "$${PWD}/$${_file}" \
	    "$${PWD}/$${_file%.rst}.html"; \
	  pandoc \
	    --verbose \
	    -s \
	      "$${PWD}/$${_file}" \
	    -H \
	      "$${PWD}/$${_file%.rst}.tags.html" \
	    -H \
	      "$${PWD}/dark-mode.html" \
	    -o \
	      "$${PWD}/$${_file%.rst}.html"; \
	done

gh-pages:

	git \
	  clone \
	    "https://github.com/$(_GITHUB_NS)/$(_PROJECT)" \
	    --branch \
	      "gh-pages" \
	    "$(BUILD_HMTL_DIR)" || \
	true; \
	git \
	  init \
	    "$(BUILD_HTML_DIR)" \
	    --initial-branch \
	      "gh-pages" || \
	true; \
	git \
	  -C \
	    "$(BUILD_HTML_DIR)" \
	  remote \
	    add \
	      "origin-$(_GITHUB_NS)" \
	      "github:$(_GITHUB_NS)/$(_PROJECT)" || \
	true; \
	git \
	  -C \
	    "$(BUILD_HTML_DIR)" \
	  pull \
	    "origin-$(_GITHUB_NS)" \
	      "gh-pages" || \
	true; \
	make \
	  html; \
	cd \
	  "$(BUILD_HTML_DIR)"; \
	git \
	  add \
	    "COPYING" \
	    *".js" \
	    *".html"; \
	git \
 	  commit \
	    -a \
	    -S \
	    -m \
	    "Build HTML pages."

install-examples:

	make \
	  prepare
	cd \
	  "examples/ahsi"; \
	make \
	 all; \
	make \
	  install;

install-npm:

	_npm_opts=( \
	  -g \
	  --prefix \
	    "$(USR_DIR)" \
	); \
	_version="$$( \
	  npm \
	    view \
	      "$${PWD}" \
	      "version")"; \
	npm \
	  install \
	    "$${_npm_opts[@]}" \
	    "$(_PROJECT)-$${_version}.tgz"; \
	$(_INSTALL_DIR) \
	  "$(LIB_DIR)"; \
	$(_MAKE_LINK) \
          "$(DESTDIR)$(PREFIX)/lib/node_modules/$(_PROJECT)/$(_PROJECT)/$(_PROJECT)" \
	  "$(LIB_DIR)/$(_PROJECT)" || \
	true; \
	$(_MAKE_LINK) \
          "$(DESTDIR)$(PREFIX)/lib/node_modules/$(_PROJECT)/$(_PROJECT)/fs-utils" \
	  "$(LIB_DIR)/fs-utils" || \
	true; \
	$(_MAKE_LINK) \
          "$(DESTDIR)$(PREFIX)/lib/node_modules/$(_PROJECT)/$(_PROJECT)/utils" \
	  "$(LIB_DIR)/utils" || \
	true

install-scripts:

	if [[ "$(_NPM)" == "false" ]]; then \
	  $(_INSTALL_DIR) \
	    "$(LIB_DIR)/nodejs"; \
	  cp \
	    -r \
	    $$(printf \
	         "$${PWD}/%s " \
	         $$(cat \
	              "$${PWD}/package.json" | \
	              jq \
	                --raw-output \
	                '.files[]')) \
	    "$(LIB_DIR)/nodejs"; \
	  rm \
	    "$(LIB_DIR)/nodejs/node_modules" || \
	    true; \
	  $(_MAKE_LINK) \
	    "$(PREFIX)/lib/node_modules" \
	    "$(LIB_DIR)/nodejs/node_modules" || \
	    true; \
	  $(_MAKE_LINK) \
	    "$(PREFIX)/lib/lib$(_PROJECT)/nodejs/$(_PROJECT)/$(_PROJECT)" \
	    "$(LIB_DIR)/$(_PROJECT)" || \
	    true; \
	  $(_MAKE_LINK) \
	    "$(PREFIX)/lib/lib$(_PROJECT)/nodejs/$(_PROJECT)/fs-utils" \
	    "$(LIB_DIR)/fs-utils" || \
	    true; \
	  $(_MAKE_LINK) \
	    "$(PREFIX)/lib/lib$(_PROJECT)/nodejs/$(_PROJECT)/utils" \
	    "$(LIB_DIR)/utils" || \
	    true; \
	  rm \
	    -rf \
            "$(DESTDIR)$(PREFIX)/lib/node_modules/$(_PROJECT_NPM)"; \
	  $(_MAKE_LINK) \
	    "$(PREFIX)/lib/lib$(_PROJECT)/nodejs" \
	    "$(DESTDIR)$(PREFIX)/lib/node_modules/$(_PROJECT_NPM)" || \
	    true; \
	  $(_MAKE_LINK) \
	    "$(PREFIX)/lib/lib$(_PROJECT)/nodejs" \
	    "$(DESTDIR)$(PREFIX)/lib/node_modules/lib$(_PROJECT_NPM)" || \
	    true; \
	elif [[ "$(_NPM)" == "true" ]]; then \
	  make \
	    install-npm; \
	  $(_MAKE_LINK) \
	    "$(PREFIX)/lib/node_modules/$(_PROJECT_NPM)" \
	    "$(LIB_DIR)/nodejs" || \
	  true; \
	  $(_MAKE_LINK) \
	    "$(PREFIX)/lib/node_modules/$(_PROJECT_NPM)" \
	    "$(DESTDIR)$(PREFIX)/lib/node_modules/lib$(_PROJECT_NPM)" || \
	  true; \
	fi

publish-npm:

	cd \
	  "build"; \
	npm \
	  publish

install-doc:

	$(_INSTALL_FILE) \
	  $(MD_FILES) \
	  $(RST_FILES) \
	  -t \
	  $(DOC_DIR)

install-man:

	make \
	  prepare
	cd \
	  "man"; \
	make \
	  "install-man"

publish: publish-gh-pages

publish-gh-pages:

	make \
	  "gh-pages"; \
	cd \
	  "$(BUILD_HTML_DIR)"; \
	git \
	  push \
	    "origin-$(_GITHUB_NS)" \
	    "gh-pages";

uninstall: uninstall-scripts uninstall-man

uninstall-scripts:

	rm \
	  -rf \
	  "$(LIB_DIR)" \
	  "$(NODE_DIR)" \
	  "$(DESTDIR)$(PREFIX)/lib/node_modules/$(_PROJECT_NPM)" \
	  "$(DESTDIR)$(PREFIX)/lib/node_modules/lib$(_PROJECT_NPM)"


uninstall-man:

	make \
	  prepare
	cd \
	  "man"; \
	make \
	  uninstall-man

.PHONY: $(_PHONY_TARGETS)
