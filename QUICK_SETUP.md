# 🚀 Setup Veloce - Nebula School iOS

## Metodo 1: Script Automatico (Consigliato)

```bash
# 1. Scarica il progetto
git clone https://github.com/yourusername/NebulaSchool.git
cd NebulaSchool

# 2. Esegui lo script di installazione
chmod +x install.sh
./install.sh

# 3. Apri in Xcode
open NebulaSchool.xcodeproj

# 4. Premi Cmd+R
```

**Tempo totale: ~5 minuti ⏱️**

---

## Metodo 2: Makefile

```bash
# 1. Clone
git clone https://github.com/yourusername/NebulaSchool.git
cd NebulaSchool

# 2. Setup
make setup

# 3. Build
make build

# 4. Run
make run
```

---

## Metodo 3: Manuale

```bash
# 1. Crea directory
mkdir NebulaSchool
cd NebulaSchool

# 2. Inizializza Swift Package
swift package init --type executable

# 3. Aggiungi i file dalla documentazione

# 4. Build
swift build

# 5. Run
swift run
```

---

## Troubleshooting

**Errore:  "xcode-select: error"**
```bash
sudo xcode-select --install
```

**Errore: "Permission denied"**
```bash
chmod +x install.sh
./install.sh
```

**Build fallisce**
```bash
rm -rf .build . swiftpm
swift build --clean
swift build
```

**Cancella tutto e ricomincia**
```bash
make clean
swift package reset
make setup
```

---

## Verifiche

✅ Xcode 14.0+ installato  
✅ Swift 5.7+ disponibile  
✅ Git configurato  
✅ iOS 15.0+ supportato  

---

**Fatto! Inizia lo sviluppo** 🎉