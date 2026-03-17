# Budget App – Architektur

## Leitprinzipien
- Offline-first: App muss ohne Internet funktionieren.
- Daten gehören dem Nutzer: keine Pflicht-Cloud, keine externen Tracker.
- Rechenlogik ist deterministisch: Sparplan/Forecast wird berechnet, nicht “hart gespeichert”.
- iCloud Sync ist ein später aktivierbarer Schalter (wenn Developer Program aktiv ist).

## Targets
- iOS Target: Budget App
- macOS Target: Budget App macOS

## Persistenz
- SwiftData als lokale Datenbank.
- Später: SwiftData Sync via CloudKit (iCloud private database).

## Kern-Modelle (stabil halten)
### Account
- name
- openingBalance
- createdAt

### Transaction (geplant)
- type: income | expense
- date
- amount
- account
- category (optional)
- note (optional)
- recurringRule (optional)

### RecurringRule (geplant)
- interval (Int)
- unit (day/week/month/year)
- startDate
- endDate optional

### Bill (Fixkosten) (geplant)
- name / payee
- amount
- dueDate / nextDueDate
- recurrence (optional)
- account

### Envelope (Rücklage) (geplant)
- bill
- account
- targetAmount
- targetDate
- computedContribution (monatlich/periodisch)
- computedGap (wie viel fehlt aktuell)

## Berechnungs-Engine (Forecast)
Eingaben:
- Kontostände (openingBalance + bisherige Transaktionen)
- geplante Transaktionen (inkl. Wiederholungen)
- Bills + Envelope-Regeln

Ausgaben:
- Kontostand über Zeit (Zeitachse)
- Überschuss/Defizit pro Woche/Monat/Jahr
- erstes Defizit-Datum je Konto

## Sync-Strategie
- Phase 1–3: lokale Daten, Fokus auf saubere Modelle.
- Phase 4: iCloud aktivieren, CloudKit-Container für beide Targets identisch.
- Bei Schemaänderungen: Migration bewusst planen, frühe Testdaten.

## Bankdaten (später)
- Zuerst CSV-Import (CAMT/CSV/MT940 je nach Bank).
- Danach optional Open-Banking Aggregator.
- Kein Screen-Scraping von Bank-Logins.
