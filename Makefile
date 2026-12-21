CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3307-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3307 demo
grafico:
	./bin/ara3307 grafico assets/grafico.svg
serve:
	./bin/ara3307 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3307 demo
	./bin/ara3307 grafico /tmp/ara3307-grafico.svg
	diff assets/grafico.svg /tmp/ara3307-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3307-bin
clean:
	rm -f bin/ara3307-bin
