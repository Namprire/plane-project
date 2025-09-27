import SwiftUI

struct AdvisorView: View {
    @StateObject private var languageManager = LanguageManager()
    @StateObject private var jetLagCalculator = JetLagCalculator()
    @StateObject private var checklistGenerator = ChecklistGenerator()
    private let icsWriter = ICSWriter()
    
    @State private var travelPlan = TravelPlan(
        departureDate: Date(),
        arrivalDate: Calendar.current.date(byAdding: .day, value: 1, to: Date()) ?? Date(),
        departureTimeZone: "JST",
        arrivalTimeZone: "PST",
        flightDuration: 10.0
    )
    
    @State private var checklistItems: [ChecklistItem] = []
    @State private var jetLagWindows: [JetLagWindow] = []
    @State private var showingExportAlert = false
    @State private var exportMessage = ""
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                // Language Toggle
                HStack {
                    Spacer()
                    Button(action: {
                        languageManager.toggleLanguage()
                    }) {
                        Text(languageManager.isJapanese ? "EN" : "日本語")
                            .font(.caption)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                }
                .padding(.horizontal)
                
                // Travel Plan Input
                travelPlanSection
                
                // Action Buttons
                actionButtons
                
                // Content Tabs
                TabView {
                    ChecklistTabView(
                        items: checklistItems,
                        languageManager: languageManager
                    )
                    .tabItem {
                        Image(systemName: "checklist")
                        Text(languageManager.localizedString("checklist_title"))
                    }
                    
                    JetLagTabView(
                        windows: jetLagWindows,
                        languageManager: languageManager
                    )
                    .tabItem {
                        Image(systemName: "moon")
                        Text(languageManager.localizedString("jetlag_title"))
                    }
                }
                .frame(height: 400)
            }
            .navigationTitle(languageManager.localizedString("advisor_title"))
            .alert("Export Status", isPresented: $showingExportAlert) {
                Button("OK") { }
            } message: {
                Text(exportMessage)
            }
        }
    }
    
    private var travelPlanSection: some View {
        VStack(spacing: 12) {
            HStack {
                VStack(alignment: .leading) {
                    Text(languageManager.localizedString("departure_date"))
                        .font(.caption)
                        .foregroundColor(.secondary)
                    DatePicker("", selection: $travelPlan.departureDate, displayedComponents: .date)
                        .labelsHidden()
                }
                
                Spacer()
                
                VStack(alignment: .trailing) {
                    Text(languageManager.localizedString("arrival_date"))
                        .font(.caption)
                        .foregroundColor(.secondary)
                    DatePicker("", selection: $travelPlan.arrivalDate, displayedComponents: .date)
                        .labelsHidden()
                }
            }
            
            HStack {
                VStack(alignment: .leading) {
                    Text(languageManager.localizedString("timezone_from"))
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Picker("", selection: $travelPlan.departureTimeZone) {
                        Text("JST").tag("JST")
                        Text("PST").tag("PST")
                        Text("EST").tag("EST")
                        Text("GMT").tag("GMT")
                        Text("CET").tag("CET")
                    }
                    .pickerStyle(MenuPickerStyle())
                }
                
                Spacer()
                
                VStack(alignment: .trailing) {
                    Text(languageManager.localizedString("timezone_to"))
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Picker("", selection: $travelPlan.arrivalTimeZone) {
                        Text("JST").tag("JST")
                        Text("PST").tag("PST")
                        Text("EST").tag("EST")
                        Text("GMT").tag("GMT")
                        Text("CET").tag("CET")
                    }
                    .pickerStyle(MenuPickerStyle())
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .padding(.horizontal)
    }
    
    private var actionButtons: some View {
        HStack(spacing: 16) {
            Button(action: generatePlan) {
                HStack {
                    Image(systemName: "arrow.clockwise")
                    Text(languageManager.localizedString("generate_plan"))
                }
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .cornerRadius(12)
            }
            
            Button(action: exportToCalendar) {
                HStack {
                    Image(systemName: "calendar")
                    Text(languageManager.localizedString("export_calendar"))
                }
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.green)
                .cornerRadius(12)
            }
            .disabled(jetLagWindows.isEmpty)
        }
        .padding(.horizontal)
    }
    
    private func generatePlan() {
        checklistItems = checklistGenerator.generateChecklist(for: travelPlan)
        jetLagWindows = jetLagCalculator.calculateJetLagWindows(for: travelPlan)
    }
    
    private func exportToCalendar() {
        let icsContent = icsWriter.generateICS(from: jetLagWindows)
        
        if let fileURL = icsWriter.saveICSToDocuments(icsContent) {
            exportMessage = "Calendar exported to: \(fileURL.path)"
        } else {
            exportMessage = "Failed to export calendar"
        }
        
        showingExportAlert = true
    }
}
