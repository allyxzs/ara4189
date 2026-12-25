CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4189-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4189 demo
grafico:
	./bin/ara4189 grafico assets/grafico.svg
serve:
	./bin/ara4189 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4189 demo
	./bin/ara4189 grafico /tmp/ara4189-grafico.svg
	diff assets/grafico.svg /tmp/ara4189-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4189-bin
clean:
	rm -f bin/ara4189-bin
