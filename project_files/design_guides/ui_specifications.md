# GoStream UI Specifications

## 📐 Layout Structure

Based on the reference design, GoStream will feature:

### Main Studio Layout
```
┌─────────────────────────────────────────────────────────────────┐
│  [Logo] GoStream Studio                    [Profile] [Settings] │
├──────┬──────────────────────────────────────────────┬───────────┤
│      │                                              │           │
│ Nav  │         STREAM CANVAS AREA                   │  Activity │
│ Bar  │         (Main Preview - 16:9)                │  Feed     │
│      │                                              │           │
│ 📹   │  ┌────────────────────────────────────────┐  │  Guests   │
│ 🎬   │  │                                        │  │  ┌─────┐  │
│ 💬   │  │     Live Preview / Scene Editor        │  │  │ 👤  │  │
│ 📚   │  │                                        │  │  └─────┘  │
│ ⚙️   │  │                                        │  │           │
│      │  └────────────────────────────────────────┘  │  Chat     │
│      │                                              │  ┌─────┐  │
│      │  Scene Layers (Glass Cards)                  │  │ 💬  │  │
│      │  ┌────┐ ┌────┐ ┌────┐ ┌────┐                │  └─────┘  │
│      │  │ 🎥 │ │ 🖥️ │ │ 👤 │ │ 🖼️ │                │           │
│      │  └────┘ └────┘ └────┘ └────┘                │           │
├──────┴──────────────────────────────────────────────┴───────────┤
│  [🔴 GO LIVE]  [⏺️ Record]  [⚙️ Settings]  [00:00:00]  [👁️ 0]  │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🎨 Component Specifications

### 1. Navigation Sidebar (Left)
**Style:**
- Width: 240px (collapsed: 64px)
- Background: `rgba(0, 0, 0, 0.4)` with blur
- Border-right: `1px solid rgba(255, 255, 255, 0.1)`

**Items:**
```
📹 Studio       - Main streaming interface
🎬 Content      - Video library & recordings
💬 Chat         - Message center
📚 Playlists    - Organized collections
⚙️ Settings     - Configuration
```

**Hover State:**
- Background: `rgba(139, 92, 246, 0.2)` (purple tint)
- Border-left: `3px solid #8B5CF6`

### 2. Stream Canvas
**Dimensions:**
- Aspect ratio: 16:9 (locked)
- Max width: 1280px
- Centered in viewport

**Features:**
- Grid overlay (toggle)
- Safe zone indicators
- Alignment guides (smart)
- Corner resize handles

**Background:**
- Checkerboard pattern for transparency
- Or solid color picker

### 3. Scene Layer Cards
**Style (inspired by reference):**
```
Card Colors (rotating):
- Orange:  background: linear-gradient(135deg, #F59E0B 0%, #F97316 100%)
- Purple:  background: linear-gradient(135deg, #8B5CF6 0%, #A855F7 100%)
- Green:   background: linear-gradient(135deg, #10B981 0%, #14B8A6 100%)
- Blue:    background: linear-gradient(135deg, #3B82F6 0%, #2563EB 100%)
- Pink:    background: linear-gradient(135deg, #EC4899 0%, #DB2777 100%)
```

**Card Structure:**
```
┌─────────────────────┐
│ 🎥 Camera 1         │ ← Icon + Label
│                     │
│ [Preview Thumbnail] │ ← Small preview
│                     │
│ 👁️ 🔒 🗑️           │ ← Quick actions
└─────────────────────┘
```

**Dimensions:**
- Width: 180px
- Height: 120px
- Border-radius: 12px
- Padding: 12px

### 4. Guest Panel (Right Sidebar)
**Style:**
- Width: 280px
- Background: `rgba(0, 0, 0, 0.3)` with blur
- Scrollable

**Guest Card:**
```
┌──────────────────────────┐
│ ┌────┐                   │
│ │ 👤 │  John Doe         │ ← Avatar + Name
│ └────┘  🎤 🎥           │ ← Mic/Camera status
│                          │
│ ▓▓▓▓▓▓▓░░░ 75%          │ ← Audio level
│                          │
│ [Spotlight] [Remove]     │ ← Actions
└──────────────────────────┘
```

**Host Badge:**
- Gold gradient border
- Crown icon 👑

### 5. Control Bar (Bottom)
**Height:** 72px
**Background:** `rgba(0, 0, 0, 0.5)` with heavy blur

**Primary Button (GO LIVE):**
```css
background: linear-gradient(135deg, #EC4899 0%, #EF4444 100%);
width: 160px;
height: 48px;
border-radius: 24px;
box-shadow: 0 8px 24px rgba(236, 72, 153, 0.4);
font-size: 18px;
font-weight: 700;
```

