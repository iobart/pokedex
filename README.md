# Pokedex66

Una aplicación de Pokédex desarrollada en Flutter que permite explorar, buscar y gestionar Pokémon favoritos de todas las generaciones.

## 🚀 Tecnologías Utilizadas

### Framework Principal
- **Flutter** - Framework UI multiplataforma
- **Dart** - Lenguaje de programación

### Gestión de Estado
- **Riverpod** (`flutter_riverpod` v2.3.6) - Gestión de estado reactiva y testable
- **Riverpod Generator** - Code generation para providers

### Networking
- **Dio** (v5.2.1) - Cliente HTTP para consumo de APIs
- **PokéAPI** - API REST pública de Pokémon (https://pokeapi.co/)

### Generación de Código
- **Freezed** - Código inmutable y union types
- **JSON Serializable** - Serialización/deserialización de JSON
- **Build Runner** - Generador de código

### Almacenamiento Local
- **Shared Preferences** - Persistencia de datos locales (preferencias de usuario)

### Internacionalización
- **flutter_localizations** - Soporte de localización de Flutter
- **intl** - Utilidades de internacionalización

### Testing
- **Mocktail** - Mocking para tests unitarios

### UI/UX
- **Material Design** - Sistema de diseño de Google
- **Cupertino Icons** - Iconos estilo iOS

---

## 📋 Instrucciones para Ejecutar el Proyecto

### Requisitos Previos

1. **Flutter SDK** (versión 3.7.0 o superior)
   ```bash
   flutter --version
   ```

2. **Git** para clonar el repositorio

3. **Editor/IDE** recomendado:
   - Android Studio
   - VS Code con extensión Flutter/Dart

### Pasos de Instalación

1. **Clonar el repositorio**
   ```bash
   git clone <url-del-repositorio>
   cd pokedex66
   ```

2. **Instalar dependencias**
   ```bash
   flutter pub get
   ```

3. **Generar código (si es necesario)**
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Ejecutar la aplicación**
   
   Para dispositivo/emulador Android:
   ```bash
   flutter run
   ```
   
   Para iOS (requiere macOS):
   ```bash
   flutter run -d ios
   ```

5. **Verificar dispositivos disponibles**
   ```bash
   flutter devices
   ```

### Comandos Útiles

```bash
# Limpiar proyecto
flutter clean

# Analizar código
flutter analyze

# Ejecutar tests
flutter test

# Build de release
flutter build apk --release  # Android
flutter build ios --release  # iOS
```

---

## 🏗️ Arquitectura del Proyecto

La aplicación sigue una arquitectura **híbrida** que combina elementos de **Clean Architecture** con un enfoque **feature-based** para una mejor organización y escalabilidad.

### Estructura de Carpetas

```
lib/
├── main.dart                    # Punto de entrada de la aplicación
├── core/                        # Núcleo de la aplicación (compartido)
│   ├── constants/               # Constantes centralizadas
│   │   ├── app_config.dart      # Configuración y AssetKey
│   │   ├── app_colors.dart      # Paleta de colores
│   │   └── app_texts.dart       # Textos de la UI
│   ├── router/                  # Navegación centralizada
│   │   └── app_router.dart      # Rutas de la aplicación
│   ├── utils/                   # Utilidades y helpers
│   │   └── pokemon_types.dart   # Tipos de Pokémon
│   ├── theme/                   # Temas de la aplicación
│   │   └── pokedex_theme.dart   # Configuración de MaterialTheme
│   ├── localization/            # Internacionalización
│   │   └── app_localizations.dart
│   └── core.dart                # Barrel export del módulo core
│
├── features/                    # Características por módulo (feature-based)
│   ├── home/                    # Módulo de pantalla principal
│   ├── favorites/               # Módulo de favoritos
│   ├── pokemon_detail/          # Módulo de detalle de Pokémon
│   ├── profile/                 # Módulo de perfil de usuario
│   └── regions/                 # Módulo de regiones
│
├── data/                        # Capa de datos
│   ├── datasources/             # Fuentes de datos (API, local)
│   ├── models/                  # Modelos de datos con Freezed
│   │   ├── pokemon_model.dart
│   │   └── pokemon_detail_model.dart
│   └── repositories/            # Implementación de repositorios
│
├── domain/                      # Capa de dominio (reglas de negocio)
│   └── repositories/            # Interfaces/contratos de repositorios
│
├── presentation/                # Capa de presentación (legacy)
│   ├── pages/                   # Pantallas de la aplicación
│   │   ├── home_page.dart
│   │   ├── favorites_page.dart
│   │   ├── pokemon_detail_page.dart
│   │   ├── regions_page.dart
│   │   ├── profile_page.dart
│   │   ├── splash_page.dart
│   │   ├── onboarding_page.dart
│   │   └── error_page.dart
│   └── providers/               # Providers de Riverpod
│       ├── pokemon_provider.dart
│       └── favorites_provider.dart
│
└── shared/                      # Widgets y componentes compartidos
    └── widgets/
        ├── main_bottom_navigation_bar.dart
        ├── type_badge.dart
        ├── skeleton_loader.dart
        └── pokedex_card.dart

assets/                          # Recursos estáticos (imágenes, etc.)
```

### Capas de la Arquitectura

#### 1. **Core (Núcleo)**
Contiene funcionalidades transversales utilizadas en toda la aplicación:
- Constantes centralizadas (colores, textos, configuración)
- Sistema de navegación
- Tema de la aplicación
- Internacionalización
- **AssetKey**: Sistema centralizado para manejo de assets

#### 2. **Data (Datos)**
Responsable de la gestión de datos:
- **Models**: Modelos inmutables generados con Freezed
- **DataSources**: Conexión con APIs externas (PokéAPI) y almacenamiento local
- **Repositories**: Implementación concreta de los repositorios

#### 3. **Domain (Dominio)**
Contiene la lógica de negocio pura:
- Interfaces de repositorios
- Entidades de dominio
- Casos de uso (en evolución)

#### 4. **Presentation (Presentación)**
Gestiona la interfaz de usuario:
- **Pages**: Pantallas completas de la aplicación
- **Providers**: Estado UI con Riverpod
- **Widgets**: Componentes reutilizables

#### 5. **Features (Características)**
Organización vertical por funcionalidad:
- Cada feature contiene su propia lógica específica
- Facilita el mantenimiento y testing
- Permite desarrollo paralelo de características

### Flujo de Datos

```
UI (Pages/Widgets)
    ↓
Providers (Riverpod)
    ↓
Repositories (Data Layer)
    ↓
DataSources (API/Local)
    ↓
External Services (PokéAPI)
```

### Gestión de Estado con Riverpod

La aplicación utiliza **Riverpod** para:
- Estado global de favoritos
- Caché de datos de Pokémon
- Estado de carga y errores
- Inyección de dependencias

### Patrón de Navegación

- **Navigator 2.0** con GlobalKey para navegación imperativa controlada
- BottomNavigationBar para navegación entre módulos principales
- Rutas definidas centralmente en `app_router.dart`

---

## 🎯 Características Principales

- ✅ Listado de Pokémon con scroll infinito
- ✅ Búsqueda y filtrado por tipo
- ✅ Sistema de favoritos con persistencia local
- ✅ Detalle completo de cada Pokémon
- ✅ Soporte multi-idioma (ES/EN)
- ✅ Onboarding inicial
- ✅ Manejo de estados de carga y error
- ✅ Diseño responsive y adaptable

---

## 📸 Capturas

La aplicación incluye:
- Pantalla de splash con animación
- Onboarding de bienvenida
- Home con búsqueda y filtros
- Detalle de Pokémon
- Gestión de favoritos
- Navegación por bottom bar

---

## 🔧 Configuración de Assets

Los assets están centralizados mediante `AssetKey` en `lib/core/constants/app_config.dart`:

```dart
// Uso recomendado
Image.asset(AssetKey.loaderImage)

// En lugar de
Image.asset('assets/Loader.png')
```

### Assets Disponibles

| AssetKey | Archivo | Descripción |
|----------|---------|-------------|
| `AssetKey.loaderImage` | Loader.png | Animación de carga |
| `AssetKey.pescadoImage` | pescado.png | Estado vacío/error |
| `AssetKey.pelucheImage` | peluche.png | Placeholder regiones |
| `AssetKey.fireImage` | fire.png | Tipo fuego |
| `AssetKey.plantaImage` | planta.png | Tipo planta |
| `AssetKey.poisonImage` | posion.png | Tipo veneno |
| `AssetKey.onboarding1Image` | onboarn1.png | Onboarding 1 |
| `AssetKey.onboarding2Image` | onboar2.png | Onboarding 2 |

---

## 📄 Licencia

Este proyecto es de carácter educativo.

---

## 👨‍💻 Desarrollo

Para contribuir o modificar el proyecto:

1. Seguir las convenciones de código de Flutter/Dart
2. Mantener la estructura de carpetas establecida
3. Usar `AssetKey` para todos los assets
4. Crear providers para nuevo estado compartido
5. Escribir tests para nueva funcionalidad
