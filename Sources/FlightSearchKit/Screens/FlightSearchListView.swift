import SwiftUI

public struct FlightSearchListView: View {
    let route: ConfirmedRoute
    let flights: [Flight]
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dismiss) private var dismiss
    
    private var colors: FlightSearchColors { FlightSearchColors(scheme: colorScheme) }
    
    public init(route: ConfirmedRoute, flights: [Flight]) {
        self.route = route
        self.flights = flights
    }
    
    public var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    routeHeader
                    
                    if flights.isEmpty {
                        emptyState
                    } else {
                        flightsList
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                .padding(.bottom, 32)
            }
            .background(colors.canvas.ignoresSafeArea())
            .navigationTitle("Available Flights")
            .flightSearchInlineNavigationTitle()
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") {
                        dismiss()
                    }
                }
            }
        }
    }
    
    private var routeHeader: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(route.origin.iataCode)
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                        .foregroundStyle(colors.primaryText)
                    Text(route.origin.city)
                        .font(.subheadline)
                        .foregroundStyle(colors.secondaryText)
                }
                
                Image(systemName: "arrow.right")
                    .font(.title2)
                    .foregroundStyle(colors.accent)
                    .padding(.horizontal, 8)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(route.destination.iataCode)
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                        .foregroundStyle(colors.primaryText)
                    Text(route.destination.city)
                        .font(.subheadline)
                        .foregroundStyle(colors.secondaryText)
                }
                
                Spacer()
            }
            
            HStack {
                Label(route.tripType.title, systemImage: "airplane")
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(colors.accent)
                Spacer()
                Text("\(flights.count) flights found")
                    .font(.subheadline)
                    .foregroundStyle(colors.secondaryText)
            }
        }
        .padding(20)
        .background(colors.card, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .shadow(color: .black.opacity(colorScheme == .dark ? 0.25 : 0.06), radius: 16, y: 6)
    }
    
    private var flightsList: some View {
        VStack(spacing: 16) {
            ForEach(flights) { flight in
                FlightCard(flight: flight, colors: colors)
            }
        }
    }
    
    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "airplane.departure")
                .font(.system(size: 60))
                .foregroundStyle(colors.secondaryText.opacity(0.5))
            Text("No flights found")
                .font(.title3.weight(.semibold))
                .foregroundStyle(colors.primaryText)
            Text("Try adjusting your search criteria")
                .font(.subheadline)
                .foregroundStyle(colors.secondaryText)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 60)
    }
}

struct FlightCard: View {
    let flight: Flight
    let colors: FlightSearchColors
    @Environment(\.colorScheme) private var colorScheme
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(flight.airline)
                        .font(.headline)
                        .foregroundStyle(colors.primaryText)
                    Text(flight.flightNumber)
                        .font(.subheadline)
                        .foregroundStyle(colors.secondaryText)
                }
                Spacer()
                VStack(alignment: .trailing, spacing: 4) {
                    Text(flight.formattedPrice)
                        .font(.title3.weight(.bold))
                        .foregroundStyle(colors.accent)
                    Text("\(flight.availableSeats) seats")
                        .font(.caption)
                        .foregroundStyle(colors.secondaryText)
                }
            }
            
            Divider()
                .background(colors.secondaryText.opacity(0.2))
            
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(flight.departureTimeFormatted)
                        .font(.system(size: 24, weight: .semibold, design: .rounded))
                        .foregroundStyle(colors.primaryText)
                    Text("Departure")
                        .font(.caption)
                        .foregroundStyle(colors.secondaryText)
                }
                
                Spacer()
                
                VStack(spacing: 4) {
                    Image(systemName: "airplane")
                        .font(.caption)
                        .foregroundStyle(colors.accent)
                    Text(flight.formattedDuration)
                        .font(.caption)
                        .foregroundStyle(colors.secondaryText)
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 4) {
                    Text(flight.arrivalTimeFormatted)
                        .font(.system(size: 24, weight: .semibold, design: .rounded))
                        .foregroundStyle(colors.primaryText)
                    Text("Arrival")
                        .font(.caption)
                        .foregroundStyle(colors.secondaryText)
                }
            }
            
            Button(action: {}) {
                Text("Select Flight")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(colors.accent, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
            .buttonStyle(.plain)
        }
        .padding(16)
        .background(colors.card, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .shadow(color: .black.opacity(colorScheme == .dark ? 0.25 : 0.06), radius: 12, y: 4)
    }
}

#Preview("With Flights") {
    let origin = Airport(iataCode: "SFO", name: "San Francisco International", city: "San Francisco")
    let destination = Airport(iataCode: "LAX", name: "Los Angeles International", city: "Los Angeles")
    let route = ConfirmedRoute(tripType: .oneWay, origin: origin, destination: destination)
    let flights = FlightSearchService.searchFlights(from: origin, to: destination)
    
    return FlightSearchListView(route: route, flights: flights)
}

#Preview("Empty State") {
    let origin = Airport(iataCode: "SFO", name: "San Francisco International", city: "San Francisco")
    let destination = Airport(iataCode: "LAX", name: "Los Angeles International", city: "Los Angeles")
    let route = ConfirmedRoute(tripType: .oneWay, origin: origin, destination: destination)
    
    return FlightSearchListView(route: route, flights: [])
}

#Preview("Dark Mode") {
    let origin = Airport(iataCode: "SFO", name: "San Francisco International", city: "San Francisco")
    let destination = Airport(iataCode: "LAX", name: "Los Angeles International", city: "Los Angeles")
    let route = ConfirmedRoute(tripType: .oneWay, origin: origin, destination: destination)
    let flights = FlightSearchService.searchFlights(from: origin, to: destination)
    
    return FlightSearchListView(route: route, flights: flights)
        .preferredColorScheme(.dark)
}
