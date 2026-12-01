import Foundation

enum FlightSearchService {
    static func searchFlights(from origin: Airport, to destination: Airport) -> [Flight] {
        let airlines = ["United Airlines", "Delta Air Lines", "American Airlines", "Southwest Airlines", "JetBlue Airways"]
        let baseTime = Calendar.current.startOfDay(for: Date())
        
        return (0..<5).map { index in
            let departureOffset = TimeInterval((6 + index * 3) * 3600)
            let departureTime = baseTime.addingTimeInterval(departureOffset)
            
            let durationBase: TimeInterval = 7200
            let durationVariation = TimeInterval(index * 1800)
            let duration = durationBase + durationVariation
            
            let arrivalTime = departureTime.addingTimeInterval(duration)
            
            let basePrice = Decimal(199 + index * 50)
            let priceVariation = Decimal(Int.random(in: 0...99))
            let price = basePrice + priceVariation
            
            return Flight(
                id: UUID().uuidString,
                airline: airlines[index % airlines.count],
                flightNumber: "\(["UA", "DL", "AA", "WN", "B6"][index % 5])\(1000 + index * 111)",
                departureTime: departureTime,
                arrivalTime: arrivalTime,
                duration: duration,
                price: price,
                currency: "USD",
                availableSeats: Int.random(in: 5...150)
            )
        }
    }
}
