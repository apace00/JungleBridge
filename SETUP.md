# Flappy Olan - Setup & Installation Guide

A fun Flappy Bird-style game themed around Olan College of Engineering!

## Game Features

- **Character**: The Olan College logo (blue circle with "O")
- **Obstacles**: Four themed obstacles representing engineering challenges:
  - 📉 Bad Grades (Red)
  - 😢 Sadness (Blue)
  - 🔧 Engineering (Green)
  - ⚠️ Woes (Yellow)
- **Gameplay**: Tap to make Olan flap between obstacles, avoid crashes, and score points

## System Requirements

- **macOS** with Xcode 14.0 or later
- **iOS Device** running iOS 13.0 or later (or iOS Simulator)
- Apple Developer Account (for device installation)

## Installation Steps

### Option 1: Build & Run on Simulator (Easiest)

1. **Open the Project in Xcode**:
   ```bash
   open FlappyOlan.xcodeproj
   ```

2. **Select an iOS Simulator**:
   - In Xcode, click the scheme dropdown (top left)
   - Select a simulator (e.g., "iPhone 15 Pro")

3. **Build & Run**:
   - Press `Cmd + R` or click the "Play" button
   - The app will build and launch in the simulator

### Option 2: Build for Physical Device

1. **Connect Your iPhone/iPad** via USB

2. **Configure Signing**:
   - In Xcode, select the project in the left sidebar
   - Select the "FlappyOlan" target
   - Go to "Signing & Capabilities"
   - Select your Apple Team for signing
   - Change Bundle Identifier to something unique if needed

3. **Select Your Device**:
   - In Xcode, click the scheme dropdown
   - Select your connected device

4. **Build & Run**:
   - Press `Cmd + R` or click the "Play" button
   - The app will be installed and launched on your device

### Option 3: Using Command Line

```bash
# Build the app
xcodebuild -project FlappyOlan.xcodeproj -scheme FlappyOlan -configuration Release

# For simulator
xcodebuild -project FlappyOlan.xcodeproj -scheme FlappyOlan -configuration Release -sdk iphonesimulator

# For device (requires provisioning profile setup)
xcodebuild -project FlappyOlan.xcodeproj -scheme FlappyOlan -configuration Release -sdk iphoneos
```

## How to Play

1. **Start**: Tap anywhere on screen to begin
2. **Flap**: Tap to make Olan flap up
3. **Avoid**: Navigate between obstacles without hitting them
4. **Score**: Get points for successfully passing through gaps
5. **Game Over**: If you hit an obstacle or go out of bounds, the game ends
6. **Restart**: Tap the screen again to play again

## Game Mechanics

- **Gravity**: Olan falls continuously (typical Flappy Bird physics)
- **Flap Power**: Each tap gives consistent upward momentum
- **Gap Size**: 140 points between top and bottom obstacles
- **Speed**: Obstacles move from right to left
- **Scoring**: +1 point for each gap passed

## Troubleshooting

### "Could not find any available simulators"
- Make sure Xcode is fully installed with iOS SDK
- Try restarting Xcode

### "Signing error"
- Go to Xcode Preferences → Accounts → Add Apple ID
- Or select "Automatic" under Team

### App crashes on launch
- Check Console (Cmd + Shift + C) for error messages
- Ensure iOS deployment target is 13.0 or higher

## Project Structure

```
FlappyOlan/
├── FlappyOlan.xcodeproj/    # Xcode project configuration
├── FlappyOlan/               # App resources
│   └── Info.plist
└── Sources/                  # Swift source files
    ├── AppDelegate.swift
    ├── SceneDelegate.swift
    ├── GameViewController.swift
    └── GameScene.swift       # Main game logic (SpriteKit)
```

## Game Development Notes

The game is built using **SpriteKit**, Apple's 2D game framework:
- **GameScene.swift**: Contains all game logic, physics, and collision detection
- **GameViewController.swift**: Manages the game view presentation
- **AppDelegate/SceneDelegate**: Handle app lifecycle

To modify the game:
- Edit `GameScene.swift` for game mechanics
- Adjust constants like `gravity`, `flapPower`, `pipeGap` in GameScene
- Change colors and obstacle names in the `obstacleColors` and `obstacleNames` arrays

## Have Fun! 🎮

Navigate Olan through the challenges of engineering college and rack up that high score!
