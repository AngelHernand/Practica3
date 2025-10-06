# flutter_application_1

A new Flutter project.

## Getting Started

# Aplicación de Cámara y Micrófono para Android

Una aplicación completa de Flutter que combina funcionalidades avanzadas de cámara y grabación de audio con una galería integrada y sistema de gestión de archivos.

## 🚀 Características Principales

### 📸 Captura de Fotos
- **Previsualización en tiempo real** con interfaz intuitiva
- **Control de flash** (automático, encendido, apagado)
- **Temporizador** configurable (3, 5, 10 segundos)
- **Cambio entre cámaras** frontal y trasera
- **Filtros en tiempo real**:
  - Escala de grises
  - Sepia
  - Ajuste de brillo
  - Ajuste de contraste
- **Control de zoom** con gestos
- **Enfoque automático** al tocar la pantalla
- **Feedback háptico** en la captura

### 🎤 Grabación de Audio
- **Grabación de alta calidad** con formato AAC
- **Visualización del nivel de audio** en tiempo real
- **Controles completos**: iniciar, pausar, reanudar, detener
- **Temporizador configurable** con límites personalizables
- **Selección de calidad** de audio (baja, media, alta)
- **Visualización de formas de onda** durante la grabación

### 🖼️ Galería Integrada
- **Visualizador de imágenes** con zoom y gestos
- **Vista en cuadrícula** responsiva para fotos
- **Lista organizada** de grabaciones de audio
- **Selección múltiple** para operaciones en lote
- **Información EXIF** detallada
- **Funciones de compartir** y eliminación

### 🎵 Reproductor de Audio
- **Controles de reproducción** completos
- **Barra de progreso** interactiva
- **Visualización de formas de onda**
- **Control de velocidad** de reproducción (0.5x - 2.0x)
- **Navegación rápida** (adelantar/retroceder 15 segundos)
- **Información detallada** del archivo

### 🎨 Interfaz de Usuario
- **Temas duales**: Guinda y Azul
- **Modo claro/oscuro** adaptativo
- **Diseño Material 3** moderno
- **Animaciones fluidas** y transiciones
- **Feedback visual, sonoro y háptico**
- **Controles accesibles** y intuitivos

### 💾 Gestión de Archivos
- **Almacenamiento organizado** con MediaStore API
- **Metadatos completos** (fecha, ubicación, configuración)
- **Sistema de etiquetas** para organización
- **Búsqueda y filtrado** avanzado
- **Operaciones en lote** (eliminar, compartir)

## 🛠️ Instalación y Configuración

### Prerrequisitos
- Flutter SDK (>=3.9.2)
- Android Studio o VS Code
- Dispositivo Android o emulador

### Pasos de instalación

1. **Clonar el repositorio**
```bash
git clone <repository-url>
cd flutter_application_1
```

2. **Instalar dependencias**
```bash
flutter pub get
```

3. **Configurar permisos**
Los permisos ya están configurados en `android/app/src/main/AndroidManifest.xml`:
- Cámara
- Micrófono
- Almacenamiento
- Vibración
- Internet (para compartir)

4. **Ejecutar la aplicación**
```bash
flutter run
```

## 📱 Estructura del Proyecto

```
lib/
├── main.dart                 # Punto de entrada de la aplicación
├── models/                   # Modelos de datos
│   ├── photo_model.dart
│   └── audio_model.dart
├── providers/                # Gestión de estado
│   └── app_state.dart
├── screens/                  # Pantallas principales
│   ├── home_screen.dart
│   ├── camera_screen.dart
│   ├── audio_screen.dart
│   ├── gallery_screen.dart
│   └── settings_screen.dart
├── services/                 # Servicios de negocio
│   ├── camera_service.dart
│   └── audio_service.dart
├── themes/                   # Configuración de temas
│   └── app_themes.dart
└── widgets/                  # Widgets reutilizables
    ├── camera_controls.dart
    ├── camera_preview_widget.dart
    ├── image_viewer.dart
    └── audio_player_widget.dart
```

## 🔧 Dependencias Principales

- **camera**: Acceso a la cámara del dispositivo
- **record**: Grabación de audio
- **audioplayers**: Reproducción de audio
- **audio_waveforms**: Visualización de formas de onda
- **permission_handler**: Gestión de permisos
- **provider**: Gestión de estado
- **photo_view**: Visualización avanzada de imágenes
- **flutter_staggered_grid_view**: Cuadrículas personalizadas
- **share_plus**: Funcionalidad de compartir
- **vibration**: Feedback háptico

## 🎯 Funcionalidades Técnicas

### Cámara
- Utiliza la librería `camera` para acceso nativo
- Implementa controles personalizados para flash, timer y filtros
- Gestión automática de permisos y errores
- Guardado con metadatos EXIF

### Audio
- Grabación con `record` en formato AAC de alta calidad
- Reproducción con `audioplayers` y controles avanzados
- Visualización de ondas de audio en tiempo real
- Metadatos personalizados para organización

### Almacenamiento
- Archivos organizados en directorios específicos
- Integración con MediaStore API de Android
- Caché de miniaturas para rendimiento optimizado
- Base de datos local para metadatos (Room - pendiente)

## 🔮 Funcionalidades Futuras

- [ ] Base de datos Room para metadatos
- [ ] Edición avanzada de imágenes
- [ ] Filtros de audio en tiempo real
- [ ] Sincronización en la nube
- [ ] Reconocimiento de voz
- [ ] Compartir en redes sociales
- [ ] Widget de acceso rápido
- [ ] Modo profesional con controles manuales

## 📄 Licencia

Este proyecto es parte de una práctica académica de desarrollo de aplicaciones Android con Flutter.

## 👥 Contribución

Desarrollado como ejercicio práctico siguiendo las mejores prácticas de Flutter y Android.

---

**Nota**: Esta aplicación está optimizada para Android y requiere permisos de cámara y micrófono para funcionar correctamente.
