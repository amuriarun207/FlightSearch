import Foundation

struct Flight: Identifiable, Hashable, Sendable {
    let id: String
    let airline: String
    let flightNumber: String
    let departureTime: Date
    let arrivalTime: Date
    let duration: TimeInterval
    let price: Decimal
    let currency: String
    let availableSeats: Int
    
    var formattedPrice: String {
        "\(currency) \(price)"
    }
    
    var formattedDuration: String {
        let hours = Int(duration) / 3600
        let minutes = (Int(duration) % 3600) / 60
        return "\(hours)h \(minutes)m"
    }
    
    var departureTimeFormatted: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: departureTime)
    }
    
    var arrivalTimeFormatted: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: arrivalTime)
    }
}
