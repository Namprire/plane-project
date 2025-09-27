import SwiftUI

struct DriverCardView: View {
    @StateObject private var profileManager = ProfileManager()
    @AppStorage("isDarkMode") private var isDarkMode: Bool = false
    @AppStorage("fontScale") private var fontScale: Double = 1.0
    
        @State private var showingFullScreen = false
        @State private var showingAlert = false
        @State private var showingPDFAlert = false
        @State private var showingPhoneAlert = false
        @State private var showingTips = false
        @State private var showingPDFError = false
        @State private var alertMessage = ""
        @State private var pdfURL: URL?
        @State private var pdfPath: String = ""
        @State private var pdfError = ""
        
        private var canExportPDF: Bool {
            guard let activeProfile = profileManager.activeProfile else { return false }
            return !activeProfile.jpAddress.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
                   !activeProfile.enAddress.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                // Main content card
                    VStack(spacing: 20) {
                        if let activeProfile = profileManager.activeProfile {
                            // Japanese Address - Very large, bold, centered
                            Text(activeProfile.jpAddress)
                                .font(.system(size: 28 * fontScale, weight: .bold))
                                .multilineTextAlignment(.center)
                                .frame(maxWidth: .infinity)
                                .foregroundColor(.primary)
                            
                            // English Address - Medium size
                            Text(activeProfile.enAddress)
                                .font(.system(size: 18 * fontScale, weight: .medium))
                                .foregroundColor(.secondary)
                                .multilineTextAlignment(.center)
                                .frame(maxWidth: .infinity)
                            
                            // Phone - Smaller size, tappable
                            if !activeProfile.phone.isEmpty {
                                Button(action: {
                                    handlePhoneTap(phone: activeProfile.phone)
                                }) {
                                    Text(activeProfile.phone)
                                        .font(.system(size: 16 * fontScale, weight: .semibold))
                                        .foregroundColor(.blue)
                                        .underline()
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        } else {
                            Text("No active profile selected")
                                .font(.system(size: 18 * fontScale, weight: .medium))
                                .foregroundColor(.secondary)
                                .multilineTextAlignment(.center)
                                .frame(maxWidth: .infinity)
                        }
                    }
                .padding(24)
                .background(Color(.systemGray6))
                .cornerRadius(16)
                
                // Action buttons
                VStack(spacing: 16) {
                    Button(action: {
                        showingFullScreen = true
                    }) {
                        HStack {
                            Image(systemName: "eye.fill")
                            Text("Show to Driver")
                        }
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(12)
                    }
                    
                        Button(action: {
                            exportPDF()
                        }) {
                            HStack {
                                Image(systemName: "square.and.arrow.down")
                                Text("Export PDF")
                            }
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(canExportPDF ? Color.green : Color.gray)
                            .cornerRadius(12)
                        }
                        .disabled(!canExportPDF)
                        .overlay(
                            !canExportPDF ? 
                            VStack {
                                Spacer()
                                Text("Fill in both addresses to export")
                                    .font(.caption)
                                    .foregroundColor(.red)
                                    .padding(.bottom, 4)
                            } : nil
                        )
                }
                
                // Tips button
                HStack {
                    Spacer()
                    Button(action: {
                        showingTips = true
                    }) {
                        Image(systemName: "info.circle")
                            .font(.title2)
                            .foregroundColor(.blue)
                    }
                    .padding(.trailing)
                }
                
                Spacer()
            }
            .padding()
            .navigationTitle("Driver Card")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        isDarkMode.toggle()
                    }) {
                        Image(systemName: isDarkMode ? "sun.max.fill" : "moon.fill")
                            .foregroundColor(.primary)
                    }
                }
            }
            .preferredColorScheme(isDarkMode ? .dark : .light)
                .fullScreenCover(isPresented: $showingFullScreen) {
                    if let activeProfile = profileManager.activeProfile {
                        FullScreenView(jpAddress: activeProfile.jpAddress, enAddress: activeProfile.enAddress, phone: activeProfile.phone)
                    }
                }
            .alert("PDF Export", isPresented: $showingAlert) {
                Button("OK") { }
            } message: {
                Text(alertMessage)
            }
            .alert("PDF Saved Successfully", isPresented: $showingPDFAlert) {
                Button("Copy Path") {
                    copyPathToClipboard()
                }
                Button("OK") { }
            } message: {
                VStack {
                    Text("PDF saved to:")
                    Text(pdfPath)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            .alert("Phone Call", isPresented: $showingPhoneAlert) {
                Button("OK") { }
            } message: {
                Text("Would dial: \(profileManager.activeProfile?.phone ?? "")")
            }
            .alert("PDF Export Error", isPresented: $showingPDFError) {
                Button("OK") { }
            } message: {
                Text(pdfError)
            }
            .sheet(isPresented: $showingTips) {
                TipsView()
            }
        }
    }
    
    private func exportPDF() {
        guard let activeProfile = profileManager.activeProfile else { return }
        
        let pdfExporter = PDFExporter()
        if let url = pdfExporter.exportPDF(hotelName: activeProfile.hotel, jpAddress: activeProfile.jpAddress, enAddress: activeProfile.enAddress, phone: activeProfile.phone) {
            pdfURL = url
            pdfPath = url.path
            showingPDFAlert = true
        } else {
            pdfError = """
            PDF export failed. Troubleshooting steps:
            
            • Storage permission not needed on Simulator
            • Try closing and reopening the app
            • Check if device has enough storage space
            • Try again in a few moments
            """
            showingPDFError = true
        }
    }
    
    private func copyPathToClipboard() {
        UIPasteboard.general.string = pdfPath
    }
    
    private func handlePhoneTap(phone: String) {
        #if targetEnvironment(simulator)
        // In simulator, just show alert
        showingPhoneAlert = true
        #else
        // On device, try to make actual call
        if let url = URL(string: "tel://\(phone)") {
            if UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url)
            } else {
                showingPhoneAlert = true
            }
        }
        #endif
    }
}

