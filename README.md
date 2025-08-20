# RUMBO (Flutter MVP)

Este proyecto es un MVP funcional (Android/iOS) con:
- Test vocacional con barra de progreso.
- Recomendador (ruta técnica/profesional + lista de carreras).
- Catálogo navegable por áreas.
- i18n ES/EN básico.
- Generación y compartir **PDF** del informe (demo).
- Datos locales (assets) para uso offline.

## Requisitos
- Flutter 3.22+ (Dart 3.3+).

## Configuración rápida
```bash
flutter create .
flutter pub get
flutter run
```
> Si ya existe el proyecto, solo copia la carpeta `lib/`, `assets/` y `pubspec.yaml`.

## Funciones clave
- `lib/src/services/recommendation_service.dart`: heurística de recomendación.
- `lib/src/services/pdf_service.dart`: PDF (usa `printing.sharePdf`).
- `assets/data/careers.json`: catálogo demo; reemplazar por ingestión SIES/MiFuturo/datos abiertos.

## Pendientes para producción
- Sincronización automática desde datasets públicos (job al iniciar + caché).
- Indicador de saturación calculado desde estadísticas reales (MiFuturo/SIES).
- Accesibilidad AA/AAA y tests automatizados (golden + unit).
- Persistencia local del perfil/resultado.
