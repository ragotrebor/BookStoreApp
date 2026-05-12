# BookStoreApp 📚

## 1. Configuración y ejecución

### Requisitos previos
- **Xcode 15.0+**
- **CocoaPods**
- **Ruby** (gestionado vía Bundler para asegurar versiones de Fastlane)

### Instalación
Desde la raíz del proyecto, ejecuta:

```bash
# 1. Instalar dependencias de Ruby y Fastlane
bundle install

# 2. Instalar dependencias de iOS (CocoaPods)
pod install

# 3. Abrir el espacio de trabajo de Xcode
open BookStoreApp.xcworkspace
```

### Automatización con Fastlane (build)

```bash
bundle exec fastlane build
```

## 2. Documentación de arquitectura

### Estructura de capas (Clean Architecture)

| Capa | Responsabilidad | Implementación |
|------|-----------------|----------------|
| Presentation | Gestión de UI y estados reactivos. | SwiftUI, ViewModels, `@Published`. |
| Domain | Lógica de negocio pura y contratos. | Entities (`Book`), UseCases. |
| Data | Orquestación de datos y persistencia. | Repositories, DTOs, Mappers, UserDefaults. |
| Networking | Cliente HTTP modularizado. | XCFramework (`BookStoreNetworking`). |

### Decisiones de diseño y patrones
- **MVVM**: Utilizado para manejar el estado de la vista de forma reactiva. Cada ViewModel gestiona estados de loading, error, empty y success para dar feedback constante al usuario.
- **Dependency Inversion (DIP)**: Es el pilar de Clean Architecture que permite el desacoplamiento entre capas. Los módulos de alto nivel (Domain/Data) no dependen de detalles de bajo nivel (Networking), sino de abstracciones. Ejemplo: BookRepository depende de un protocolo, permitiendo que la implementación real de red sea intercambiable o testeable mediante mocks.
- **Mappers**: Se utilizan para transformar los DTOs (objetos de red) en Entities (objetos de dominio).
- **Modularización (XCFramework)**: La capa de networking ha sido encapsulada en un XCFramework independiente llamado `BookStoreNetworking`.
- **Persistencia**: Implementación de persistencia local mediante `UserDefaults`, por simplicidad y alcance del proyecto.

## 3. Mejoras

- **Persistencia**: Para catálogos más extensos, se recomienda migrar a SwiftData o Core Data para optimizar las consultas.
- **UI/UX**: Implementación de skeletons para una carga visual más pulida, posibles mejoras en la interacción del flujo de compras y mensajes de error. Se priorizó la arquitectura y la resolución de la lógica de negocio.