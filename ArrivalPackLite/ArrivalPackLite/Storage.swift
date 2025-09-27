import Foundation
import Combine

@MainActor
class Storage: ObservableObject {
    @Published var hotelName: String = ""
    @Published var jpAddress: String = ""
    @Published var enAddress: String = ""
    @Published var phone: String = ""

    private let userDefaults = UserDefaults.standard
    private let hotelNameKey = "hotelName"
    private let jpAddressKey = "jpAddress"
    private let enAddressKey = "enAddress"
    private let phoneKey = "phone"

    init() { loadData() }

    func loadData() {
        hotelName = userDefaults.string(forKey: hotelNameKey) ?? ""
        jpAddress = userDefaults.string(forKey: jpAddressKey) ?? ""
        enAddress = userDefaults.string(forKey: enAddressKey) ?? ""
        phone = userDefaults.string(forKey: phoneKey) ?? ""
    }

    func save() {
        userDefaults.set(hotelName, forKey: hotelNameKey)
        userDefaults.set(jpAddress, forKey: jpAddressKey)
        userDefaults.set(enAddress, forKey: enAddressKey)
        userDefaults.set(phone, forKey: phoneKey)
    }
}
