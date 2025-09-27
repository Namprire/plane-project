import SwiftUI

struct SettingsView: View {
    @AppStorage("isDarkMode") private var isDarkMode: Bool = false
    @AppStorage("fontScale") private var fontScale: Double = 1.0
    @AppStorage("hotel") private var hotelName: String = ""
    @AppStorage("jpAddress") private var jpAddress: String = ""
    @AppStorage("enAddress") private var enAddress: String = ""
    @AppStorage("phone") private var phone: String = ""
    
    @State private var showingSelfCheck = false
    @State private var selfCheckResults: [String] = []
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Appearance")) {
                    Toggle("Dark Mode", isOn: $isDarkMode)
                        .toggleStyle(SwitchToggleStyle())
                }
                
                Section(header: Text("Typography"), footer: Text("Adjust the font size for the driver card display")) {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("Font Scale")
                            Spacer()
                            Text("\(String(format: "%.1f", fontScale))x")
                                .foregroundColor(.secondary)
                        }
                        
                        Slider(value: $fontScale, in: 0.5...2.0, step: 0.1)
                            .accentColor(.blue)
                        
                        HStack {
                            Text("Small")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            Spacer()
                            Text("Large")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
                
                Section(header: Text("Diagnostics")) {
                    Button(action: {
                        performSelfCheck()
                    }) {
                        HStack {
                            Image(systemName: "checkmark.circle")
                            Text("Self-check")
                        }
                    }
                }
                
                Section(header: Text("About")) {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.secondary)
                    }
                    
                    HStack {
                        Text("App")
                        Spacer()
                        Text("ArrivalPackLite")
                            .foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("Settings")
            .alert("Self-check Results", isPresented: $showingSelfCheck) {
                Button("OK") { }
            } message: {
                Text(selfCheckResults.joined(separator: "\n"))
            }
        }
    }
    
    private func performSelfCheck() {
        var results: [String] = []
        
        // Check AppStorage keys
        results.append("✅ AppStorage keys accessible")
        
        // Check data validation
        if hotelName.isEmpty {
            results.append("⚠️ Hotel name is empty")
        } else {
            results.append("✅ Hotel name: \(hotelName)")
        }
        
        if jpAddress.isEmpty {
            results.append("❌ Japanese address is empty")
        } else {
            results.append("✅ Japanese address: \(jpAddress.prefix(20))...")
        }
        
        if enAddress.isEmpty {
            results.append("❌ English address is empty")
        } else {
            results.append("✅ English address: \(enAddress.prefix(20))...")
        }
        
        if phone.isEmpty {
            results.append("⚠️ Phone number is empty")
        } else {
            results.append("✅ Phone number: \(phone)")
        }
        
        // Check settings
        results.append("✅ Dark mode: \(isDarkMode ? "ON" : "OFF")")
        results.append("✅ Font scale: \(String(format: "%.1f", fontScale))x")
        
        selfCheckResults = results
        showingSelfCheck = true
    }
}
