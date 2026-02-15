# Customer Support Triage Dashboard

**Live Demo:** https://support-triage-dashboard.web.app  
**GitHub Repo:** *https://github.com/saisubash1013/support-triage-dashboard*

---

## Overview

A lightweight Customer Support Triage Dashboard built with Flutter Web to help support teams quickly identify and prioritise customer issues.

Messages are automatically categorised, prioritised, and displayed in a clear, responsive dashboard.

---

## Features

- Automatic categorisation:
  - Bug
  - Billing
  - Feature Request
  - General

- Automatic priority assignment:
  - High
  - Medium
  - Low

- Dashboard summary showing counts by category and priority

- Filtering support:
  - Category filter
  - Priority filter
  - Search by customer or message
  - Hide resolved
  - Clear filters

- Resolve and reopen messages

- Automatic sorting:
  - High → Medium → Low priority
  - Newest first within same priority

- Fully responsive design (Desktop and Mobile)

---

## Architecture

Feature-based structure:

  - features/triage/
  - data/
  - domain/
  - logic/
  - ui/

Uses Flutter's built-in ChangeNotifier for state management.

---

## Run Locally

  - flutter pub get
  - flutter run -d chrome


---

## Author

Subash G  
Flutter Developer  
London, UK

