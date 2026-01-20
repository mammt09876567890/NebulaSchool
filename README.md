# 🚀 Nebula School - iOS App

Un'applicazione iOS moderna per la gestione delle lezioni, voti e scadenze scolastiche con tema futuristico e interfaccia vetro liquido. 

<div align="center">
  
  ![Swift](https://img.shields.io/badge/Swift-5.7+-orange? logo=swift)
  ![iOS](https://img.shields.io/badge/iOS-15. 0+-blue?logo=apple)
  ![License](https://img.shields.io/badge/License-MIT-green)
  ![Status](https://img.shields.io/badge/Status-Active-brightgreen)
  
</div>

## ✨ Funzionalità

- 📚 **Gestione Lezioni** - Timeline interattiva con orari e aule
- 📊 **Tracciamento Voti** - Media in tempo reale con grafico
- 📅 **Scadenze Smart** - Timeline con evidenziazione urgenti
- 🎨 **5 Temi** - Neon Blue, Cyber Pink, Emerald Green, Amber Gold, Cosmic Purple
- 💾 **Sincronizzazione** - Auto-save ogni 30 secondi
- 🔔 **Notifiche** - Toast system per feedback istantaneo
- 📱 **Responsive** - Ottimizzato per tutti i device iOS

## 🎯 Requisiti

- **iOS**:  15.0+
- **Xcode**: 14.0+
- **Swift**:  5.7+
- **macOS**: 12.0+ (per sviluppo)

## 🚀 Avvio Veloce

### Metodo 1: Script Automatico (Consigliato)

```bash
# Clone il repository
git clone https://github.com/yourusername/NebulaSchool.git
cd NebulaSchool

# Esegui lo script di installazione
chmod +x SETUP_COMPLETE.sh
./SETUP_COMPLETE.sh
```

**Tempo:  ~5 minuti ⏱️**

### Metodo 2: Makefile

```bash
git clone https://github.com/yourusername/NebulaSchool.git
cd NebulaSchool

make setup    # Configura il progetto
make build    # Compila
make run      # Esegui
```

**Tempo: ~3 minuti ⏱️**

### Metodo 3: Manuale

```bash
# Clone
git clone https://github.com/yourusername/NebulaSchool.git
cd NebulaSchool

# Build con Swift
swift build

# Apri in Xcode
open NebulaSchool.xcodeproj

# Premi Cmd+R
```

## 📱 Struttura Progetto

```
Sources/NebulaSchool/
├── NebulaSchoolApp.swift      # Configurazione app
├── ContentView.swift          # Vista principale
├── Models.swift               # Strutture dati
├── Views/                     # Componenti UI
└── Managers/                  # Logica applicativa
```

## 🛠️ Comandi Disponibili

```bash
# Build
swift build

# Test
swift test

# Esegui
swift run

# Formato codice
swift format -i -r Sources/

# Pulisci
make clean

# Sviluppo con hot-reload
swift build -Xswiftc -suppress-warnings
```

## 🎨 Personalizzazione Tema

Modifica i colori in `Sources/NebulaSchool/Managers/ThemeManager.swift`:

```swift
let themes:  [String: Color] = [
    "Neon Blue": Color(red: 0, green: 0. 85, blue: 1),
    // Aggiungi il tuo tema... 
]
```

## 📚 Architettura

```
┌─────────────────────────────────────┐
│         Views (SwiftUI)             │
│  Header • Timeline • Cards          │
└─────────────┬───────────────────────┘
              │
┌─────────────▼───────────────────────┐
│    Managers (@ObservableObject)     │
│  State • Theme • Lessons • Grades   │
└─────────────┬───────────────────────┘
              │
┌─────────────▼───────────────────────┐
│     Models (Codable Structs)        │
│  Lesson • Grade • Deadline          │
└─────────────┬───────────────────────┘
              │
┌─────────────▼───────────────────────┐
│      UserDefaults Storage           │
│        (Persistenza Dati)           │
└─────────────────────────────────────┘
```

## 🔄 Ciclo di Vita

1. **App Launch** → AppCoordinator inizializza managers
2. **Load State** → Dati caricati da UserDefaults
3. **Theme Apply** → Tema applicato all'app
4. **Render UI** → Vista principale renderizzata
5. **Auto-Save** → Dati salvati ogni 30 secondi

## 💾 Persistenza Dati

I dati vengono memorizzati in `UserDefaults` con chiave `nebula_school_data`:

```swift
struct StorageData: Codable {
    let currentTheme: String
    let lessons: [Lesson]
    let grades: [Grade]
    let deadlines: [Deadline]
}
```

## 🧪 Testing

```bash
# Esegui tutti i test
swift test

# Esegui test specifici
swift test NebulaSchoolTests. StateManagerTests

# Test con output dettagliato
swift test --verbose
```

## 🚀 Deployment

### Su Device Fisico

1. Connetti iPhone via USB
2. Seleziona device in Xcode
3. Premi Cmd+R

### Su App Store

1. Configura Bundle Identifier in Xcode
2. Crea certificati su Apple Developer
3. Build & upload tramite Xcode Organizer

## 📖 Documentazione

- [QUICK_START.md](QUICK_START.md) - Guida veloce
- [CONTRIBUTING.md](CONTRIBUTING.md) - Come contribuire
- [API. md](docs/API.md) - Documentazione API (se presente)

## 🐛 Troubleshooting

### Build fallisce
```bash
rm -rf .build
swift package clean
swift build
```

### Tema non cambia
- Verifica che ThemeManager sia correttamente iniettato
- Controlla UserDefaults per preferenze salvate

### Dati non persistono
- Assicurati che `StateManager. saveToStorage()` sia chiamato
- Controlla permessi app in Settings

## 📝 Contributing

Le contribuzioni sono benvenute! Vedi [CONTRIBUTING.md](CONTRIBUTING.md) per dettagli.

1. Fork il progetto
2. Crea un feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add AmazingFeature'`)
4. Push al branch (`git push origin feature/AmazingFeature`)
5. Apri una Pull Request

## 📄 Licenza

Questo progetto è distribuito sotto la [MIT License](LICENSE).

## 🙏 Ringraziamenti

- SwiftUI per la bellissima framework
- Apple per gli strumenti di sviluppo

## 📬 Contatti & Support

- 🐛 Issues:  [GitHub Issues](https://github.com/yourusername/NebulaSchool/issues)
- 💬 Discussions: [GitHub Discussions](https://github.com/yourusername/NebulaSchool/discussions)
- 📧 Email: support@nebulaschool.app

## 🗺️ Roadmap

- [ ] Support per iCloud Sync
- [ ] App Widget per Home Screen
- [ ] Notifiche push per scadenze
- [ ] Dark/Light mode migliore
- [ ] Esportazione PDF voti
- [ ] Integrazione con Calendar
- [ ] Statistiche avanzate
- [ ] Versione macOS/iPadOS

---

<div align="center">

**Sviluppato con ❤️ per studenti brillanti**

[⭐ Stella il repository](https://github.com/yourusername/NebulaSchool/stargazers) se ti è piaciuto!

![Made with Love](https://img.shields.io/badge/Made%20with-❤️-red)

</div>