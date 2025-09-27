import Foundation

struct ChecklistItem: Identifiable, Codable {
    let id = UUID()
    var title: String
    var isCompleted: Bool = false
    var category: ChecklistCategory
    var priority: ChecklistPriority
    var daysBeforeDeparture: Int // When to show this item
    
    enum ChecklistCategory: String, CaseIterable, Codable {
        case documents = "Documents"
        case packing = "Packing"
        case health = "Health"
        case technology = "Technology"
        case transportation = "Transportation"
        case accommodation = "Accommodation"
        case communication = "Communication"
        case emergency = "Emergency"
    }
    
    enum ChecklistPriority: String, CaseIterable, Codable {
        case critical = "Critical"
        case high = "High"
        case medium = "Medium"
        case low = "Low"
    }
}

struct JetLagWindow: Identifiable, Codable {
    let id = UUID()
    var date: Date
    var startTime: Date
    var endTime: Date
    var type: WindowType
    var description: String
    
    enum WindowType: String, CaseIterable, Codable {
        case sleep = "Sleep"
        case avoidSleep = "Avoid Sleep"
        case lightExposure = "Light Exposure"
        case avoidLight = "Avoid Light"
    }
}

struct TravelPlan: Codable {
    var departureDate: Date
    var arrivalDate: Date
    var departureTimeZone: String
    var arrivalTimeZone: String
    var flightDuration: TimeInterval // in hours
}
