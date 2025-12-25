# GoStream Design System

## 🎯 Vision
GoStream is a next-generation streaming studio that empowers content creators to design, broadcast, and manage professional live streams with collaborative features. The interface embraces transparency, glassmorphism, and cutting-edge design patterns.

---

## 🎨 Design Principles

### 1. **Transparent & Layered**
- Glassmorphic UI elements with blur effects
- Depth through layering and shadows
- See-through panels that don't obstruct content

### 2. **Creator-First**
- Intuitive scene composition
- Drag-and-drop everything
- Real-time preview of changes

### 3. **Collaborative**
- Clear host/guest roles
- Easy guest management
- Live interaction features

### 4. **Professional Yet Accessible**
- Powerful features without complexity
- Contextual help and guidance
- Smart defaults

---

## 🌈 Color Palette

### Primary Colors
```
Accent Purple:     #8B5CF6  (Vibrant, modern)
Accent Blue:       #3B82F6  (Trust, professional)
Accent Pink:       #EC4899  (Energy, creativity)
Success Green:     #10B981  (Live indicators)
Warning Amber:     #F59E0B  (Alerts)
Error Red:         #EF4444  (Critical states)
```

### Neutral Colors (with transparency)
```
Glass White:       rgba(255, 255, 255, 0.1)  - Light mode glass
Glass Dark:        rgba(0, 0, 0, 0.3)        - Dark mode glass
Border Light:      rgba(255, 255, 255, 0.2)  - Subtle borders
Border Dark:       rgba(0, 0, 0, 0.4)        - Defined borders
Text Primary:      rgba(255, 255, 255, 0.95) - High contrast
Text Secondary:    rgba(255, 255, 255, 0.7)  - Medium contrast
Text Tertiary:     rgba(255, 255, 255, 0.5)  - Low contrast
```

### Gradient Overlays
```
Hero Gradient:     linear-gradient(135deg, #8B5CF6 0%, #3B82F6 100%)
Live Gradient:     linear-gradient(135deg, #EC4899 0%, #EF4444 100%)
Glass Gradient:    linear-gradient(135deg, rgba(255,255,255,0.1) 0%, rgba(255,255,255,0.05) 100%)
```

---

## 🔤 Typography

### Font Family
```
Primary:    'Inter' - Modern, clean, excellent readability
Monospace:  'JetBrains Mono' - For technical info, timers, stats
```

### Type Scale
```
Display:    48px / 700 weight - Hero sections
H1:         32px / 700 weight - Page titles
H2:         24px / 600 weight - Section headers
H3:         20px / 600 weight - Card titles
Body:       16px / 400 weight - Main content
Small:      14px / 400 weight - Secondary info
Tiny:       12px / 500 weight - Labels, captions
```

---

## 🧊 Glassmorphism Effects

### Glass Panel (Light)
```css
background: rgba(255, 255, 255, 0.1);
backdrop-filter: blur(20px);
border: 1px solid rgba(255, 255, 255, 0.2);
box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
border-radius: 16px;
```

### Glass Panel (Dark)
```css
background: rgba(0, 0, 0, 0.3);
backdrop-filter: blur(20px);
border: 1px solid rgba(255, 255, 255, 0.1);
box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
border-radius: 16px;
```

### Elevated Glass (Hover/Active)
```css
background: rgba(255, 255, 255, 0.15);
backdrop-filter: blur(24px);
border: 1px solid rgba(255, 255, 255, 0.3);
box-shadow: 0 12px 48px rgba(0, 0, 0, 0.2);
transform: translateY(-2px);
```

---

## 🎭 Key UI Components

### 1. Stream Canvas
- **Purpose**: Main preview area showing the composed scene
- **Style**: Full-bleed, 16:9 aspect ratio locked
- **Features**: Grid overlay, safe zones, alignment guides

### 2. Scene Composer
- **Purpose**: Layer-based scene editor (like Photoshop layers)
- **Style**: Transparent sidebar with draggable layers
- **Features**: 
  - Add sources (camera, screen, images, guests)
  - Transform controls (position, scale, rotate)
  - Opacity and blend modes
  - Lock/hide layers

