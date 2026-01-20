#!/bin/bash

# ============================================================================
# Nebula School - iOS App Installation Script
# Installa e configura automaticamente l'app iOS
# ============================================================================

set -e

# Colori per output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Header
echo -e "${BLUE}"
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║                  NEBULA SCHOOL - iOS App                      ║"
echo "║               Installazione Automatica v1.0                   ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo -e "${NC}\n"

# Funzione per stampare messaggi
log() {
    echo -e "${GREEN}[✓]${NC} $1"
}

error() {
    echo -e "${RED}[✗]${NC} $1"
    exit 1
}

warning() {
    echo -e "${YELLOW}[! ]${NC} $1"
}

# Verifica requisiti
echo -e "${BLUE}Verifica dei requisiti... ${NC}\n"

# Controlla Xcode
if ! command -v xcode-select &> /dev/null; then
    error "Xcode non è installato.  Scarica da: https://developer.apple.com/download/"
fi
log "Xcode installato"

# Controlla Git
if ! command -v git &> /dev/null; then
    error "Git non è installato"
fi
log "Git installato"

# Controlla Swift
swift_version=$(swift --version)
log "Swift installato: $swift_version"

# Controlla CocoaPods (opzionale ma consigliato)
if ! command -v pod &> /dev/null; then
    warning "CocoaPods non installato (opzionale)"
    read -p "Installare CocoaPods? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo -e "${BLUE}Installazione CocoaPods...${NC}"
        sudo gem install cocoapods
        log "CocoaPods installato"
    fi
else
    log "CocoaPods installato"
fi

echo -e "\n${BLUE}Setup del progetto...${NC}\n"

# Crea directory progetto
PROJECT_DIR="NebulaSchool"
if [ ! -d "$PROJECT_DIR" ]; then
    log "Creazione directory: $PROJECT_DIR"
    mkdir -p "$PROJECT_DIR"
fi

cd "$PROJECT_DIR"

# Crea struttura cartelle
log "Creazione struttura directory..."
mkdir -p Sources/NebulaSchool/Views
mkdir -p Sources/NebulaSchool/Models
mkdir -p Sources/NebulaSchool/Managers
mkdir -p Tests/NebulaSchoolTests

# Crea Package.swift per gestire il progetto
log "Creazione Package.swift..."
cat > Package.swift << 'EOF'
// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "NebulaSchool",
    platforms: [
        .iOS(.v15)
    ],
    products:  [
        .library(
            name: "NebulaSchool",
            targets: ["NebulaSchool"]
        )
    ],
    targets: [
        .target(
            name: "NebulaSchool",
            dependencies: [],
            path: "Sources/NebulaSchool"
        )
    ]
)
EOF

# Crea . gitignore
log "Creazione .gitignore..."
cat > .gitignore << 'EOF'
# Xcode
build/
*.pbxuser
*. xcworkspace/xcuserdata
xcuserdata/
*. xcworkspace
*. xcodeproj/xcuserdata/

# Swift Package Manager
.build/
*. resolved
. swiftpm/

# CocoaPods
Pods/
Podfile.lock

# Ambiente
.env
.env.local

# macOS
.DS_Store

# Logs
*.log
EOF

# Crea README
log "Creazione README. md..."
cat > README.md << 'EOF'
# Nebula School - iOS App

Un'applicazione iOS moderna per la gestione delle lezioni, voti e scadenze scolastiche.

## Requisiti Minimi
- iOS 15.0+
- Xcode 14.0+
- Swift 5.7+
- macOS 12.0+

## Installazione Veloce

```bash
# Clone il repository
git clone https://github.com/yourusername/NebulaSchool.git
cd NebulaSchool

# Esegui lo script di installazione
chmod +x install.sh
./install.sh