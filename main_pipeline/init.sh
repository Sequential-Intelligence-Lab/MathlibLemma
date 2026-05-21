#!/bin/bash

git submodule update --init --depth=1 kimina-lean-server 
pushd kimina-lean-server
git checkout master
popd

git submodule update --init --depth=1 repl 
pushd repl 
lake build
popd

git submodule update --init --depth=1 mathlib4-lemma 
pushd mathlib4-lemma 
git checkout master
lake exe cache get
lake build
popd

uv sync
source .venv/bin/activate