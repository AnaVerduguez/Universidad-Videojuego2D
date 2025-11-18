# Gato Travieso - Videojuego 2D

Un juego 2D tipo plataformas desarrollado con Godot Engine donde controlas un gato que debe recolectar pescados mientras evita ratones.

## 📋 Requisitos

- **Godot Engine**: 4.0 o superior
- **Lenguaje**: GDScript

## 🎮 Descripción del Proyecto

Este es un juego 2D de plataformas que incluye:

- **Jugador controlable** (un gato) con mecánicas de salto y movimiento
- **Enemigos** (ratones) que patrullan el escenario
- **Pescados coleccionables** (24 en total) para ganar el juego
- **Sistema de puntuación** - cada pescado vale 100 puntos
- **Condición de victoria** - recolectar los 24 pescados (2400 puntos)
- **Interfaz de usuario** con puntuación, pausa y menús
- **Pantallas** de menú principal y victoria

## 🚀 Cómo Abrir el Proyecto

### Opción 1: Abrir con Godot (Recomendado)

1. Descarga e instala [Godot 4.0+](https://godotengine.org/)
2. Abre Godot Engine
3. Selecciona **"Import"** o **"Open Project"**
4. Navega a la carpeta del proyecto y selecciona `project.godot`
5. ¡Haz clic en "Play" para jugar!

### Opción 2: Línea de Comandos

```powershell
cd gato-travieso
godot
```

## 🎮 Controles

- **Flecha Izquierda/Derecha** o **A/D**: Moverse
- **Espacio**: Saltar
- **ESC**: Pausar juego
- **Saltar sobre ratones**: Eliminarlos (no da puntos)
- **Recolectar pescados**: +100 puntos cada uno

## 📝 Características de Código

- **Lenguaje**: GDScript (nativo de Godot)
- **Herencia de clases**: Actor → Player/Enemy
- **Signals**: Sistema de eventos para actualizar UI y detectar victoria
- **CharacterBody2D**: Física de plataformas con gravedad y snap al suelo
- **Singletons (Autoload)**: PlayerData para datos globales
- **Animaciones**: AnimationPlayer para efectos visuales de pescados

## 🔧 Scripting

### Archivos principales en GDScript:

- `src/Actors/Actor.gd` - Clase base con física y gravedad
- `src/Actors/Player.gd` - Jugador con input y movimiento
- `src/Actors/Enemy.gd` - IA básica de enemigos con patrullaje
- `src/Autoload/PlayerData.gd` - Gestor de puntuación y señales de victoria
- `src/Objects/Coin.gd` - Pescados coleccionables
- `src/UserInterface/UserInterface.gd` - Gestión de la interfaz y pausa
- `src/UserInterface/*Button.gd` - Botones de menú

## 🎨 Assets

Los assets incluyen:
- Sprites del gato (jugador), ratones (enemigos), pescados (monedas)
- Tileset para construcción de niveles con shader de color
- Fuentes personalizadas (Montserrat ExtraBold)
- Tema de UI personalizado con botones
- Fondo morado degradado

## 🏆 Objetivo del Juego

Recolecta los 24 pescados dispersos por el nivel para ganar. ¡Cuidado con los ratones que patrullan el escenario! Puedes saltar sobre ellos para eliminarlos, pero solo los pescados te dan puntos.
