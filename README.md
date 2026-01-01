# 🕵️ The Financial Detective

**The Financial Detective** es una aplicación de auditoría visual de gastos desarrollada en Flutter. A diferencia de las aplicaciones de contabilidad tradicionales, esta app utiliza la potencia de **Google Gemini 2.0 Flash** para analizar el contexto real de una compra mediante la cámara y emitir un juicio de valor financiero en tiempo real.



## 🚀 La Idea
El usuario no anota el gasto; lo "interroga". Al tomar una foto de un producto o un ticket, la IA extrae el precio y lo compara con un presupuesto establecido por el usuario. Si el gasto es excesivo, la app activa el **Modo de Ahorro Extremo**.

## ✨ Características Principales
* **Análisis Multimodal:** Integración directa con la API de Gemini para reconocimiento de imágenes y extracción de datos JSON.
* **Arquitectura MVVM:** Separación clara de responsabilidades entre Modelos, Servicios, ViewModels (Provider) y Widgets.
* **Modo Ahorro Extremo:** Alerta táctil (vibración) y diálogos de interrupción cuando un gasto supera el presupuesto.
* **Historial Inteligente:** Registro visual de los gastos analizados con indicadores de color según el presupuesto.
* **UI Detective Style:** Interfaz oscura y minimalista optimizada para la toma de decisiones rápida.

## 🛠️ Stack Tecnológico
* **Lenguaje:** Dart / Flutter
* **Gestión de Estado:** [Provider](https://pub.dev/packages/provider)
* **IA:** Google Gemini 2.0 Flash (v1 API)
* **Cámara:** Image Picker
* **Utilidades:** Vibration, Flutter Dotenv, HTTP.

## 📁 Estructura del Proyecto
```text
lib/
├── models/         # Clase Gasto (Serialización JSON)
├── services/       # Cliente de red para Gemini API
├── utils/          # Lógica de vibración y helpers
├── viewmodels/     # DetectiveProvider (Lógica de negocio)
├── views/          
│   ├── widgets/    # Componentes visuales desacoplados
│   └── home_screen.dart # Pantalla principal
└── main.dart       # Punto de entrada y configuración de Provider
```
---

### Recordatorio Final para tu Código:
Para el modelo, recuerda que en tu `lib/services/gemini_service.dart` (o donde instancies el modelo), el string debe ser exactamente el que Google espera:

```dart
// Asegúrate de que este String sea el que activaste en el Panel de Build. 
// En mi caso es este :
final model = 'gemini-2.0-flash';