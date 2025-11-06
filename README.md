# easyflight

A new Flutter project.

## Getting Started

### Features

| Screen                              | Description                                                                                                                                                                   |
| :---------------------------------- | :---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **1️⃣ Home Screen (Search Flight)** | Dropdowns for “From”, “To”, date picker, passenger & class fields. Search button navigates to SearchFlightsPage. “Special Offers” section below with horizontal scroll cards. |
| **2️⃣ Search Flights Screen**       | Shows mock flight list (using `FlightModel`). Each flight card has airline, price, time, airports. Tap → `FlightDetailsPage`.                                                 |
| **3️⃣ Flight Details Screen**       | Detailed info: baggage, refund, insurance. Continue → Booking Page.                                                                                                           |
| **4️⃣ Booking Screen**              | Passenger form (name, email, phone, passport). Continue → Payment Confirmation Page.                                                                                          |
| **5️⃣ Payment Screen**              | Flight summary, fare breakdown, choose payment method, Pay Now → E-Ticket.                                                                                                    |
| **6️⃣ E-Ticket Screen**             | Shows booking ID, seat, flight info, and mock barcode image + share button.                                                                                                   |


### Design Style

  Solid blue app bars
  White rounded containers
  Consistent card shadows and rounded corners
  Smooth page transitions (Fade + Slide)
  Dark mode supported (ThemeMode.system)

### Technical Notes




A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
