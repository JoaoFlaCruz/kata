SHELL := /bin/bash

DC=docker compose
SVC=cpp

# Binário gerado pelo CMake (ajuste se o nome for outro)
CMD ?= ./build/debug/app
CASES ?= tests/cases.tsv

.PHONY: build test judge shell clean

build:
	$(DC) run --rm $(SVC) bash -lc "cmake --preset debug && cmake --build --preset debug"

# Testes unitários via CTest (GoogleTest)
test:
	$(DC) run --rm $(SVC) bash -lc "cmake --preset debug && cmake --build --preset debug && ctest --preset debug"

# Juiz estilo LeetCode (compara STDIN -> STDOUT com expected)
judge:
	$(DC) run --rm $(SVC) bash -lc "cmake --preset debug && cmake --build --preset debug && chmod +x tools/judge.sh && ./tools/judge.sh \"$(CMD)\" \"$(CASES)\""

shell:
	$(DC) run --rm $(SVC) bash

clean:
	rm -rf build


