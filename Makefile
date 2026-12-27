CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5198-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5198 demo
grafico:
	./bin/ara5198 grafico assets/grafico.svg
serve:
	./bin/ara5198 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5198 demo
	./bin/ara5198 grafico /tmp/ara5198-grafico.svg
	diff assets/grafico.svg /tmp/ara5198-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5198-bin
clean:
	rm -f bin/ara5198-bin
