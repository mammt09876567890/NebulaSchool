.PHONY: help install build test run clean setup

help:
	@echo "Nebula School - Comandi disponibili:"
	@echo "  make install    - Installa il progetto"
	@echo "  make build      - Compila il progetto"
	@echo "  make test       - Esegue i test"
	@echo "  make run        - Esegue l'app"
	@echo "  make clean      - Pulisce i file di build"
	@echo "  make setup      - Setup completo"

setup:  check-requirements
	@echo "🚀 Setup Nebula School..."
	@mkdir -p Sources/NebulaSchool
	@mkdir -p Tests
	@swift package init --type executable
	@echo "✓ Setup completato!"

check-requirements:
	@command -v swift >/dev/null || (echo "Swift non installato"; exit 1)
	@command -v git >/dev/null || (echo "Git non installato"; exit 1)
	@echo "✓ Requisiti OK"

install:  check-requirements setup
	@echo "✓ Installazione completata!"

build: 
	@swift build

test:
	@swift test

run:  build
	@swift run NebulaSchool

clean: 
	@rm -rf . build
	@rm -rf .swiftpm
	@echo "✓ Cartelle pulite"

format:
	@swift format -i -r Sources/
	@echo "✓ Codice formattato"