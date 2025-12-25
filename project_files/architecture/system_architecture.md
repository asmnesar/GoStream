# GoStream System Architecture

## 🏗️ High-Level Architecture

```mermaid
graph TB
    subgraph "Flutter Desktop App"
        UI[UI Layer - Material 3]
        BL[Business Logic - BLoC/Riverpod]
        
        subgraph "Core Services"
            SM[Stream Manager]
            GM[Guest Manager]
            SC[Scene Compositor]
            CM[Chat Manager]
            UM[Upload Manager]
        end
        
        subgraph "Media Layer"
            CAP[Screen/Camera Capture]
            ENC[Video Encoder]
            MIX[Audio Mixer]
            REC[Recorder]
        end
    end
    
    subgraph "Backend Services"
        WS[WebSocket Server]
        RTMP[RTMP Server]
        API[REST API]
        DB[(Database)]
        STOR[(Storage)]
    end
    
    subgraph "External"
        PLAT[Streaming Platforms<br/>YouTube, Twitch, etc.]
    end
    
    UI --> BL
    BL --> SM
    BL --> GM
    BL --> SC
    BL --> CM
    BL --> UM
    
    SM --> CAP
    SM --> ENC
    SM --> MIX
    SM --> REC
    
    SM --> RTMP
    GM --> WS
    CM --> WS
    UM --> API
    
    API --> DB
    API --> STOR
    RTMP --> PLAT
    
    style UI fill:#8B5CF6,color:#fff
    style BL fill:#3B82F6,color:#fff
    style SM fill:#10B981,color:#fff
    style WS fill:#EC4899,color:#fff
```

---

## 📦 Flutter Project Structure

```
lib/
├── main.dart                          # App entry point
├── app/
│   ├── app.dart                       # Root app widget
│   ├── routes.dart                    # Navigation routes
│   └── theme/
│       ├── app_theme.dart             # Theme configuration
│       ├── colors.dart                # Color palette
│       └── glass_styles.dart          # Glassmorphism styles
│
├── core/
│   ├── constants/                     # App constants
│   ├── utils/                         # Utility functions
│   ├── extensions/                    # Dart extensions
│   └── errors/                        # Error handling
│
├── features/
│   ├── studio/                        # Main streaming studio
│   │   ├── presentation/
│   │   │   ├── pages/
│   │   │   │   └── studio_page.dart
│   │   │   ├── widgets/
│   │   │   │   ├── stream_canvas.dart
│   │   │   │   ├── scene_layers_panel.dart
│   │   │   │   ├── guest_panel.dart
│   │   │   │   └── control_bar.dart
│   │   │   └── bloc/
│   │   │       └── studio_bloc.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   ├── scene.dart
│   │   │   │   ├── layer.dart
│   │   │   │   └── stream_config.dart
│   │   │   └── repositories/
│   │   └── data/
│   │       ├── models/
│   │       ├── repositories/
│   │       └── datasources/
│   │
│   ├── guests/                        # Guest management
│   │   ├── presentation/
│   │   ├── domain/
│   │   │   └── entities/
│   │   │       ├── guest.dart
│   │   │       └── participant.dart
│   │   └── data/
│   │
│   ├── chat/                          # Chat system
│   │   ├── presentation/
│   │   ├── domain/
│   │   └── data/
│   │
│   ├── content/                       # Content library
│   │   ├── presentation/
│   │   ├── domain/
│   │   │   └── entities/
│   │   │       ├── video.dart
│   │   │       └── playlist.dart
│   │   └── data/
│   │
│   └── settings/                      # App settings
│       ├── presentation/
│       ├── domain/
│       └── data/
│
├── services/
│   ├── stream/
│   │   ├── stream_service.dart        # Core streaming logic
│   │   ├── rtmp_client.dart           # RTMP streaming
│   │   └── recorder_service.dart      # Local recording
│   ├── media/
│   │   ├── screen_capture.dart        # Screen recording
│   │   ├── camera_service.dart        # Camera access
│   │   └── audio_service.dart         # Audio mixing
│   ├── websocket/
│   │   └── websocket_service.dart     # Real-time communication
│   └── storage/
│       └── local_storage.dart         # Local data persistence
│
└── shared/
    ├── widgets/                       # Reusable widgets
    │   ├── glass_container.dart
    │   ├── glass_button.dart
    │   └── live_indicator.dart
    └── models/                        # Shared models
```

---

## 🔧 Key Technologies

### Flutter Packages
```yaml
dependencies:
  # State Management
  flutter_bloc: ^8.1.3              # Business logic
  equatable: ^2.0.5                 # Value equality
  
  # Media & Streaming
  camera: ^0.10.5                   # Camera access
  screen_retriever: ^0.1.9          # Screen capture
  record: ^5.0.0                    # Audio recording
  video_player: ^2.8.0              # Video playback
  
  # Real-time Communication
  web_socket_channel: ^2.4.0        # WebSocket
  socket_io_client: ^2.0.3          # Socket.io
  
  # UI & Design
  flutter_animate: ^4.5.0           # Animations
  glassmorphism: ^3.0.0             # Glass effects
  google_fonts: ^6.1.0              # Typography
  
  # Storage & Data
  hive: ^2.2.3                      # Local database
  path_provider: ^2.1.1             # File paths
  
  # Utilities
  uuid: ^4.2.1                      # Unique IDs
  intl: ^0.18.1                     # Internationalization
```

