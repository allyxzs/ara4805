CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4805-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4805 demo
grafico:
	./bin/ara4805 grafico assets/grafico.svg
serve:
	./bin/ara4805 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4805 demo
	./bin/ara4805 grafico /tmp/ara4805-grafico.svg
	diff assets/grafico.svg /tmp/ara4805-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4805-bin
clean:
	rm -f bin/ara4805-bin
