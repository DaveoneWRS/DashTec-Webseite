# Planora - Selbst gehostete Organisationsplattform

> **Eigenentwicklung von DashTec** | Autor: David Schomburg | Lizenz: Privat — DashTec

## Übersicht

**Planora** ist eine modulare, selbst gehostete Organisationsplattform für Unternehmen, Verwaltungen, Bildungseinrichtungen und Teams. Sie bündelt Aufgaben, Termine, Zeiterfassung, IT-Dokumentation, Datenschutz, Checklisten und Mängelmanagement in einem System — als Alternative zu Microsoft To Do, ohne US-Cloud. Die Daten bleiben vollständig auf dem eigenen Server.

Website: https://planora.mobile | Demo: https://demo.planora.mobile

---

## Technische Basis

| Komponente | Technologie |
|------------|-------------|
| **Backend** | Laravel 12 (PHP 8.4) |
| **Frontend** | Blade, Livewire, FullCalendar.js |
| **Datenbank** | SQLite (Default), MySQL oder PostgreSQL |
| **Auth** | Laravel Sanctum (Token + Session) |
| **Mobile** | Native Android-App mit Offline-Modus |
| **Push** | ntfy (wahlweise selbst gehostet) |

---

## Hauptmodule & Funktionen

### 📁 Projekte & Aufgaben
- Listen mit Farben und Icons, Prioritäten (1-4), Labels, Unteraufgaben.
- Wiederkehrende Aufgaben, beruflich und privat getrennt.

### 📅 Kalender & Buchung
- Wochen- und Monatsansicht, iCal-Abos und CalDAV.
- Öffentliche Buchungsseiten, über die andere Termine buchen können.

### ⏰ Zeiterfassung
- Kommen und Gehen per Klick, Soll/Ist pro Tag, Woche und Monat.
- Stundenkonto und Urlaubsverwaltung.

### 🗂️ IT-Dokumentation
- Geräte, Netze und IP-Adressen, Dienste, Software, Verträge, Zertifikate.
- Gastzugänge, Notfallhandbuch und Logbuch.

### 🛡️ Datenschutz (DSGVO)
- Verarbeitungsverzeichnis, technische und organisatorische Maßnahmen (TOM).
- Dokumentation von Datenpannen — druckfertig.

### ✅ Checklisten & Mängelmanagement
- Prüf- und Kontrollchecklisten mit Rhythmus, Fotos und PDF-Prüfprotokoll.
- Schäden mit Fotos erfassen, Reparaturaufträge an Fremdfirmen vergeben.

### 🚪 Digitale Türschilder
- Raumanzeigen mit Vorlagen, zeitgesteuerter Planung und Online-Status der Displays.

### 🔔 Push-Erinnerungen
- Fällige Aufgaben, Termine und Notiz-ToDos als Push aufs Handy (ntfy).

### 🔐 Sicherheit & Verwaltung
- Rollen mit fein steuerbaren Modulfreigaben, Policy-basiert auf dem Server durchgesetzt.
- CSRF-Schutz, Rate-Limiting, CORS-Whitelist, verschlüsselt gespeicherte Zugangsdaten.
- Widerrufbare API-Tokens, Backup & Export aus den Einstellungen.

### 🌐 REST API
- Vollständige API (v1) mit Sanctum Token-Auth für Projekte, Aufgaben, Labels und Termine.

### 🏢 Mandantenbetrieb
- Eine Installation bedient mehrere Kunden — jeder mit eigener Datenbank unter eigener Subdomain.

---

## Systemanforderungen

- **Server**: Linux (empfohlen), Apache/Nginx
- **Sprachen/Tools**: PHP >= 8.4, Composer, Node.js & NPM
- **Datenbank**: SQLite, MySQL oder PostgreSQL

---

## Entwicklung & Support

**Entwickelt von:** DashTec - David Schomburg
**Kontakt:** info@dashtec.de
**Website:** https://planora.mobile

---

*Planora - Ihre ganze Organisation. Auf Ihrem Server.*
