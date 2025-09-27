import Foundation
import Combine

class LanguageManager: ObservableObject {
    @Published var isJapanese: Bool = false
    
    init() {
        // Load from UserDefaults
        self.isJapanese = UserDefaults.standard.bool(forKey: "isJapanese")
    }
    
    func toggleLanguage() {
        isJapanese.toggle()
        UserDefaults.standard.set(isJapanese, forKey: "isJapanese")
    }
    
    func localizedString(_ key: String) -> String {
        if isJapanese {
            return japaneseStrings[key] ?? key
        } else {
            return englishStrings[key] ?? key
        }
    }
    
    private let englishStrings: [String: String] = [
        "advisor_title": "Travel Advisor",
        "checklist_title": "Smart Checklist",
        "jetlag_title": "Jet-Lag Coach",
        "departure_date": "Departure Date",
        "arrival_date": "Arrival Date",
        "timezone_from": "From Timezone",
        "timezone_to": "To Timezone",
        "generate_plan": "Generate Plan",
        "export_calendar": "Export to Calendar",
        "sleep_windows": "Sleep Windows",
        "light_windows": "Light Exposure",
        "avoid_sleep": "Avoid Sleep",
        "avoid_light": "Avoid Light",
        "documents": "Documents",
        "packing": "Packing",
        "health": "Health",
        "technology": "Technology",
        "transportation": "Transportation",
        "accommodation": "Accommodation",
        "communication": "Communication",
        "emergency": "Emergency",
        "critical": "Critical",
        "high": "High",
        "medium": "Medium",
        "low": "Low"
    ]
    
    private let japaneseStrings: [String: String] = [
        "advisor_title": "旅行アドバイザー",
        "checklist_title": "スマートチェックリスト",
        "jetlag_title": "時差ボケコーチ",
        "departure_date": "出発日",
        "arrival_date": "到着日",
        "timezone_from": "出発地のタイムゾーン",
        "timezone_to": "到着地のタイムゾーン",
        "generate_plan": "プラン生成",
        "export_calendar": "カレンダーにエクスポート",
        "sleep_windows": "睡眠時間",
        "light_windows": "光曝露",
        "avoid_sleep": "睡眠回避",
        "avoid_light": "光回避",
        "documents": "書類",
        "packing": "荷造り",
        "health": "健康",
        "technology": "テクノロジー",
        "transportation": "交通",
        "accommodation": "宿泊",
        "communication": "通信",
        "emergency": "緊急時",
        "critical": "重要",
        "high": "高",
        "medium": "中",
        "low": "低"
    ]
}
