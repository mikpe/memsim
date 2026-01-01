# Makefile for memsim

SHELL=/bin/bash
REBAR3=$(shell type -p rebar3 || echo ./rebar3)
REBAR3_GIT=https://github.com/erlang/rebar3.git
REBAR3_VSN=3.25.1

build:	$(REBAR3)
	mkdir -p priv
	$(REBAR3) do compile, xref, dialyzer

check eunit test:	$(REBAR3)
	$(REBAR3) eunit

shell:	$(REBAR3)
	$(REBAR3) shell

install:

distclean realclean:	clean
	rm -f ./rebar3

clean:	$(REBAR3)
	$(REBAR3) clean
	rm -rf _build priv

./rebar3:
	mkdir -p _build; \
	cd _build; \
	git clone --quiet $(REBAR3_GIT); \
	cd rebar3; \
	git checkout --quiet $(REBAR3_VSN); \
	./bootstrap; \
	mv rebar3 ../../; \
	cd ../..; \
	rm -rf _build/rebar3