struct FullScreenView: View {
    let jpAddress: String
    let enAddress: String
    let phone: String
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            // High contrast background
            Color.black
                .ignoresSafeArea()
            
            VStack(spacing: 60) {
                VStack(spacing: 40) {
                    // Japanese Address - Ultra large, high contrast
                    Text(jpAddress)
                        .font(.system(size: 48, weight: .bold))
                        .multilineTextAlignment(.center)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                    
                    // English Address - Large, high contrast
                    Text(enAddress)
                        .font(.system(size: 32, weight: .medium))
                        .foregroundColor(.white.opacity(0.9))
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity)
                    
                    // Phone - Medium size, high contrast
                    if !phone.isEmpty {
                        Text(phone)
                            .font(.system(size: 28, weight: .semibold))
                            .foregroundColor(.yellow)
                    }
                }
                .padding(.horizontal, 40)
                
                Spacer()
            }
            .padding(.top, 100)
        }
        .overlay(
            // Close button
            VStack {
                HStack {
                    Spacer()
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 32))
                            .foregroundColor(.white)
                            .background(Color.black.opacity(0.3))
                            .clipShape(Circle())
                    }
                    .padding(.top, 20)
                    .padding(.trailing, 20)
                }
                Spacer()
            }
        )
    }
}

struct TipsView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // How to show address
                    VStack(alignment: .leading, spacing: 8) {
                        Text("📍 How to Show Address")
                            .font(.headline)
                            .foregroundColor(.blue)
                        
                        Text("• Show the Japanese address first")
                        Text("• Point to the large text on screen")
                        Text("• Use the 'Show to Driver' button for full screen")
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    
                    // Polite phrase
                    VStack(alignment: .leading, spacing: 8) {
                        Text("🗣️ Polite Phrase")
                            .font(.headline)
                            .foregroundColor(.green)
                        
                        Text("こちらの住所までお願いします")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.primary)
                        
                        Text("(Please take me to this address)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    
                    // Payment tips
                    VStack(alignment: .leading, spacing: 8) {
                        Text("💳 Payment Tips")
                            .font(.headline)
                            .foregroundColor(.orange)
                        
                        Text("• Suica/PASMO cards accepted")
                        Text("• Most taxis accept IC cards")
                        Text("• Cash is always accepted")
                        Text("• Credit cards: Visa/Mastercard")
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    
                    // Fallback tips
                    VStack(alignment: .leading, spacing: 8) {
                        Text("🆘 If Driver Can't Read English")
                            .font(.headline)
                            .foregroundColor(.red)
                        
                        Text("• Show Japanese address only")
                        Text("• Use Google Translate app")
                        Text("• Point to landmarks on map")
                        Text("• Ask hotel staff to call taxi")
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                }
                .padding()
            }
            .navigationTitle("Travel Tips")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}
