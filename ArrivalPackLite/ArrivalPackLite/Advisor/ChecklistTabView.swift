import SwiftUI

struct ChecklistTabView: View {
    let items: [ChecklistItem]
    @ObservedObject var languageManager: LanguageManager
    
    @State private var selectedCategory: ChecklistItem.ChecklistCategory? = nil
    @State private var selectedPriority: ChecklistItem.ChecklistPriority? = nil
    @State private var selectedDaysBefore: Int? = nil
    
    private var filteredItems: [ChecklistItem] {
        var filtered = items
        
        if let category = selectedCategory {
            filtered = filtered.filter { $0.category == category }
        }
        
        if let priority = selectedPriority {
            filtered = filtered.filter { $0.priority == priority }
        }
        
        if let days = selectedDaysBefore {
            filtered = filtered.filter { $0.daysBeforeDeparture == days }
        }
        
        return filtered.sorted { $0.priority.rawValue < $1.priority.rawValue }
    }
    
    var body: some View {
        VStack(spacing: 16) {
            // Filter Controls
            filterControls
            
            // Checklist Items
            ScrollView {
                LazyVStack(spacing: 8) {
                    ForEach(filteredItems) { item in
                        ChecklistItemView(
                            item: item,
                            languageManager: languageManager
                        )
                    }
                }
                .padding()
            }
        }
    }
    
    private var filterControls: some View {
        VStack(spacing: 12) {
            // Category Filter
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    FilterChip(
                        title: "All",
                        isSelected: selectedCategory == nil,
                        action: { selectedCategory = nil }
                    )
                    
                    ForEach(ChecklistItem.ChecklistCategory.allCases, id: \.self) { category in
                        FilterChip(
                            title: languageManager.localizedString(category.rawValue.lowercased()),
                            isSelected: selectedCategory == category,
                            action: { 
                                selectedCategory = selectedCategory == category ? nil : category
                            }
                        )
                    }
                }
                .padding(.horizontal)
            }
            
            // Priority Filter
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(ChecklistItem.ChecklistPriority.allCases, id: \.self) { priority in
                        FilterChip(
                            title: languageManager.localizedString(priority.rawValue.lowercased()),
                            isSelected: selectedPriority == priority,
                            action: { 
                                selectedPriority = selectedPriority == priority ? nil : priority
                            }
                        )
                    }
                }
                .padding(.horizontal)
            }
            
            // Days Before Filter
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach([7, 5, 3, 2, 1], id: \.self) { days in
                        FilterChip(
                            title: "\(days)d",
                            isSelected: selectedDaysBefore == days,
                            action: { 
                                selectedDaysBefore = selectedDaysBefore == days ? nil : days
                            }
                        )
                    }
                }
                .padding(.horizontal)
            }
        }
        .padding(.vertical, 8)
    }
}

struct ChecklistItemView: View {
    @State var item: ChecklistItem
    @ObservedObject var languageManager: LanguageManager
    
    var body: some View {
        HStack {
            Button(action: {
                item.isCompleted.toggle()
            }) {
                Image(systemName: item.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(item.isCompleted ? .green : .gray)
                    .font(.title2)
            }
            .buttonStyle(PlainButtonStyle())
            
            VStack(alignment: .leading, spacing: 4) {
                Text(item.title)
                    .font(.body)
                    .strikethrough(item.isCompleted)
                    .foregroundColor(item.isCompleted ? .secondary : .primary)
                
                HStack {
                    Text(languageManager.localizedString(item.category.rawValue.lowercased()))
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(categoryColor(for: item.category))
                        .foregroundColor(.white)
                        .cornerRadius(8)
                    
                    Text(languageManager.localizedString(item.priority.rawValue.lowercased()))
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(priorityColor(for: item.priority))
                        .foregroundColor(.white)
                        .cornerRadius(8)
                    
                    Spacer()
                    
                    Text("\(item.daysBeforeDeparture)d")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(8)
    }
    
    private func categoryColor(for category: ChecklistItem.ChecklistCategory) -> Color {
        switch category {
        case .documents: return .blue
        case .packing: return .orange
        case .health: return .red
        case .technology: return .purple
        case .transportation: return .green
        case .accommodation: return .brown
        case .communication: return .cyan
        case .emergency: return .pink
        }
    }
    
    private func priorityColor(for priority: ChecklistItem.ChecklistPriority) -> Color {
        switch priority {
        case .critical: return .red
        case .high: return .orange
        case .medium: return .yellow
        case .low: return .green
        }
    }
}

struct FilterChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.caption)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(isSelected ? Color.blue : Color(.systemGray5))
                .foregroundColor(isSelected ? .white : .primary)
                .cornerRadius(16)
        }
        .buttonStyle(PlainButtonStyle())
    }
}
