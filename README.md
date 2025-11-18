# THEOplayer iOS SDK Setup

This project has been set up with THEOplayer iOS SDK integration.

## Setup Complete ✅

The following has been configured:

1. **THEOplayer SDK Package** - Added via Swift Package Manager
   - Repository: `https://github.com/THEOplayer/theoplayer-sdk-apple`
   - Version: 8.14.0 (or latest compatible)

2. **THEOplayer License Configuration** - Configured via build settings
   - Build setting: `INFOPLIST_KEY_THEOplayerLicense`
   - Currently set to placeholder: `YOUR_LICENSE_KEY_HERE`

3. **SwiftUI Integration** - Created `THEOplayerView.swift`
   - Wraps THEOplayer UIKit component for SwiftUI
   - Handles player lifecycle and source management

4. **ContentView** - Updated to display sample video
   - Uses sample HLS stream from THEOplayer CDN

## Next Steps

### 1. Add Your THEOplayer License

1. Get your license from [THEOplayer Portal](https://portal.theoplayer.com)
2. Open the project in Xcode
3. Select the project in the navigator
4. Select the "Theoplayer" target
5. Go to the "Build Settings" tab
6. Search for "THEOplayerLicense" or "INFOPLIST_KEY_THEOplayerLicense"
7. Replace `YOUR_LICENSE_KEY_HERE` with your actual license string

### 2. Build and Run

1. Open `Theoplayer.xcodeproj` in Xcode
2. Wait for Swift Package Manager to resolve dependencies (if not already done)
3. Select your target device/simulator
4. Build and run (⌘R)

## Usage

The app will display a sample video player using THEOplayer. You can customize the video source in `ContentView.swift`:

```swift
let videoSource = "https://your-video-source.m3u8"
let mimeType = "application/x-mpegurl"
```

## Documentation

- [THEOplayer iOS SDK Documentation](https://optiview.dolby.com/docs/theoplayer/getting-started/sdks/ios/getting-started/)
- [THEOplayer iOS SDK API Reference](https://optiview.dolby.com/docs/theoplayer/api-reference/sdks/ios/)

## Notes

- The sample video source (`big_buck_bunny.m3u8`) is whitelisted and will work without a license
- For custom video sources, you'll need a valid THEOplayer license
- The player is wrapped in a SwiftUI `UIViewRepresentable` to bridge UIKit and SwiftUI

