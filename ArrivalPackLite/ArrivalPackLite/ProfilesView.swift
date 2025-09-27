import SwiftUI

struct ProfilesView: View {
    @StateObject private var profileManager = ProfileManager()
    @State private var showingAddProfile = false
    @State private var showingEditProfile: Profile?
    @State private var showingDeleteAlert = false
    @State private var profileToDelete: Profile?
    
    var body: some View {
        NavigationView {
            List {
                ForEach(profileManager.profiles) { profile in
                    ProfileRowView(
                        profile: profile,
                        isActive: profileManager.activeProfile?.id == profile.id,
                        onSetActive: {
                            profileManager.setActiveProfile(profile)
                        },
                        onDuplicate: {
                            profileManager.duplicateProfile(profile)
                        },
                        onEdit: {
                            showingEditProfile = profile
                        },
                        onDelete: {
                            profileToDelete = profile
                            showingDeleteAlert = true
                        }
                    )
                }
                .onDelete(perform: deleteProfiles)
            }
            .navigationTitle("Profiles")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingAddProfile = true
                    }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddProfile) {
                AddEditProfileView(profileManager: profileManager)
            }
            .sheet(item: $showingEditProfile) { profile in
                AddEditProfileView(profileManager: profileManager, profileToEdit: profile)
            }
            .alert("Delete Profile", isPresented: $showingDeleteAlert) {
                Button("Cancel", role: .cancel) { }
                Button("Delete", role: .destructive) {
                    if let profile = profileToDelete {
                        profileManager.deleteProfile(profile)
                    }
                }
            } message: {
                Text("Are you sure you want to delete this profile? This action cannot be undone.")
            }
        }
    }
    
    private func deleteProfiles(offsets: IndexSet) {
        for index in offsets {
            let profile = profileManager.profiles[index]
            profileManager.deleteProfile(profile)
        }
    }
}

struct ProfileRowView: View {
    let profile: Profile
    let isActive: Bool
    let onSetActive: () -> Void
    let onDuplicate: () -> Void
    let onEdit: () -> Void
    let onDelete: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(profile.name)
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    if !profile.hotel.isEmpty {
                        Text(profile.hotel)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    
                    if !profile.jpAddress.isEmpty {
                        Text(profile.jpAddress)
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .lineLimit(1)
                    }
                    
                    if !profile.enAddress.isEmpty {
                        Text(profile.enAddress)
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .lineLimit(1)
                    }
                }
                
                Spacer()
                
                if isActive {
                    VStack {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(.green)
                        Text("Active")
                            .font(.caption)
                            .foregroundColor(.green)
                    }
                }
            }
            
            HStack(spacing: 12) {
                Button(action: onSetActive) {
                    HStack {
                        Image(systemName: isActive ? "checkmark.circle.fill" : "circle")
                        Text(isActive ? "Active" : "Set Active")
                    }
                    .font(.caption)
                    .foregroundColor(isActive ? .green : .blue)
                }
                .buttonStyle(PlainButtonStyle())
                
                Button(action: onDuplicate) {
                    HStack {
                        Image(systemName: "doc.on.doc")
                        Text("Duplicate")
                    }
                    .font(.caption)
                    .foregroundColor(.blue)
                }
                .buttonStyle(PlainButtonStyle())
                
                Button(action: onEdit) {
                    HStack {
                        Image(systemName: "pencil")
                        Text("Edit")
                    }
                    .font(.caption)
                    .foregroundColor(.blue)
                }
                .buttonStyle(PlainButtonStyle())
                
                Spacer()
                
                Button(action: onDelete) {
                    Image(systemName: "trash")
                        .foregroundColor(.red)
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
        .padding(.vertical, 4)
    }
}

struct AddEditProfileView: View {
    @ObservedObject var profileManager: ProfileManager
    let profileToEdit: Profile?
    
    @Environment(\.dismiss) private var dismiss
    
    @State private var name: String = ""
    @State private var hotel: String = ""
    @State private var jpAddress: String = ""
    @State private var enAddress: String = ""
    @State private var phone: String = ""
    
    init(profileManager: ProfileManager, profileToEdit: Profile? = nil) {
        self.profileManager = profileManager
        self.profileToEdit = profileToEdit
    }
    
    var body: some View {
        NavigationView {
            Form {
                Section("Profile Information") {
                    TextField("Profile Name", text: $name)
                }
                
                Section("Hotel/Place Information") {
                    TextField("Hotel/Place Name", text: $hotel)
                }
                
                Section("Japanese Address") {
                    TextField("Enter Japanese address", text: $jpAddress, axis: .vertical)
                        .lineLimit(3...6)
                }
                
                Section("English Address") {
                    TextField("Enter English address", text: $enAddress, axis: .vertical)
                        .lineLimit(3...6)
                }
                
                Section("Phone Number") {
                    TextField("Enter phone number", text: $phone)
                        .keyboardType(.phonePad)
                }
            }
            .navigationTitle(profileToEdit == nil ? "New Profile" : "Edit Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveProfile()
                    }
                    .disabled(name.isEmpty)
                }
            }
        }
        .onAppear {
            if let profile = profileToEdit {
                name = profile.name
                hotel = profile.hotel
                jpAddress = profile.jpAddress
                enAddress = profile.enAddress
                phone = profile.phone
            }
        }
    }
    
    private func saveProfile() {
        let profile = Profile(
            name: name,
            hotel: hotel,
            jpAddress: jpAddress,
            enAddress: enAddress,
            phone: phone
        )
        
        if let existingProfile = profileToEdit {
            var updatedProfile = profile
            updatedProfile.id = existingProfile.id
            updatedProfile.isActive = existingProfile.isActive
            profileManager.updateProfile(updatedProfile)
        } else {
            profileManager.addProfile(profile)
        }
        
        dismiss()
    }
}
