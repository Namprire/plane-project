import Foundation
import Combine

struct Profile: Identifiable, Codable {
    let id = UUID()
    var name: String
    var hotel: String
    var jpAddress: String
    var enAddress: String
    var phone: String
    var isActive: Bool = false
    
    init(name: String, hotel: String = "", jpAddress: String = "", enAddress: String = "", phone: String = "") {
        self.name = name
        self.hotel = hotel
        self.jpAddress = jpAddress
        self.enAddress = enAddress
        self.phone = phone
    }
}

class ProfileManager: ObservableObject {
    @Published var profiles: [Profile] = []
    @Published var activeProfile: Profile?
    
    private let fileName = "profiles.json"
    
    init() {
        loadProfiles()
    }
    
    private func getDocumentsURL() -> URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }
    
    private func getProfilesURL() -> URL {
        getDocumentsURL().appendingPathComponent(fileName)
    }
    
    func loadProfiles() {
        let url = getProfilesURL()
        
        do {
            let data = try Data(contentsOf: url)
            let loadedProfiles = try JSONDecoder().decode([Profile].self, from: data)
            self.profiles = loadedProfiles
            self.activeProfile = loadedProfiles.first { $0.isActive }
        } catch {
            print("Error loading profiles: \(error)")
            // Create default profile if none exist
            if profiles.isEmpty {
                createDefaultProfile()
            }
        }
    }
    
    func saveProfiles() {
        let url = getProfilesURL()
        
        do {
            let data = try JSONEncoder().encode(profiles)
            try data.write(to: url)
        } catch {
            print("Error saving profiles: \(error)")
        }
    }
    
    func addProfile(_ profile: Profile) {
        profiles.append(profile)
        saveProfiles()
    }
    
    func updateProfile(_ profile: Profile) {
        if let index = profiles.firstIndex(where: { $0.id == profile.id }) {
            profiles[index] = profile
            saveProfiles()
        }
    }
    
    func deleteProfile(_ profile: Profile) {
        profiles.removeAll { $0.id == profile.id }
        if activeProfile?.id == profile.id {
            activeProfile = nil
        }
        saveProfiles()
    }
    
    func setActiveProfile(_ profile: Profile) {
        // Deactivate all profiles
        for i in 0..<profiles.count {
            profiles[i].isActive = false
        }
        
        // Activate selected profile
        if let index = profiles.firstIndex(where: { $0.id == profile.id }) {
            profiles[index].isActive = true
            activeProfile = profiles[index]
        }
        
        saveProfiles()
    }
    
    func duplicateProfile(_ profile: Profile) {
        var newProfile = profile
        newProfile.name = "\(profile.name) Copy"
        newProfile.isActive = false
        addProfile(newProfile)
    }
    
    private func createDefaultProfile() {
        let defaultProfile = Profile(
            name: "Default",
            hotel: "",
            jpAddress: "",
            enAddress: "",
            phone: ""
        )
        addProfile(defaultProfile)
    }
}
