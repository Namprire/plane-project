import Foundation
import Combine

class JetLagCalculator: ObservableObject {
    func calculateJetLagWindows(for plan: TravelPlan) -> [JetLagWindow] {
        var windows: [JetLagWindow] = []
        
        // Calculate time difference
        let timeDifference = calculateTimeDifference(
            from: plan.departureTimeZone,
            to: plan.arrivalTimeZone
        )
        
        // Generate windows for 7 days before departure
        let startDate = Calendar.current.date(byAdding: .day, value: -7, to: plan.departureDate) ?? plan.departureDate
        
        for dayOffset in 0..<7 {
            guard let currentDate = Calendar.current.date(byAdding: .day, value: dayOffset, to: startDate) else { continue }
            
            let daysUntilDeparture = 7 - dayOffset
            
            if daysUntilDeparture >= 3 {
                // Early preparation phase
                windows.append(contentsOf: generateEarlyPhaseWindows(for: currentDate, timeDifference: timeDifference))
            } else if daysUntilDeparture >= 1 {
                // Pre-departure phase
                windows.append(contentsOf: generatePreDepartureWindows(for: currentDate, timeDifference: timeDifference))
            } else {
                // Departure day
                windows.append(contentsOf: generateDepartureDayWindows(for: currentDate, plan: plan))
            }
        }
        
        return windows
    }
    
    private func calculateTimeDifference(from departureTZ: String, to arrivalTZ: String) -> Int {
        // Simplified timezone calculation (in real app, use TimeZone)
        let timezoneMap: [String: Int] = [
            "JST": 9, "PST": -8, "EST": -5, "GMT": 0, "CET": 1
        ]
        
        let departureOffset = timezoneMap[departureTZ] ?? 0
        let arrivalOffset = timezoneMap[arrivalTZ] ?? 0
        
        return arrivalOffset - departureOffset
    }
    
    private func generateEarlyPhaseWindows(for date: Date, timeDifference: Int) -> [JetLagWindow] {
        var windows: [JetLagWindow] = []
        
        // Sleep window: 10 PM - 6 AM local time
        if let sleepStart = Calendar.current.date(bySettingHour: 22, minute: 0, second: 0, of: date),
           let sleepEnd = Calendar.current.date(byAdding: .hour, value: 8, to: sleepStart) {
            windows.append(JetLagWindow(
                date: date,
                startTime: sleepStart,
                endTime: sleepEnd,
                type: .sleep,
                description: "Maintain regular sleep schedule"
            ))
        }
        
        // Light exposure: 6 AM - 10 PM
        if let lightStart = Calendar.current.date(bySettingHour: 6, minute: 0, second: 0, of: date),
           let lightEnd = Calendar.current.date(bySettingHour: 22, minute: 0, second: 0, of: date) {
            windows.append(JetLagWindow(
                date: date,
                startTime: lightStart,
                endTime: lightEnd,
                type: .lightExposure,
                description: "Get natural light exposure"
            ))
        }
        
        return windows
    }
    
    private func generatePreDepartureWindows(for date: Date, timeDifference: Int) -> [JetLagWindow] {
        var windows: [JetLagWindow] = []
        
        // Gradually shift sleep schedule
        let shiftHours = min(timeDifference / 2, 2) // Max 2 hours shift per day
        
        if let sleepStart = Calendar.current.date(bySettingHour: 22 - shiftHours, minute: 0, second: 0, of: date),
           let sleepEnd = Calendar.current.date(byAdding: .hour, value: 8, to: sleepStart) {
            windows.append(JetLagWindow(
                date: date,
                startTime: sleepStart,
                endTime: sleepEnd,
                type: .sleep,
                description: "Gradually shift sleep schedule"
            ))
        }
        
        return windows
    }
    
    private func generateDepartureDayWindows(for date: Date, plan: TravelPlan) -> [JetLagWindow] {
        var windows: [JetLagWindow] = []
        
        // Departure day: avoid sleep during flight time
        if let flightStart = Calendar.current.date(bySettingHour: 10, minute: 0, second: 0, of: date),
           let flightEnd = Calendar.current.date(byAdding: .hour, value: Int(plan.flightDuration), to: flightStart) {
            windows.append(JetLagWindow(
                date: date,
                startTime: flightStart,
                endTime: flightEnd,
                type: .avoidSleep,
                description: "Stay awake during flight"
            ))
        }
        
        return windows
    }
}
