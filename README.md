# ArrivalPackLite

A lightweight iOS app for travelers to Japan that helps communicate destination addresses to taxi drivers. Store your hotel/place information and display it in large, clear text for easy sharing with drivers.

*This was a small side project I built while traveling back to Japan from San Francisco after experiencing the startup and tech scene in SF. I was bored on the plane and wanted to solve a real problem I face when taking taxis in Japan!* ✈️🇯🇵

## Features

### 📝 Form Input
- Hotel/Place name entry
- Japanese address (multiline, required)
- English address (multiline, required) 
- Phone number
- Sample data fill for testing
- Real-time validation with error indicators

### 🎴 Driver Card Display
- **Large Japanese address** - Bold, centered, ultra-readable
- **English address** - Medium size for reference
- **Phone number** - Tappable for direct calling
- **Show to Driver** - Full-screen mode with high contrast
- **Export PDF** - One-page PDF saved to app Documents

### ⚙️ Settings & Customization
- Dark/Light mode toggle
- Font scale adjustment (0.5x - 2.0x)
- Self-check diagnostic tool
- App-wide theme persistence

### 💡 Travel Tips
- How to show addresses effectively
- Polite Japanese phrase: "こちらの住所までお願いします"
- Payment methods (Suica/PASMO, cash, cards)
- Fallback strategies if driver can't read English

## 📱 Screenshots

<div align="center">
  <img src="screenshots/form-view.png" alt="Form View" width="280"/>
  <img src="screenshots/driver-card.png" alt="Driver Card" width="280"/>
  <img src="screenshots/fullscreen-driver.png" alt="Full Screen Driver View" width="280"/>
  <img src="screenshots/settings-view.png" alt="Settings View" width="280"/>
</div>

*Screenshots showing the main app interface - Form input, Driver card display, and full-screen mode*

## Offline Constraints

- **Fully offline** - No internet connection required
- **No third-party dependencies** - Pure SwiftUI implementation
- **No network calls** - All data stored locally
- **Simulator-friendly** - Works entirely in iOS Simulator

## Build Requirements

- **Target**: iOS 17.0+
- **Language**: Swift 5
- **Framework**: SwiftUI
- **Dependencies**: None (uses only Apple frameworks)
- **Architecture**: iPhone/iPad (Universal)

## Simulator Instructions

### Running the App
1. Open `ArrivalPackLite.xcodeproj` in Xcode
2. Select iPhone 17 Simulator (or any iOS 17+ simulator)
3. Build and run (⌘+R)
4. App will launch with three tabs: Form, Card, Settings

### Finding the PDF File
When you export a PDF, it's saved to the app's Documents directory:

1. **In Simulator**: 
   - Open **Files** app
   - Navigate to **Browse** → **On My iPhone** → **ArrivalPackLite** → **Documents**
   - Look for `driver-card.pdf`

2. **On Mac** (if needed):
   - Simulator files are located at:
   ```
   ~/Library/Developer/CoreSimulator/Devices/[DEVICE_ID]/data/Containers/Data/Application/[APP_ID]/Documents/
   ```

## 🎬 60-Second Demo Script

**Perfect for showcasing the app's core features:**

1. **Open App** (5s)
   - Launch ArrivalPackLite in simulator
   - App opens to Form tab by default

2. **Fill Sample Data** (10s)
   - Tap "Sample Fill" button (blue button at bottom)
   - Watch as realistic Japanese/English addresses populate
   - Tap "Update Active Profile" to save

3. **Show Driver Screen** (15s)
   - Switch to "Card" tab
   - Point out large Japanese address (bold, centered)
   - Show English address below
   - Tap phone number to demonstrate call action
   - Show map placeholder below addresses

4. **Export PDF** (15s)
   - Tap "Export PDF" button (green)
   - Wait for success alert
   - Tap "Copy Path" to copy file location
   - Mention: "PDF saved to app Documents folder"

5. **Toggle Dark/Light** (10s)
   - Switch to "Settings" tab
   - Toggle "Dark Mode" switch
   - Switch back to "Card" tab to show theme change
   - Toggle back to light mode

6. **Show Tips** (5s)
   - In Card tab, tap info button (top-left)
   - Show travel tips sheet
   - Close tips sheet

**Total: 60 seconds** - Perfect for quick demos!

### Testing Features
- Use "Sample Fill" button in Form tab to populate test data
- Test PDF export with valid data
- Try the Self-check diagnostic in Settings
- Test dark mode and font scaling
- Tap phone numbers to test calling functionality

## File Structure

```
ArrivalPackLite/
├── ArrivalPackLiteApp.swift      # Main app entry point
├── ContentView.swift             # Tab navigation
├── FormView.swift               # Input form with validation
├── DriverCardView.swift         # Card display with actions
├── SettingsView.swift           # App settings and diagnostics
├── PDFExporter.swift            # PDF generation and export
├── Storage.swift                # Data persistence (unused - using @AppStorage)
└── Assets.xcassets              # App icons and assets
```

## Data Persistence

- Uses `@AppStorage` for lightweight key-value storage
- Keys: `"hotel"`, `"jpAddress"`, `"enAddress"`, `"phone"`, `"isDarkMode"`, `"fontScale"`
- Data persists across app launches and device restarts
- No external database or cloud storage

## Error Handling

- **Form validation**: Red footnotes for empty required fields
- **PDF export**: Detailed error messages with troubleshooting steps
- **Button states**: Export button disabled when required fields empty
- **Self-check**: Diagnostic tool validates all stored data

## Roadmap

### Phase 1: Core Features ✅
- [x] Form input with validation
- [x] Driver card display
- [x] PDF export functionality
- [x] Dark/light mode
- [x] Font scaling
- [x] Travel tips

### Phase 2: Enhanced UX
- [ ] **Route screenshots** - Add ability to attach map screenshots
- [ ] **Wallet pass** - Create Apple Wallet pass with address QR code
- [ ] **Multi-language** - Support for Korean, Chinese, and other languages
- [ ] **Address book** - Save multiple destinations
- [ ] **Favorites** - Quick access to frequently used addresses

### Phase 3: Advanced Features
- [ ] **Voice translation** - Speak Japanese phrases
- [ ] **Offline maps** - Basic map integration
- [ ] **Sharing** - Send address via Messages/Email
- [ ] **Backup/Restore** - iCloud sync for data
- [ ] **Widgets** - Home screen widget with current address

## Development

### Building
```bash
# Clean build
xcodebuild clean -project ArrivalPackLite.xcodeproj -scheme ArrivalPackLite

# Build for simulator
xcodebuild build -project ArrivalPackLite.xcodeproj -scheme ArrivalPackLite -destination 'platform=iOS Simulator,name=iPhone 17'
```

### Testing
- Run the 10-step QA checklist in `ArrivalPackLiteApp.swift` comments
- Test all error scenarios and edge cases
- Verify PDF generation and file access
- Test accessibility features (VoiceOver, Dynamic Type)

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## Support

For issues or questions:
- Check the Self-check diagnostic in Settings
- Review the troubleshooting steps in error messages
- Test in iOS Simulator first before device testing