### 3. Guest Panel
- **Purpose**: Manage participants in the stream
- **Style**: Glass cards with video thumbnails
- **Features**:
  - Host badge
  - Mute/unmute controls
  - Spotlight/remove from scene
  - Audio level meters

### 4. Control Bar
- **Purpose**: Primary streaming controls
- **Style**: Bottom-anchored glass bar
- **Features**:
  - Go Live / Stop Stream (prominent button)
  - Recording toggle
  - Settings
  - Timer/duration
  - Viewer count (when live)

### 5. Chat Interface
- **Purpose**: Real-time interaction during streams
- **Style**: Collapsible glass panel
- **Features**:
  - Message bubbles with user avatars
  - Emoji reactions
  - Moderator controls
  - Pin important messages

### 6. Content Library
- **Purpose**: Manage uploaded assets and recordings
- **Style**: Grid view with glass cards
- **Features**:
  - Thumbnails with metadata
  - Playlists/folders
  - Favorites/starred items
  - Quick preview

---

## 🎬 Core Screens

### 1. **Studio View** (Main Interface)
```
┌─────────────────────────────────────────────────────┐
│  [Logo]              GoStream Studio        [User]  │
├──────────┬──────────────────────────────┬───────────┤
│          │                              │           │
│  Scene   │     STREAM CANVAS            │  Guests   │
│  Layers  │     (16:9 Preview)           │  Panel    │
│          │                              │           │
│  [+Add]  │                              │  [+Invite]│
│          │                              │           │
├──────────┴──────────────────────────────┴───────────┤
│  [🔴 Go Live]  [⚙️]  [💬 Chat]  [00:00:00]  [👁️ 0] │
└─────────────────────────────────────────────────────┘
```

### 2. **Content Manager**
- Grid of uploaded videos/recordings
- Playlist creation and management
- Favorites section
- Search and filters

### 3. **Settings**
- Stream configuration (resolution, bitrate, platform)
- Audio/video device selection
- Hotkeys configuration
- Account settings

---

## ✨ Animations & Interactions

### Micro-interactions
- **Hover**: Subtle lift (2px) + glow
- **Click**: Scale down (0.98) + ripple effect
- **Drag**: Opacity 0.8 + shadow increase
- **Toggle**: Smooth slide with color transition

### Transitions
- **Duration**: 200-300ms for most interactions
- **Easing**: cubic-bezier(0.4, 0.0, 0.2, 1) - Material easing
- **Page transitions**: Fade + slide (400ms)

### Live Indicators
- **Pulsing red dot**: For "LIVE" status
- **Audio meters**: Real-time bars with gradient
- **Loading states**: Shimmer effect on glass

---

## 🎯 Unique Features

### 1. **Transparent Overlay Mode**
- Entire UI can become semi-transparent
- Allows seeing desktop/other apps underneath
- Perfect for monitoring while working

### 2. **Scene Templates**
- Pre-designed layouts (Interview, Gaming, Tutorial, etc.)
- One-click apply
- Customizable and saveable

### 3. **Smart Guest Positioning**
- Auto-arrange guests in grid/sidebar
- Spotlight mode for active speaker
- Picture-in-picture for host

### 4. **Real-time Collaboration**
- Multiple hosts can edit scenes together
- Guest can share screen/camera before going live
- Rehearsal mode for testing

---

## 📱 Responsive Considerations

While primarily desktop, the UI should scale:
- **Large Desktop (1920x1080+)**: Full feature set, expanded panels
- **Medium Desktop (1366x768)**: Collapsible sidebars
- **Small Desktop (1280x720)**: Compact mode, floating panels

---

## 🔐 Status Indicators

```
🔴 LIVE       - Currently streaming
⏺️  RECORDING - Recording locally
⏸️  PAUSED    - Stream paused
🟢 READY      - Ready to go live
🟡 SETUP      - Configuration needed
🔵 REHEARSAL  - Practice mode
```

---

## 🎨 Design Inspiration
- **OBS Studio**: Professional streaming controls
- **Streamyard**: Collaborative streaming
- **Figma**: Layer-based composition
- **Discord**: Modern glass UI
- **macOS Big Sur**: Translucency and depth
