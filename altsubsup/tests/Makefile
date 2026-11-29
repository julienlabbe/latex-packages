# For emacs: -*- outline-regexp:"## "; -*-
##################################################
# Tests of the latex altsubsup package
##################################################

name=altsubsup

## Dependances

stydir=..
dep=$(stydir)/$(name).sty $(stydir)/$(name).lua $(stydir)/$(name)-*.code.tex
src=$(filter-out $(dep),$(wildcard *.tex))

## Compilation settings

cmd=latexmk
engine?=lualatex
enginelist=lualatex pdflatex xelatex
rcoptions=-norc -r $(shell git rev-parse --show-toplevel)/.latexmkrc
extraoptions?=
runoptions=-$(engine) -time -gg $(extraoptions)

texmfcnf=error_line=79 half_error_line=50 max_print_line=79
envconfig=TEXINPUTS=$(stydir): LUAINPUTS=$(stydir): $(texmfcnf)

## Default rule

.PHONY: default all

default:all
all: legacy engine mode spbmark

## Rule: normal compilation

%.pdf: %.tex $(dep)
	$(envconfig) $(cmd) $(rcoptions) $(runoptions) $<

## Rule: compilation with latexmk continuous previou mode

.PHONY: %.pdf+

%.pdf+: extraoptions=-pvc
%.pdf+: %.tex $(dep)
	$(envconfig) $(cmd) $(rcoptions) $(runoptions) $<

## Rule template: engines test
#
# $(1): rule name
# $(2): engine
# $(3): source
##
define engine_template
.PHONY: $(1)
$(1): $(3)
	 $(MAKE) engine=$(2) extraoptions=-jobname=$(1) $(basename $(3)).pdf
endef

## Rules: engine test

.PHONY: engine
engine: $(enginelist)

$(foreach eng,$(enginelist),\
	$(eval\
		$(call engine_template,$(eng),$(eng),general.tex)))

## Rules: compatibility test with version 1

.PHONY: legacy legacy-spbmark
legacy: legacy-spbmark legacy-lualatex legacy-xelatex legacy-pdflatex

legacy-spbmark: legacy-spbmark.pdf

$(foreach eng,$(enginelist),\
	$(eval\
		$(call engine_template,legacy-$(eng),$(eng),legacy-altsubsup.tex)))

## Rule: mode

.PHONY: mode
mode: lua.pdf active-symbols.pdf active-delimiters.pdf

## Rule: spbmark

.PHONY: spbmak
spbmark: spbmark.pdf

## Rules: cleaning

.PHONY: clean cleanall

clean:
	$(envconfig) $(cmd) $(rcoptions) -c
	$(foreach eng,$(enginelist), \
		$(envconfig) $(cmd) $(rcoptions) -c -f $(eng); \
		$(envconfig) $(cmd) $(rcoptions) -c -f legacy-$(eng);)

cleanall:clean
	rm *.pdf

## Rule: package

$(dep) &:$(stydir)/$(name).dtx $(stydir)/$(name).ins
	$(MAKE) -C $(stydir) sty
