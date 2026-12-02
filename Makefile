# Build the CV PDFs from the Typst sources in cv/
#
#   make cv          general version (EN + ES) plus a no-photo EN copy for US/EU
#                    applications. CI publishes these to the "cv" GitHub release,
#                    which the README links to; the PDFs are not committed.
#   make variants    data and backend focus (EN + ES) into cv/out/, not committed.
#                    Title, summary, bullet order and some wording change per focus;
#                    bullets can also be hidden per focus (see item() in cv/lib.typ).
#   make all         both
#   make watch LANG=en FOCUS=backend   live rebuild while editing
#
# No-photo copy (US/EU applications):
#   typst compile --font-path cv/fonts --ignore-system-fonts --root cv \
#     --input photo=false [--input focus=data] cv/en.typ out.pdf
CV_DIR := cv
OUT    := $(CV_DIR)/out
SRC    := $(CV_DIR)/lib.typ $(CV_DIR)/profile.jpg $(wildcard $(CV_DIR)/fonts/*)
FOCUSES := data backend
LANGS   := en es
LANG  ?= en
FOCUS ?= general

upper = $(shell echo $(1) | tr a-z A-Z)

# Only the vendored fonts, so local and CI builds come out identical.
FONTS  := --font-path $(CV_DIR)/fonts --ignore-system-fonts
TYPST  := typst compile $(FONTS)

.PHONY: all cv variants watch clean

all: cv variants

cv: $(CV_DIR)/Sebastian_Garnica_CV_EN.pdf $(CV_DIR)/Sebastian_Garnica_CV_ES.pdf $(CV_DIR)/Sebastian_Garnica_CV_EN_nophoto.pdf

$(CV_DIR)/Sebastian_Garnica_CV_EN_nophoto.pdf: $(SRC) $(CV_DIR)/en.typ
	$(TYPST) --root $(CV_DIR) --input photo=false $(CV_DIR)/en.typ $@

$(CV_DIR)/Sebastian_Garnica_CV_%.pdf: $(SRC) $(CV_DIR)/en.typ $(CV_DIR)/es.typ
	$(TYPST) $(CV_DIR)/$(shell echo $* | tr A-Z a-z).typ $@

variants: $(foreach f,$(FOCUSES),$(foreach l,$(LANGS),$(OUT)/Sebastian_Garnica_CV_$(call upper,$(l))_$(f).pdf))

$(OUT)/Sebastian_Garnica_CV_EN_%.pdf: $(SRC) $(CV_DIR)/en.typ | $(OUT)
	$(TYPST) --root $(CV_DIR) --input focus=$* $(CV_DIR)/en.typ $@

$(OUT)/Sebastian_Garnica_CV_ES_%.pdf: $(SRC) $(CV_DIR)/es.typ | $(OUT)
	$(TYPST) --root $(CV_DIR) --input focus=$* $(CV_DIR)/es.typ $@

$(OUT):
	mkdir -p $@

watch:
	typst watch $(FONTS) --input focus=$(FOCUS) $(CV_DIR)/$(LANG).typ $(OUT)/watch_$(LANG)_$(FOCUS).pdf

clean:
	rm -rf $(OUT)
