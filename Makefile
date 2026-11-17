TYPST ?= typst
FONTDIR = assets/fonts

.PHONY: build watch ats preview json clean

build:
	$(TYPST) compile main.typ cv.pdf --font-path $(FONTDIR)

watch:
	$(TYPST) watch main.typ cv.pdf --font-path $(FONTDIR)

ats:
	$(TYPST) compile main-ats.typ cv-ats.pdf --font-path $(FONTDIR)

preview:
	$(TYPST) compile main.typ cv-preview.png --font-path $(FONTDIR) --ppi 200

# CV content as JSON, consumed by the ledent.dev website
json:
	$(TYPST) eval 'query(<cv>).first().value' --in export.typ --pretty > cv.json

clean:
	rm -f cv.pdf cv-ats.pdf cv-preview.png cv.json
