# Scholar 2.0 - Schulverwaltungssoftware

> **Eigenentwicklung von DashTec** | Autor: David Schomburg | Lizenz: Proprietär

## Übersicht

**Scholar** ist eine umfassende, webbasierte Schulverwaltungslösung, die speziell für die Anforderungen moderner Bildungseinrichtungen entwickelt wurde. Die Software bietet eine zentrale Plattform zur Verwaltung aller schulischen Prozesse – von der Schülerverwaltung über die Bibliotheksverwaltung bis hin zur Lernmittelverwaltung.

---

## Technische Basis

| Komponente | Technologie |
|------------|-------------|
| **Backend** | PHP 7+ mit Slim Framework 3 |
| **Template Engine** | Twig |
| **Datenbank** | MySQL (via MeekroDB) |
| **PDF-Generierung** | TCPDF + FPDI |
| **E-Mail** | SwiftMailer |
| **Suche** | Elasticsearch 8 |
| **Microsoft Integration** | Microsoft Graph API |
| **Architektur** | MVC (Model-View-Controller) |

---

## Hauptmodule & Funktionen

### 🎓 Schülerverwaltung
- Umfassende Schülerprofile mit Fotos
- Klassenzuordnung und -verwaltung
- Schnellsuche nach Schülern (Typeahead)
- Schüler-Barcode-System
- Import/Export von Schülerdaten (CSV)
- Inaktive Schüler-Verwaltung

### 📚 Bibliotheksverwaltung (BIB)
- **Ausleihe & Rückgabe** mit Barcode-Scanner
- Titel- und Exemplarverwaltung
- Recherche-System
- Schlagwort-, Medienart- und Systematik-Verwaltung
- Verlagsverwaltung
- Inventur-Modul
- Reservierungssystem
- Leser-Bemerkungen
- Statistiken

### 📖 Lernmittelverwaltung (Schulbuchausleihe)
- Schulbuchlisten nach Klassen
- Bestandsverwaltung (Bücher)
- Teilnehmerverwaltung (mit/ohne Zahlung)
- Selbstversorger-Tracking
- Bestellungen (Arbeitshefte)
- Rechnungserstellung und -suche
- Konto-Buchungen
- Scanner für Inventur und Schüler-Ausleihe
- **Digitale Lernmittel**: Teilnehmer, Fächer, Bedarfslisten

### 🏫 AG- & Lernangebot-Verwaltung
- Übersicht aller AGs und Lernangebote
- Hinzufügen, Bearbeiten, Löschen von AGs
- Massenzuweisung von Schülern zu AGs
- Individuelle Schülerzuweisung
- Schülerlisten pro AG
- Druckfunktionen
- Umfangreiche Statistiken

### 📅 Stundenplan & Vertretungsplan
- Integration mit WebUntis
- Vertretungsplan-Anzeige
- Krankmeldungen
- Hinweise für Vertretungsplan
- Hinweise für Lehrerzimmer

### 👨‍👩‍👧 Elternportal
- Elternzugänge verwalten
- Abwesenheitsmeldungen
- Freischaltungsverwaltung
- Schüler ohne Elternportal-Zugang

### 🗄️ Schließfachverwaltung (Locker)
- Schließfach-Vermietung
- Mieterübersicht
- Rechnungsverwaltung
- Kassenbuch/Journal

### 📦 Lagerverwaltung (Storage)
- Objektverwaltung
- Ausleihe-System mit Scanner
- MagicCard-Integration
- Lieferantenverwaltung

### 🎒 Ganztagsschule (GT)
- GT-Monitor für Anwesenheit
- Abmeldungen und Entschuldigungen
- GT-Teilnehmerlisten

### 📊 Notenverwaltung (Grade)
- Notenübersicht
- Zwischennoteneingabe
- Zeugniserstellung
- ILE (Individuelle Lernentwicklung)

### ⚙️ Administration
- Benutzerverwaltung mit Rechtesystem
- Microsoft 365 Office-Abgleich
- Systemnachrichten
- CSV-Import
- Wartungsarbeiten / Cronjobs
- Datenbank-Wartung

### 🔐 Sicherheit
- Authentifizierungs-Middleware
- Browser-Schutz
- Berechtigungssystem (granulare Rechte)
- Session-Management

---

## Zusätzliche Features

- **Progressive Web App (PWA)** Support
- **REST API** für externe Integrationen
- **QR-Code** Generierung und Erkennung
- **Barcode** Generierung
- **PDF-Templates** für Dokumente
- **Mehrsprachigkeit** (i18n via Symfony Translation)
- **Logging** (Monolog)
- **Automatische Benachrichtigungen** (JoliNotif)

---

## Berechtigungssystem

Das System verfügt über ein **feingranulares Rechtesystem** mit verschiedenen Benutzergruppen:
- `root_permission` - Vollzugriff
- `admin_permission` - Administrative Rechte
- Individuelle Rechte pro Modul (z.B. `ag_view`, `students_grade`, `lirary_rent`, etc.)

---

## Integration

### Microsoft 365
- Microsoft Graph API Integration
- Office-Abgleich für Benutzer
- SharePoint-Anbindung

### WebUntis
- Stundenplan-Integration
- Vertretungsplan-Synchronisation

---

## Einsatzbereiche

Scholar ist ideal für:
- ✅ Werkrealschulen
- ✅ Realschulen
- ✅ Gemeinschaftsschulen
- ✅ Ganztagsschulen
- ✅ Bildungseinrichtungen mit Bibliothek
- ✅ Schulen mit Schulbuchausleihe

---

## Entwicklung & Support

**Entwickelt von:** DashTec - David Schomburg  
**Kontakt:** info@dashtec.de  
**Aktuelle Version:** 2.4.100+

---

*Scholar - Die All-in-One Lösung für moderne Schulverwaltung.*
