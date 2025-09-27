import Foundation

class ICSWriter {
    func generateICS(from windows: [JetLagWindow], title: String = "Jet-Lag Schedule") -> String {
        var icsContent = ""
        
        // ICS Header
        icsContent += "BEGIN:VCALENDAR\n"
        icsContent += "VERSION:2.0\n"
        icsContent += "PRODID:-//ArrivalPackLite//Jet-Lag Coach//EN\n"
        icsContent += "CALSCALE:GREGORIAN\n"
        icsContent += "METHOD:PUBLISH\n"
        
        // Add each window as a calendar event
        for window in windows {
            icsContent += generateEvent(for: window)
        }
        
        // ICS Footer
        icsContent += "END:VCALENDAR\n"
        
        return icsContent
    }
    
    private func generateEvent(for window: JetLagWindow) -> String {
        var event = ""
        
        event += "BEGIN:VEVENT\n"
        event += "UID:\(window.id.uuidString)@arrivalpacklite.com\n"
        event += "DTSTAMP:\(formatDateForICS(Date()))\n"
        event += "DTSTART:\(formatDateForICS(window.startTime))\n"
        event += "DTEND:\(formatDateForICS(window.endTime))\n"
        event += "SUMMARY:\(window.type.rawValue) - \(window.description)\n"
        event += "DESCRIPTION:\(window.description)\n"
        event += "CATEGORIES:\(window.type.rawValue)\n"
        event += "STATUS:CONFIRMED\n"
        event += "END:VEVENT\n"
        
        return event
    }
    
    private func formatDateForICS(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyyMMdd'T'HHmmss'Z'"
        formatter.timeZone = TimeZone(abbreviation: "UTC")
        return formatter.string(from: date)
    }
    
    func saveICSToDocuments(_ icsContent: String, filename: String = "jetlag_schedule.ics") -> URL? {
        guard let documentsPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
            return nil
        }
        
        let fileURL = documentsPath.appendingPathComponent(filename)
        
        do {
            try icsContent.write(to: fileURL, atomically: true, encoding: .utf8)
            return fileURL
        } catch {
            print("Error saving ICS file: \(error)")
            return nil
        }
    }
}
