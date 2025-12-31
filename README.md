# flutter_assignment_neodocs

# Flutter Score Range Indicator

## Overview
This project implements a dynamic score range indicator using Flutter and Riverpod.
Ranges, colors, and limits are fetched from an API and rendered dynamically.

## Features
- Clean architecture (data / domain / presentation)
- Riverpod state management
- Dynamic range indicator using CustomPainter
- API-driven validation and UI
- Optimized rebuilds using provider selection
- Error handling and retry support

## Architecture
- Data layer: API service, models
- Domain layer: business logic
- Presentation layer: UI + Riverpod providers

## How to run
1. flutter pub get
2. flutter run

## Notes
- All widgets follow SRP
- Each file kept under ~100 lines
