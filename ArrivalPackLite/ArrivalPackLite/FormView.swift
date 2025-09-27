import SwiftUI

struct FormView: View {
    @StateObject private var profileManager = ProfileManager()
    @State private var hotelName: String = ""
    @State private var jpAddress: String = ""
    @State private var enAddress: String = ""
    @State private var phone: String = ""
    
    @State private var showingAlert = false
    @State private var alertMessage = ""
    
    private var isJPAddressEmpty: Bool {
        jpAddress.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    private var isENAddressEmpty: Bool {
        enAddress.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    var body: some View {
        NavigationView {
            Form {
                Section {
                    TextField("Hotel/Place Name", text: $hotelName)
                } header: {
                    Text("Hotel/Place Information")
                }
                
                Section {
                    TextField("Enter Japanese address", text: $jpAddress, axis: .vertical)
                        .lineLimit(3...6)
                } header: {
                    Text("Japanese Address")
                } footer: {
                    if isJPAddressEmpty {
                        Text("Japanese address is required")
                            .foregroundColor(.red)
                    }
                }
                
                Section {
                    TextField("Enter English address", text: $enAddress, axis: .vertical)
                        .lineLimit(3...6)
                } header: {
                    Text("English Address")
                } footer: {
                    if isENAddressEmpty {
                        Text("English address is required")
                            .foregroundColor(.red)
                    }
                }
                
                Section {
                    TextField("Phone number", text: $phone)
                        .keyboardType(.phonePad)
                } header: {
                    Text("Phone Number")
                }
                
                Section {
                    Button("Sample Fill") {
                        fillSampleData()
                    }
                    .frame(maxWidth: .infinity)
                    .foregroundColor(.blue)
                }
            }
            .navigationTitle("Quick Edit")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Update Active Profile") {
                        updateActiveProfile()
                    }
                    .disabled(profileManager.activeProfile == nil)
                }
            }
            .alert("Update Status", isPresented: $showingAlert) {
                Button("OK") { }
            } message: {
                Text(alertMessage)
            }
            .onAppear {
                loadActiveProfile()
            }
        }
    }
    
    private func loadActiveProfile() {
        if let activeProfile = profileManager.activeProfile {
            hotelName = activeProfile.hotel
            jpAddress = activeProfile.jpAddress
            enAddress = activeProfile.enAddress
            phone = activeProfile.phone
        }
    }
    
    private func updateActiveProfile() {
        guard let activeProfile = profileManager.activeProfile else { return }
        
        var updatedProfile = activeProfile
        updatedProfile.hotel = hotelName
        updatedProfile.jpAddress = jpAddress
        updatedProfile.enAddress = enAddress
        updatedProfile.phone = phone
        
        profileManager.updateProfile(updatedProfile)
        alertMessage = "Active profile updated successfully!"
        showingAlert = true
    }
    
    private func fillSampleData() {
        hotelName = "ホテルサンプル / Sample Hotel"
        jpAddress = "〒100-0001\n東京都千代田区千代田1-1-1\nサンプルビル 3F"
        enAddress = "1-1-1 Chiyoda, Chiyoda-ku\nTokyo 100-0001, Japan\nSample Building 3F"
        phone = "+81-3-1234-5678"
        
        // Auto-save after filling sample data
        updateActiveProfile()
    }
}
