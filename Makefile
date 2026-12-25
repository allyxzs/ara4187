CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4187-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4187 demo
grafico:
	./bin/ara4187 grafico assets/grafico.svg
serve:
	./bin/ara4187 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4187 demo
	./bin/ara4187 grafico /tmp/ara4187-grafico.svg
	diff assets/grafico.svg /tmp/ara4187-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4187-bin
clean:
	rm -f bin/ara4187-bin
