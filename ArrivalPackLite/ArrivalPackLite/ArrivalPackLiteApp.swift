import SwiftUI

/*
 * 10-Step Manual QA Checklist for ArrivalPackLite
 * 
 * 1. FORM VALIDATION
 *    - Open Form tab, leave fields empty, tap Save
 *    - Verify red footnotes appear for empty JP/EN addresses
 *    - Fill sample data, verify footnotes disappear
 * 
 * 2. DATA PERSISTENCE
 *    - Fill form with test data, switch tabs, return to Form
 *    - Verify data persists across tab switches
 *    - Close and reopen app, verify data still persists
 * 
 * 3. CARD DISPLAY
 *    - Switch to Card tab with empty data
 *    - Verify "Fill in both addresses to export" tooltip shows
 *    - Verify Export PDF button is disabled (gray)
 *    - Fill addresses in Form, return to Card
 *    - Verify Export PDF button is enabled (green)
 * 
 * 4. FULL SCREEN MODE
 *    - Tap "Show to Driver" button
 *    - Verify ultra-large text display with high contrast
 *    - Verify close button (X) works
 *    - Test in both light and dark modes
 * 
 * 5. PDF EXPORT
 *    - With valid data, tap "Export PDF"
 *    - Verify success alert with file path
 *    - Test "Copy Path" button copies to clipboard
 *    - Check Files app for "driver-card.pdf" in app Documents
 * 
 * 6. PDF ERROR HANDLING
 *    - Test PDF export with invalid data (if possible)
 *    - Verify error alert with troubleshooting steps
 *    - Verify error message mentions Simulator permissions
 * 
 * 7. PHONE FUNCTIONALITY
 *    - Tap phone number in Card view
 *    - In Simulator: verify "Would dial: +81..." alert
 *    - On device: verify actual call attempt (if possible)
 * 
 * 8. DARK/LIGHT MODE
 *    - Toggle dark mode in Card tab toolbar
 *    - Verify mode persists across app restarts
 *    - Test all UI elements in both modes
 * 
 * 9. FONT SCALING
 *    - Go to Settings, adjust font scale slider
 *    - Return to Card tab, verify text size changes
 *    - Test extreme values (0.5x, 2.0x)
 * 
 * 10. TIPS AND SELF-CHECK
 *    - Tap info button (ℹ️) in Card tab
 *    - Verify Tips sheet opens with all sections
 *    - Go to Settings, tap "Self-check"
 *    - Verify diagnostic results show current state
 *    - Test with various data combinations
 */

@main
struct ArrivalPackLiteApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    var body: some View {
        TabView {
            FormView()
                .tabItem {
                    Image(systemName: "pencil")
                    Text("Form")
                }
            
            DriverCardView()
                .tabItem {
                    Image(systemName: "creditcard")
                    Text("Card")
                }
            
            AdvisorView()
                .tabItem {
                    Image(systemName: "lightbulb")
                    Text("Advisor")
                }
            
            ProfilesView()
                .tabItem {
                    Image(systemName: "person.2")
                    Text("Profiles")
                }
            
            SettingsView()
                .tabItem {
                    Image(systemName: "gear")
                    Text("Settings")
                }
        }
    }
}
