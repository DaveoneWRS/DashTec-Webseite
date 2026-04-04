# ServerWatch - Server- & Website-Monitoring

> **Eigenentwicklung von DashTec** | Autor: David Schomburg | Lizenz: MIT

## Übersicht

**ServerWatch** ist eine moderne, Laravel-basierte Server- und Website-Monitoring-Lösung. Sie ermöglicht die Echtzeit-Überwachung von Diensten und Websites, bietet öffentliche Status-Seiten und ein umfassendes Benachrichtigungssystem. Die Anwendung ist darauf ausgelegt, Ausfälle sofort zu erkennen und transparent zu kommunizieren.

---

## Technische Basis

| Komponente | Technologie |
|------------|-------------|
| **Backend** | Laravel 12 (PHP 8.2+) |
| **Frontend** | Livewire 3, Alpine.js, TailwindCSS |
| **Datenbank** | MySQL 8.0+ / MariaDB 10.3+ |
| **Queue & Cache** | Database / Redis |
| **Deployment** | Bash-Scripts (Auto-Deploy, Rollback) |
| **Architektur** | MVC (Model-View-Controller) |

---

## Hauptmodule & Funktionen

### 🔍 Multi-Protocol Monitoring
- **HTTP/HTTPS Checks**: Überwachung von Webseiten auf Erreichbarkeit und Status-Codes.
- **Ping Checks**: Überprüfung der Netzwerkerreichbarkeit von Servern.
- **Port Checks**: Monitoring spezifischer Dienste auf definierten Ports.
- **SSL-Überwachung**: Automatische Prüfung von SSL-Zertifikaten und Warnung vor Ablauf.

### 📊 Live Dashboard
- **Echtzeit-Überwachung**: Alle Monitore auf einen Blick.
- **Reaktive UI**: Dank Livewire aktualisieren sich Statusanzeigen ohne Neuladen der Seite.
- **Verlaufsanzeige**: Visuelle Darstellung der letzten Checks und Uptime-Historie.

### 🌐 Öffentliche Status-Seiten
- **Transparenz**: Teilen Sie den Status Ihrer Dienste mit Kunden oder der Öffentlichkeit.
- **Token-basiert**: Gruppierung von Monitoren über Tokens für spezifische Status-Seiten.
- **Beispiel**: `https://your-domain.com/status/your-token`

### 🔔 Benachrichtigungssystem
- **E-Mail-Alerts**: Sofortige Benachrichtigung bei Ausfällen (Downtime) und Wiederherstellung (Recovery).
- **Unterstützte Provider**: Mailgun, SendGrid, Amazon SES, SMTP.

### 🚀 Automatisches Deployment
- **Zero-Downtime Deployment**: Updates ohne Service-Unterbrechung.
- **Sicherheit**: SSH-basierte Git-Authentifizierung.
- **Backup & Rollback**: Automatische Backups vor jedem Deployment und einfache Rollback-Funktion bei Fehlern.

### 🔐 Sicherheit & Verwaltung
- **Authentifizierung**: Sicheres Login-System mit Passwort-Reset (Laravel Breeze).
- **Rollen**: Admin-Benutzerverwaltung.
- **Wartung**: Maintenance Mode und automatische Update-Checks.

---

## Systemanforderungen

- **Server**: Linux (empfohlen), Apache/Nginx
- **Sprachen/Tools**: PHP >= 8.2, Composer, Node.js & NPM
- **Datenbank**: MySQL oder MariaDB

---

## Entwicklung & Support

**Entwickelt von:** DashTec - David Schomburg  
**Kontakt:** info@dashtec.de  
**Lizenz:** MIT License

---

*ServerWatch - Zuverlässiges Monitoring für Ihre Infrastruktur.*
