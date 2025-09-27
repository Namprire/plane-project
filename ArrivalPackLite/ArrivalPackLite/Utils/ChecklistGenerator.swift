import Foundation
import Combine

class ChecklistGenerator: ObservableObject {
    func generateChecklist(for plan: TravelPlan) -> [ChecklistItem] {
        var items: [ChecklistItem] = []
        
        // Documents (Critical, 7 days before)
        items.append(ChecklistItem(
            title: "Passport valid for 6+ months",
            category: .documents,
            priority: .critical,
            daysBeforeDeparture: 7
        ))
        
        items.append(ChecklistItem(
            title: "Visa requirements checked",
            category: .documents,
            priority: .critical,
            daysBeforeDeparture: 7
        ))
        
        items.append(ChecklistItem(
            title: "Travel insurance purchased",
            category: .documents,
            priority: .high,
            daysBeforeDeparture: 5
        ))
        
        // Packing (High priority, 3 days before)
        items.append(ChecklistItem(
            title: "Weather-appropriate clothing packed",
            category: .packing,
            priority: .high,
            daysBeforeDeparture: 3
        ))
        
        items.append(ChecklistItem(
            title: "Essential toiletries packed",
            category: .packing,
            priority: .high,
            daysBeforeDeparture: 2
        ))
        
        items.append(ChecklistItem(
            title: "Chargers and adapters packed",
            category: .technology,
            priority: .high,
            daysBeforeDeparture: 2
        ))
        
        // Health (Critical, 1 week before)
        items.append(ChecklistItem(
            title: "Prescription medications refilled",
            category: .health,
            priority: .critical,
            daysBeforeDeparture: 7
        ))
        
        items.append(ChecklistItem(
            title: "Vaccinations up to date",
            category: .health,
            priority: .critical,
            daysBeforeDeparture: 14
        ))
        
        items.append(ChecklistItem(
            title: "First aid kit prepared",
            category: .health,
            priority: .medium,
            daysBeforeDeparture: 3
        ))
        
        // Technology (Medium priority, 2 days before)
        items.append(ChecklistItem(
            title: "Phone unlocked for international use",
            category: .technology,
            priority: .high,
            daysBeforeDeparture: 3
        ))
        
        items.append(ChecklistItem(
            title: "Offline maps downloaded",
            category: .technology,
            priority: .medium,
            daysBeforeDeparture: 2
        ))
        
        items.append(ChecklistItem(
            title: "Important documents scanned/photographed",
            category: .technology,
            priority: .high,
            daysBeforeDeparture: 1
        ))
        
        // Transportation (High priority, varies)
        items.append(ChecklistItem(
            title: "Airport transportation arranged",
            category: .transportation,
            priority: .high,
            daysBeforeDeparture: 3
        ))
        
        items.append(ChecklistItem(
            title: "Flight check-in completed",
            category: .transportation,
            priority: .critical,
            daysBeforeDeparture: 1
        ))
        
        // Accommodation (High priority, 1 week before)
        items.append(ChecklistItem(
            title: "Hotel reservations confirmed",
            category: .accommodation,
            priority: .high,
            daysBeforeDeparture: 7
        ))
        
        items.append(ChecklistItem(
            title: "Check-in times noted",
            category: .accommodation,
            priority: .medium,
            daysBeforeDeparture: 3
        ))
        
        // Communication (Medium priority, 1 day before)
        items.append(ChecklistItem(
            title: "Emergency contacts updated",
            category: .communication,
            priority: .high,
            daysBeforeDeparture: 2
        ))
        
        items.append(ChecklistItem(
            title: "Bank/credit card travel notifications set",
            category: .communication,
            priority: .high,
            daysBeforeDeparture: 3
        ))
        
        // Emergency (Critical, 1 day before)
        items.append(ChecklistItem(
            title: "Emergency contact information accessible",
            category: .emergency,
            priority: .critical,
            daysBeforeDeparture: 1
        ))
        
        items.append(ChecklistItem(
            title: "Travel itinerary shared with family/friends",
            category: .emergency,
            priority: .high,
            daysBeforeDeparture: 1
        ))
        
        return items
    }
    
    func getItemsForDay(_ daysBeforeDeparture: Int, from items: [ChecklistItem]) -> [ChecklistItem] {
        return items.filter { $0.daysBeforeDeparture == daysBeforeDeparture }
    }
    
    func getItemsByCategory(_ category: ChecklistItem.ChecklistCategory, from items: [ChecklistItem]) -> [ChecklistItem] {
        return items.filter { $0.category == category }
    }
    
    func getItemsByPriority(_ priority: ChecklistItem.ChecklistPriority, from items: [ChecklistItem]) -> [ChecklistItem] {
        return items.filter { $0.priority == priority }
    }
}