**When LIVE:**
```css
background: linear-gradient(135deg, #EF4444 0%, #DC2626 100%);
animation: pulse 2s infinite;
```

**Secondary Buttons:**
- Icon + label
- Glass background
- 40px height
- 12px border-radius

### 6. Activity Feed (Right Sidebar - Top)
**Recent Activity Cards:**
```
┌──────────────────────────┐
│ 🟢 Guest joined          │
│ Sarah Smith              │
│ 2 min ago                │
└──────────────────────────┘
```

**Card Types:**
- Green: Guest joined
- Red: Guest left
- Blue: New chat message
- Purple: Scene updated

---

## 🎭 Screen States

### 1. **Idle State** (Not Streaming)
- Canvas shows placeholder: "Design your scene"
- GO LIVE button: Gradient pink/red
- Timer: 00:00:00
- Viewer count: Hidden

### 2. **Live State** (Streaming)
- Canvas shows live preview
- GO LIVE → STOP STREAM (red, pulsing)
- Timer: Counting up
- Viewer count: Visible with live count
- Red "LIVE" badge in top-right

### 3. **Recording State** (Local Recording)
- Record button: Red dot pulsing
- Timer: Recording duration
- File size indicator

### 4. **Rehearsal Mode**
- Yellow border around canvas
- "REHEARSAL" badge
- All features active except actual streaming

---

## 🎨 Glassmorphic Card Variants

### Variant 1: Subtle Glass
```css
background: rgba(255, 255, 255, 0.05);
backdrop-filter: blur(16px);
border: 1px solid rgba(255, 255, 255, 0.1);
```

### Variant 2: Elevated Glass
```css
background: rgba(255, 255, 255, 0.1);
backdrop-filter: blur(24px);
border: 1px solid rgba(255, 255, 255, 0.2);
box-shadow: 0 8px 32px rgba(0, 0, 0, 0.2);
```

### Variant 3: Colored Glass (for scene layers)
```css
background: linear-gradient(135deg, rgba(139, 92, 246, 0.8), rgba(168, 85, 247, 0.8));
backdrop-filter: blur(20px);
border: 1px solid rgba(255, 255, 255, 0.3);
```

---

## 📱 Responsive Breakpoints

```
Large Desktop:   1920px+  - Full UI, all panels visible
Medium Desktop:  1440px   - Collapsible right sidebar
Small Desktop:   1280px   - Compact mode, floating panels
Minimum:         1024px   - Minimum supported resolution
```

---

## ✨ Animation Specifications

### Page Transitions
```dart
Duration: 400ms
Curve: Curves.easeInOutCubic
Effect: Fade + Slide (20px)
```

### Card Hover
```dart
Duration: 200ms
Curve: Curves.easeOut
Transform: translateY(-4px)
Shadow: Increase blur radius by 8px
```

### Button Press
```dart
Duration: 100ms
Curve: Curves.easeIn
Transform: scale(0.96)
```

### Live Indicator Pulse
```dart
Duration: 2000ms
Curve: Curves.easeInOut
Opacity: 1.0 → 0.6 → 1.0
Scale: 1.0 → 1.1 → 1.0
Repeat: Infinite
```

---

## 🎯 Interaction Patterns

### Drag & Drop
- **Source:** Scene layer cards, content library
- **Target:** Stream canvas
- **Feedback:** 
  - Dragged item: 80% opacity
  - Drop zone: Highlight with purple border
  - Cursor: Grabbing hand

### Context Menus
- Right-click on layers
- Options: Duplicate, Delete, Lock, Properties
- Glass background with blur

### Tooltips
- Delay: 500ms
- Background: `rgba(0, 0, 0, 0.9)`
- Border-radius: 6px
- Font-size: 12px
- Arrow pointer

---

## 🔊 Audio Visual Feedback

### Audio Level Meters
```
Height: 4px
Background: rgba(255, 255, 255, 0.1)
Fill: linear-gradient(90deg, #10B981 0%, #F59E0B 70%, #EF4444 100%)
Animation: Real-time update (60fps)
```

### Notification Badges
```
Size: 20px circle
Background: #EF4444
Position: Top-right of icon
Font-size: 11px
Font-weight: 700
```

---

## 🎬 Scene Templates Preview

Templates shown as cards (like reference image):

```
┌─────────────┐  ┌─────────────┐  ┌─────────────┐
│  Interview  │  │   Gaming    │  │  Tutorial   │
│  [Preview]  │  │  [Preview]  │  │  [Preview]  │
│  2 Guests   │  │  Overlay    │  │  Screen +   │
│  Side-by    │  │  Webcam     │  │  Webcam     │
└─────────────┘  └─────────────┘  └─────────────┘
```

Each template card:
- Thumbnail preview
- Template name
- Brief description
- "Use Template" button on hover
