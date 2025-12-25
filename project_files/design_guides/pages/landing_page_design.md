# Landing Page (Home Dashboard) Design Specification

## 🎯 Purpose

The landing page is the **first screen users see after logging in**. It serves as:
- Welcome hub for new users
- Quick-start dashboard for returning users
- Central navigation to all features
- Inspiration and feature discovery

---

## 🎨 Design Philosophy

**"Inspire, Guide, Launch"**

The page should:
1. **Inspire** - Show beautiful examples and possibilities
2. **Guide** - Provide clear paths to start streaming
3. **Launch** - Make it effortless to begin

---

## 📐 Layout Structure

```
┌──────────────────────────────────────────────────────────────────┐
│  [Logo] GoStream          [Search]           [Profile] [Settings]│
├──────────────────────────────────────────────────────────────────┤
│                                                                  │
│  ┌────────────────────────────────────────────────────────────┐ │
│  │                                                            │ │
│  │           HERO SECTION (Animated)                         │ │
│  │                                                            │ │
│  │     Welcome back, [Name]! 👋                              │ │
│  │     Ready to create something amazing?                    │ │
│  │                                                            │ │
│  │     [🔴 Start Streaming]  [📹 New Recording]             │ │
│  │                                                            │ │
│  └────────────────────────────────────────────────────────────┘ │
│                                                                  │
│  Quick Actions                                                   │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐       │
│  │    📹    │  │    🎬    │  │    📚    │  │    ⚙️    │       │
│  │  Studio  │  │ Content  │  │Templates │  │ Settings │       │
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘       │
│                                                                  │
│  Recent Streams                                      [View All]  │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐         │
│  │  [Thumbnail] │  │  [Thumbnail] │  │  [Thumbnail] │         │
│  │  Stream 1    │  │  Stream 2    │  │  Stream 3    │         │
│  │  2 days ago  │  │  5 days ago  │  │  1 week ago  │         │
│  └──────────────┘  └──────────────┘  └──────────────┘         │
│                                                                  │
│  Scene Templates                                     [View All]  │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐         │
│  │  Interview   │  │   Gaming     │  │  Tutorial    │         │
│  │  [Preview]   │  │  [Preview]   │  │  [Preview]   │         │
│  │  [Use This]  │  │  [Use This]  │  │  [Use This]  │         │
│  └──────────────┘  └──────────────┘  └──────────────┘         │
│                                                                  │
│  Tips & Inspiration                                              │
│  ┌────────────────────────────────────────────────────────────┐ │
│  │  💡 "Try adding a guest to make your stream interactive"  │ │
│  └────────────────────────────────────────────────────────────┘ │
│                                                                  │
└──────────────────────────────────────────────────────────────────┘
```

---

## 🎨 Visual Design

### Hero Section

**Style:**
```css
background: linear-gradient(135deg, 
  rgba(139, 92, 246, 0.15) 0%, 
  rgba(236, 72, 153, 0.15) 100%);
backdrop-filter: blur(30px);
border: 1px solid rgba(255, 255, 255, 0.1);
border-radius: 24px;
padding: 60px;
margin-bottom: 40px;
min-height: 320px;
```

**Content:**
- Large greeting text (32px, 700 weight)
- Motivational subtitle (18px, 400 weight)
- Two prominent action buttons
- Optional: Animated illustration/graphic on the right

**Buttons:**
```css
/* Primary - Start Streaming */
background: linear-gradient(135deg, #EC4899 0%, #EF4444 100%);
width: 200px;
height: 64px;
font-size: 18px;
box-shadow: 0 8px 32px rgba(236, 72, 153, 0.4);

/* Secondary - New Recording */
background: rgba(255, 255, 255, 0.1);
border: 2px solid rgba(255, 255, 255, 0.2);
width: 200px;
height: 64px;
```

### Quick Actions Grid