---

## 🎯 Core Components

### 1. Stream Manager
**Responsibilities:**
- Initialize streaming session
- Manage RTMP connection
- Handle encoding settings
- Monitor stream health

**Key Methods:**
```dart
class StreamService {
  Future<void> startStream(StreamConfig config);
  Future<void> stopStream();
  Stream<StreamStatus> get statusStream;
  Future<void> updateBitrate(int bitrate);
}
```

### 2. Scene Compositor
**Responsibilities:**
- Manage scene layers
- Composite video sources
- Apply transformations
- Handle layer ordering

**Key Methods:**
```dart
class SceneCompositor {
  void addLayer(Layer layer);
  void removeLayer(String layerId);
  void updateLayerTransform(String layerId, Transform transform);
  void reorderLayers(List<String> layerIds);
  Future<Uint8List> renderFrame();
}
```

### 3. Guest Manager
**Responsibilities:**
- Handle guest invitations
- Manage WebRTC connections
- Control guest permissions
- Sync guest states

**Key Methods:**
```dart
class GuestManager {
  Future<String> createInviteLink();
  Future<void> addGuest(Guest guest);
  Future<void> removeGuest(String guestId);
  void muteGuest(String guestId, bool mute);
  Stream<List<Guest>> get guestsStream;
}
```

### 4. Chat Manager
**Responsibilities:**
- Real-time message delivery
- Message persistence
- Moderation features
- Emoji reactions

**Key Methods:**
```dart
class ChatManager {
  Future<void> sendMessage(Message message);
  Stream<List<Message>> get messagesStream;
  Future<void> deleteMessage(String messageId);
  Future<void> pinMessage(String messageId);
}
```

---

## 🌐 Backend Architecture

### WebSocket Server (Node.js/Deno)
```javascript
// Real-time events
- guest.joined
- guest.left
- chat.message
- scene.updated
- stream.status
```

### RTMP Server (nginx-rtmp or custom)
```
- Receive stream from app
- Transcode if needed
- Forward to platforms (YouTube, Twitch)
- Generate HLS for playback
```

### REST API (FastAPI/Express)
```
POST   /api/streams              # Create stream
GET    /api/streams/:id          # Get stream details
POST   /api/content/upload       # Upload video
GET    /api/content              # List content
POST   /api/playlists            # Create playlist
```

### Database Schema (PostgreSQL)
```sql
-- Users
users (id, email, username, created_at)

-- Streams
streams (id, user_id, title, status, started_at, ended_at)

-- Guests
guests (id, stream_id, name, role, joined_at)

-- Content
videos (id, user_id, title, url, duration, created_at)

-- Playlists
playlists (id, user_id, name, created_at)
playlist_items (playlist_id, video_id, position)
```

---

## 🔄 Data Flow

### Starting a Stream
```mermaid
sequenceDiagram
    participant UI
    participant StreamBloc
    participant StreamService
    participant SceneCompositor
    participant RTMPClient
    
    UI->>StreamBloc: GoLivePressed
    StreamBloc->>StreamService: startStream(config)
    StreamService->>SceneCompositor: initializeScene()
    SceneCompositor-->>StreamService: Scene ready
    StreamService->>RTMPClient: connect(rtmpUrl)
    RTMPClient-->>StreamService: Connected
    StreamService->>StreamService: Start encoding loop
    StreamService-->>StreamBloc: StreamStatus.live
    StreamBloc-->>UI: Update UI (LIVE)
```

### Adding a Guest
```mermaid
sequenceDiagram
    participant Host
    participant GuestManager
    participant WebSocket
    participant Guest
    participant SceneCompositor
    
    Host->>GuestManager: createInviteLink()
    GuestManager-->>Host: inviteLink
    Host->>Guest: Share link
    Guest->>WebSocket: connect(inviteLink)
    WebSocket->>GuestManager: guest.joined event
    GuestManager->>SceneCompositor: addGuestLayer(guest)
    SceneCompositor-->>Host: Scene updated
```

---

## 🔐 Security Considerations

1. **Authentication**: JWT tokens for API access
2. **Stream Keys**: Encrypted and rotatable
3. **Guest Links**: Time-limited, one-time use tokens
4. **Content**: Signed URLs for uploads/downloads
5. **WebSocket**: Token-based authentication

---

## 📊 Performance Optimization

1. **Video Encoding**: Hardware acceleration (GPU)
2. **Scene Rendering**: Efficient compositing with caching
3. **Network**: Adaptive bitrate based on connection
4. **UI**: Virtual scrolling for large lists
5. **State**: Selective rebuilds with BLoC

---

## 🚀 Deployment

### Desktop App
- **macOS**: DMG installer
- **Windows**: MSI/EXE installer
- **Auto-updates**: Using package like `updater`

### Backend
- **Containers**: Docker for all services
- **Orchestration**: Kubernetes or Docker Compose
- **CDN**: For content delivery
- **Load Balancer**: For WebSocket scaling
