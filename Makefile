CXXFLAGS ?= -std=c++17 -O2

montador: $(wildcard src/*)
	$(CXX) $(CXXFLAGS) -o $@ src/main.cpp

# Roda as três etapas de uma vez: make montar ARQ=tests/bin.asm
ARQ ?= tests/bin.asm
montar: montador
	./montador -p $(ARQ)
	./montador -m $(basename $(ARQ)).PRE
	./montador -o $(basename $(ARQ)).MCR
	@echo
	@cat $(basename $(ARQ)).OBJ; echo

clean:
	rm -f montador tests/*.PRE tests/*.MCR

.PHONY: montar clean
