# Flight Search Demo Instructions

## Running the Complete Flow

### Prerequisites
- Xcode 15.0 or later
- iOS 17.0+ Simulator or Device

### Steps to Run the Demo

1. **Open the Project**
   ```bash
   cd FlightSearch
   open Package.swift
   ```
   This will open the project in Xcode.

2. **Select the Example Scheme**
   - In Xcode, select the "FlightSearchExample" scheme
   - Choose an iPhone simulator (e.g., iPhone 15 Pro)

3. **Build and Run**
   - Press `Cmd + R` or click the Play button
   - Wait for the app to build and launch

### Complete Flow Walkthrough

#### Step 1: Initial Screen
- App launches showing "Book a flight" screen
- Trip type picker showing "One way", "Return", "Multi-city"
- Route card with "From" and "To" fields

#### Step 2: Select One-Way Trip
- Trip type is already set to "One way" by default
- Description reads "One-way journey"

#### Step 3: Choose Departure Airport
1. Tap on "From" field
2. Airport selection sheet appears
3. Search or scroll to select (e.g., "SFO - San Francisco")
4. Tap to confirm

#### Step 4: Choose Arrival Airport
1. Tap on "To" field
2. Airport selection sheet appears
3. Search or scroll to select (e.g., "LAX - Los Angeles")
4. Tap to confirm

#### Step 5: Search Flights
1. Tap the red "Search flights" button
2. Route confirmation appears showing the selected airports
3. Flight list modal sheet slides up

#### Step 6: View Flight Results
The flight list displays:
- **Header**: Route summary (SFO → LAX), trip type, and flight count
- **5 Flight Cards**, each showing:
  - Airline name and flight number
  - Price and available seats
  - Departure time (left)
  - Flight duration with airplane icon (center)
  - Arrival time (right)
  - "Select Flight" button

#### Step 7: Interaction Options
- Scroll through the 5 available flights
- Each card shows different:
  - Airlines (United, Delta, American, Southwest, JetBlue)
  - Times (starting from 06:00 with 3-hour intervals)
  - Prices (ranging from ~$199 to $399)
  - Duration (2-4 hours)
- Tap "Close" to dismiss and return to search screen
- Tap "Select Flight" on any card (placeholder action for now)

### Recording the Demo

To create a video recording:

#### Using Xcode Simulator
1. Launch the app in simulator
2. Use QuickTime Player on Mac:
   - File → New Screen Recording
   - Click the down arrow next to record button
   - Select the simulator window
   - Click record and perform the flow
   - Click stop when done

#### Using Physical Device
1. Enable Screen Recording in Control Center
2. Launch the app
3. Start screen recording
4. Perform the complete flow
5. Stop recording
6. Find video in Photos app

### Expected Behavior

✅ **Successful Flow:**
- Smooth transitions between screens
- Airport selection sheets appear and dismiss
- Flight list modal appears after search
- All 5 flights display with proper formatting
- Times, prices, and durations are visible
- Dark mode works correctly (try switching in Settings)

### Testing Dark Mode

1. While app is running, open Settings app on simulator
2. Go to Developer → Dark Appearance
3. Toggle on
4. Return to FlightSearchExample
5. Observe dark theme colors:
   - Dark background
   - Light text
   - Red accent color maintained

## Screenshots to Capture

1. Initial search screen (empty)
2. Airport selection sheet
3. Search screen with selected airports
4. Flight list header
5. Flight card detail
6. Full flight list scrolled
7. Dark mode variant

## Notes

- Currently uses mock data (5 sample flights)
- Times are based on current date at 06:00, 09:00, 12:00, 15:00, 18:00
- Prices range from $199-$399 USD
- All flight actions are placeholders for future implementation
