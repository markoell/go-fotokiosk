# Feature ###: [Titel des Features]

**Implementiert am:** YYYY-MM-DD  
**Referenz Requirement:** `docs/requirements/[dateiname].md`

## 1. Architektur-Änderungen
[Welche Microservices wurden angefasst oder neu erstellt?]

## 2. API & Event Verträge
### gRPC
* `Service.Method`: Beschreibung (Request -> Response)

### RabbitMQ
* `Exchange / Queue / Routing Key`: Struktur des JSON/Protobuf Payloads.

## 3. Datenmodell (SQLite)
* Tabellen hinzugefügt/verändert: [SQL Migration Notes]

## 4. Testabdeckung
- [x] Unit Tests geschrieben für Komponenten X, Y
- [x] gRPC Service gemockt für Frontend
- [x] E2E Flow getestet
- Abdeckung: **100%**