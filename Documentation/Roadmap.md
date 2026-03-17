# Budget App – Roadmap

## Ziel
Eine persönliche Budget-App für iPhone und Mac.
Offline-first, lokale Speicherung mit SwiftData.
Später: iCloud Sync, optional Bank-Import.

## Phasen

### Phase 0 – Projektgrundlage (jetzt)
- [x] Xcode-Projekt (iOS + macOS Targets)
- [x] SwiftData aktiv
- [x] Konten (Account) anlegen/löschen
- [x] Git/Commits eingerichtet
- [ ] Dokumentation (Roadmap + Architektur)

### Phase 1 – Core Daten & Erfassen
1. Transaktionen (Einnahmen/Ausgaben)
   - Felder: Datum, Betrag, Typ, Konto, Kategorie, Notiz
2. Wiederkehrende Einträge
   - Regeln: monatlich, jährlich, wöchentlich, 14-tägig, einmalig
3. Fixkosten-Posten (Bills)
   - Fälligkeit + Intervall + Zielkonto

### Phase 2 – Rücklagen (Envelope) & Sparplan
1. Envelope pro Fixkosten-Posten
2. Berechnung:
   - “Bis zum Fälligkeitsdatum muss Betrag X vorhanden sein”
   - dynamische Rücklage basierend auf aktuellem Kontostand
3. Änderungen wirken sofort (neu/ändern/löschen)

### Phase 3 – Forecast & Defizitdatum
1. Simulation Kontostand in die Zukunft
2. Anzeige:
   - Überschuss/Defizit pro Monat/Woche/Jahr
   - erstes Defizit-Datum je Konto

### Phase 4 – Sync & Distribution
1. iCloud Sync (SwiftData + CloudKit) sobald Developer Program aktiv
2. Tests mit echtem iPhone + Mac
3. App-Store-Vorbereitung (Privacy, Screenshots, Review)

### Phase 5 – Import / Bankanbindung (später)
1. CSV-Import (schnell, pragmatisch)
2. Open-Banking via Aggregator (Tink/Nordigen/etc.) prüfen
3. Sicherheitsmodell & Tokens
