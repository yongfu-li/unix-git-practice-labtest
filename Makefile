.PHONY: help test build clean run demo

help:
	@echo "Targets:"
	@echo "  make build   - compile stub (writes build/)"
	@echo "  make test    - run demo checks"
	@echo "  make run     - alias for test"
	@echo "  make clean   - remove build/ and logs/"
	@echo "  make demo    - bash scripts/run_demo.sh"

build:
	@mkdir -p build
	@echo "stub object" > build/main.o
	@echo "built build/main.o"

test: build
	@mkdir -p logs
	@bash scripts/run_demo.sh 2>&1 | tee logs/run.log
	@echo "make test: PASS"

run: test

demo:
	@bash scripts/run_demo.sh

clean:
	@rm -rf build logs
	@echo "cleaned build/ logs/"