**Card Style:**
```css
background: rgba(255, 255, 255, 0.05);
backdrop-filter: blur(20px);
border: 1px solid rgba(255, 255, 255, 0.1);
border-radius: 16px;
padding: 32px;
width: 160px;
height: 160px;
text-align: center;

/* Hover */
background: rgba(255, 255, 255, 0.1);
transform: translateY(-4px);
box-shadow: 0 12px 32px rgba(0, 0, 0, 0.2);
```

**Icon Colors:**
- Studio: Purple gradient (#8B5CF6)
- Content: Blue gradient (#3B82F6)
- Templates: Green gradient (#10B981)
- Settings: Orange gradient (#F59E0B)

### Recent Streams Section

**Card Style:**
```css
background: rgba(255, 255, 255, 0.05);
border-radius: 12px;
overflow: hidden;
width: 280px;

/* Thumbnail */
aspect-ratio: 16/9;
background: linear-gradient(135deg, #1E1B4B, #312E81);

/* Hover */
transform: scale(1.02);
box-shadow: 0 8px 24px rgba(0, 0, 0, 0.3);
```

**Metadata:**
- Stream title (16px, 600 weight)
- Date/time (14px, 400 weight, 70% opacity)
- Duration badge
- View count (if applicable)

### Scene Templates Section

**Card Style:**
```css
background: rgba(255, 255, 255, 0.08);
border-radius: 16px;
padding: 20px;
width: 300px;

/* Preview area */
aspect-ratio: 16/9;
background: checkerboard pattern;
border-radius: 12px;
```

**"Use This" Button:**
```css
background: linear-gradient(135deg, #8B5CF6, #A855F7);
width: 100%;
height: 44px;
border-radius: 8px;
margin-top: 16px;
```

### Tips Section

**Card Style:**
```css
background: linear-gradient(135deg, 
  rgba(59, 130, 246, 0.1), 
  rgba(139, 92, 246, 0.1));
border-left: 4px solid #3B82F6;
border-radius: 12px;
padding: 20px 24px;
```

**Rotating Tips:**
- New tip every 5 seconds
- Smooth fade transition
- Actionable advice

---

## ✨ Animations & Transitions

### 1. **Page Load Animation**

```dart
Duration: 1.4 seconds

Sequence:
1. Hero section (0-600ms)
   - Scale: 0.95 → 1.0
   - Opacity: 0 → 1
   - Blur: 10px → 0
   - Curve: Curves.easeOutCubic
   
2. Quick actions (staggered, 300-900ms)
   - Each card delays by 100ms
   - TranslateY: 30px → 0
   - Opacity: 0 → 1
   - Curve: Curves.easeOut
   
3. Recent streams (staggered, 500-1100ms)
   - Each card delays by 120ms
   - TranslateX: -40px → 0
   - Opacity: 0 → 1
   
4. Templates (staggered, 700-1300ms)
   - Each card delays by 120ms
   - TranslateX: 40px → 0
   - Opacity: 0 → 1
   
5. Tips section (900-1400ms)
   - TranslateY: 20px → 0
   - Opacity: 0 → 1
```

### 2. **Hero Section Animations**

**Background Gradient Animation:**
```dart
Duration: 8000ms
Curve: Curves.linear
Repeat: Infinite

Gradient position: 0% → 100% → 0%
Subtle color shift
```

**Greeting Text Animation:**
```dart
// Typewriter effect for first visit
Duration: 1200ms
Curve: Curves.easeOut

Characters appear one by one
Cursor blink effect
```

**Floating Elements (optional):**
```dart
// Subtle floating icons in background
Duration: 4000ms
Curve: Curves.easeInOut
Repeat: Infinite

TranslateY: 0 → -20px → 0
Opacity: 0.3 → 0.6 → 0.3
```

### 3. **Quick Action Cards**

**Hover Animation:**
```dart
Duration: 200ms
Curve: Curves.easeOut

Effects:
- TranslateY: 0 → -4px
- Shadow: Increase blur and spread
- Icon scale: 1.0 → 1.1
- Background brightness: +10%
```

**Click Animation:**
```dart
Duration: 150ms
Curve: Curves.easeIn

Effects:
- Scale: 1.0 → 0.96 → 1.0
- Ripple effect from center
```

**Icon Animation (on hover):**
```dart
Duration: 300ms
Curve: Curves.elasticOut

Effects:
- Rotation: 0deg → -10deg → 0deg
- Scale: 1.0 → 1.15 → 1.1
```

### 4. **Recent Streams Cards**

**Hover Animation:**
```dart
Duration: 250ms
Curve: Curves.easeOut

Effects:
- Scale: 1.0 → 1.02
- Shadow: 0 4px 12px → 0 8px 24px
- Thumbnail: Brightness +5%
- Play icon overlay appears (fade in)
```

**Thumbnail Shimmer:**
```dart
// Loading state for thumbnails
Duration: 1500ms
Curve: Curves.linear
Repeat: Infinite

Shimmer gradient sweeps across
```

### 5. **Scene Template Cards**

**Hover Animation:**
```dart
Duration: 200ms
Curve: Curves.easeOut

Effects:
- Preview scale: 1.0 → 1.05
- "Use This" button: Background brightness +15%
- Border glow appears
```

**Preview Animation:**
```dart
// Animated preview of template layout
Duration: 3000ms
Curve: Curves.easeInOut
Repeat: Infinite

Elements subtly move/pulse to show interactivity
```

### 6. **Tips Rotation**

**Transition Animation:**
```dart
Duration: 500ms
Curve: Curves.easeInOut

Current tip:
- Opacity: 1 → 0
- TranslateY: 0 → -20px

New tip:
- Opacity: 0 → 1
- TranslateY: 20px → 0
```

### 7. **Empty State Animation**

**For New Users (No Streams Yet):**
```dart
// Animated illustration
Duration: 2000ms
Curve: Curves.easeInOut
Repeat: Infinite

Illustration elements:
- Floating: TranslateY oscillation
- Pulsing: Scale breathing effect
- Rotating: Gentle rotation

CTA button:
- Pulsing glow effect
- Scale: 1.0 → 1.05 → 1.0
```

---

## 🎭 State Variations

### 1. **New User (First Time)**

**Hero Section:**
```
Welcome to GoStream! 🎉
Let's create your first stream together

[🚀 Start Your First Stream]  [📖 Watch Tutorial]
```

**Content:**
- Onboarding checklist
- Getting started guide
- Video tutorial cards
- No "Recent Streams" section

### 2. **Returning User (Has Streams)**

**Hero Section:**
```
Welcome back, [Name]! 👋
Ready to create something amazing?

[🔴 Start Streaming]  [📹 New Recording]
```

**Content:**
- Recent streams
- Continue where you left off
- Recommended templates
- Stats overview (optional)

### 3. **Power User (Frequent Streamer)**

**Hero Section:**
```
Hey [Name]! 🔥 [Streak: 7 days]
You're on fire! Keep it going

[🔴 Go Live]  [📊 View Analytics]
```

**Content:**
- Quick resume last stream
- Analytics preview
- Advanced templates
- Community highlights

---

## 📊 Optional: Stats Dashboard

**For Power Users:**
```
┌─────────────────────────────────────────────┐
│  This Week                                  │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐ │
│  │    12    │  │   3.5h   │  │   847    │ │
│  │  Streams │  │ Duration │  │  Views   │ │
│  └──────────┘  └──────────┘  └──────────┘ │
└─────────────────────────────────────────────┘
```

**Style:**
```css
background: rgba(255, 255, 255, 0.05);
border-radius: 16px;
padding: 24px;
margin-bottom: 32px;

/* Stat cards */
Each stat: Glass card with gradient accent
Numbers: Large, bold (32px)
Labels: Small, subtle (14px)
```

---

## 🎨 Personalization Features

### Dynamic Greeting
```javascript
const greetings = {
  morning: "Good morning, [Name]! ☀️",
  afternoon: "Good afternoon, [Name]! 👋",
  evening: "Good evening, [Name]! 🌙",
  night: "Burning the midnight oil, [Name]? 🌃"
}
```

### Contextual CTAs
```javascript
// Based on user behavior
- Last streamed > 7 days: "We missed you! Ready to stream?"
- Completed stream yesterday: "Great stream yesterday! Go again?"
- New feature available: "Check out our new [feature]!"
```

### Theme Adaptation
```dart
// Background adapts to time of day
Morning: Lighter gradients, warm tones
Evening: Deeper gradients, cool tones
Night: Darkest theme, purple/blue tones
```

---

## 🔄 Interactive Elements

### Search Bar (Top)
```css
background: rgba(255, 255, 255, 0.05);
border: 1px solid rgba(255, 255, 255, 0.1);
border-radius: 12px;
width: 400px;
height: 44px;

/* Focus */
border-color: #8B5CF6;
box-shadow: 0 0 0 3px rgba(139, 92, 246, 0.15);
```

**Search Functionality:**
- Search streams, templates, content
- Instant results dropdown
- Keyboard navigation
- Recent searches

### Notifications Bell
```dart
// Animated notification indicator
Badge count: Pulsing red dot
Hover: Dropdown preview
Click: Full notification panel
```

---

## 📱 Responsive Layout

### Large Desktop (1920x1080+)
- 3-column grid for cards
- Expanded hero section
- All sections visible

### Medium Desktop (1440x900)
- 3-column grid (slightly smaller cards)
- Compact hero section
- Scrollable sections

### Small Desktop (1280x720)
- 2-column grid
- Minimal hero section
- Prioritize most important sections

---

## 🎯 Call-to-Action Hierarchy

**Primary:**
1. Start Streaming (most prominent)
2. New Recording

**Secondary:**
3. Quick action cards
4. Scene templates

**Tertiary:**
5. Recent streams
6. Settings/profile

---

## 💎 Premium Details

### Parallax Scrolling
```dart
// Subtle depth effect on scroll
Hero section: Slower scroll rate (0.5x)
Cards: Normal scroll rate (1.0x)
Background: Faster scroll rate (1.2x)
```

### Hover Glow Effects
```dart
// Cards emit subtle glow on hover
Duration: 300ms
Glow color: Matches card accent color
Blur: 20px
Opacity: 0 → 0.3
```

### Loading Skeleton
```dart
// While content loads
Shimmer effect on card placeholders
Smooth transition to actual content
No jarring layout shifts
```

### Confetti Animation
```dart
// On first stream completion
Confetti burst from center
Duration: 2000ms
Particles: 50-100
Colors: Brand colors (purple, pink, blue)
```

---

## 🚀 Implementation Priority

### Phase 1 (MVP)
- [ ] Basic layout structure
- [ ] Hero section with CTAs
- [ ] Quick action cards
- [ ] Recent streams grid

### Phase 2 (Enhanced)
- [ ] Scene templates section
- [ ] Tips rotation
- [ ] Search functionality
- [ ] Animations and transitions

### Phase 3 (Premium)
- [ ] Stats dashboard
- [ ] Personalization
- [ ] Empty states
- [ ] Advanced animations

---

## 🎯 Success Metrics

**Engagement:**
- Time to first action: < 5 seconds
- Click-through rate on CTAs: > 60%
- Return to dashboard frequency: High

**Performance:**
- Page load: < 1 second
- Animation FPS: 60 FPS
- Smooth scrolling: No jank

**User Satisfaction:**
- "Feels welcoming and inspiring"
- "Easy to find what I need"
- "Looks premium and polished"

---

This landing page will be the perfect home base for GoStream users - welcoming, functional, and inspiring! 🚀
