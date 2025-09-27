import SwiftUI

struct JetLagTabView: View {
    let windows: [JetLagWindow]
    @ObservedObject var languageManager: LanguageManager
    
    @State private var selectedDate = Date()
    @State private var selectedType: JetLagWindow.WindowType? = nil
    
    private var filteredWindows: [JetLagWindow] {
        var filtered = windows
        
        if let type = selectedType {
            filtered = filtered.filter { $0.type == type }
        }
        
        // Filter by selected date
        let calendar = Calendar.current
        filtered = filtered.filter { calendar.isDate($0.date, inSameDayAs: selectedDate) }
        
        return filtered.sorted { $0.startTime < $1.startTime }
    }
    
    private var groupedWindows: [Date: [JetLagWindow]] {
        Dictionary(grouping: filteredWindows) { window in
            Calendar.current.startOfDay(for: window.date)
        }
    }
    
    var body: some View {
        VStack(spacing: 16) {
            // Date Picker
            DatePicker(
                "Select Date",
                selection: $selectedDate,
                in: Date()...,
                displayedComponents: .date
            )
            .datePickerStyle(CompactDatePickerStyle())
            .padding(.horizontal)
            
            // Type Filter
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    FilterChip(
                        title: "All",
                        isSelected: selectedType == nil,
                        action: { selectedType = nil }
                    )
                    
                    ForEach(JetLagWindow.WindowType.allCases, id: \.self) { type in
                        FilterChip(
                            title: languageManager.localizedString(type.rawValue.lowercased().replacingOccurrences(of: " ", with: "_")),
                            isSelected: selectedType == type,
                            action: { 
                                selectedType = selectedType == type ? nil : type
                            }
                        )
                    }
                }
                .padding(.horizontal)
            }
            
            // Windows List
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(Array(groupedWindows.keys.sorted()), id: \.self) { date in
                        VStack(alignment: .leading, spacing: 8) {
                            Text(formatDate(date))
                                .font(.headline)
                                .padding(.horizontal)
                            
                            ForEach(groupedWindows[date] ?? []) { window in
                                JetLagWindowView(
                                    window: window,
                                    languageManager: languageManager
                                )
                            }
                        }
                    }
                }
                .padding()
            }
        }
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .full
        return formatter.string(from: date)
    }
}

struct JetLagWindowView: View {
    let window: JetLagWindow
    @ObservedObject var languageManager: LanguageManager
    
    var body: some View {
        HStack {
            // Time Range
            VStack(alignment: .leading, spacing: 2) {
                Text(formatTime(window.startTime))
                    .font(.caption)
                    .foregroundColor(.secondary)
                Text(formatTime(window.endTime))
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .frame(width: 60, alignment: .leading)
            
            // Window Type Icon
            Image(systemName: iconForType(window.type))
                .font(.title2)
                .foregroundColor(colorForType(window.type))
                .frame(width: 30)
            
            // Description
            VStack(alignment: .leading, spacing: 4) {
                Text(languageManager.localizedString(window.type.rawValue.lowercased().replacingOccurrences(of: " ", with: "_")))
                    .font(.headline)
                    .foregroundColor(colorForType(window.type))
                
                Text(window.description)
                    .font(.body)
                    .foregroundColor(.primary)
            }
            
            Spacer()
        }
        .padding()
        .background(backgroundColorForType(window.type))
        .cornerRadius(12)
    }
    
    private func formatTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
    
    private func iconForType(_ type: JetLagWindow.WindowType) -> String {
        switch type {
        case .sleep: return "moon.fill"
        case .avoidSleep: return "moon.slash.fill"
        case .lightExposure: return "sun.max.fill"
        case .avoidLight: return "sun.min.fill"
        }
    }
    
    private func colorForType(_ type: JetLagWindow.WindowType) -> Color {
        switch type {
        case .sleep: return .blue
        case .avoidSleep: return .red
        case .lightExposure: return .orange
        case .avoidLight: return .purple
        }
    }
    
    private func backgroundColorForType(_ type: JetLagWindow.WindowType) -> Color {
        switch type {
        case .sleep: return Color.blue.opacity(0.1)
        case .avoidSleep: return Color.red.opacity(0.1)
        case .lightExposure: return Color.orange.opacity(0.1)
        case .avoidLight: return Color.purple.opacity(0.1)
        }
    }
}
