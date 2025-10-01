# Nepali Calendar App

A comprehensive Nepali calendar Flutter application with festivals, events, and date conversion features.

## Features

### 📅 Calendar Features
- **Interactive Nepali Calendar** - Navigate through months and years
- **Today's Date Display** - Both Nepali and English dates
- **Festival Indicators** - Visual markers for festivals and holidays
- **Date Selection** - Tap to select any date

### 🎉 Festivals & Holidays
- **Complete Festival Database** - All major Nepali festivals
- **Public Holiday Marking** - Clear indication of government holidays
- **Festival Details** - Name and description in Nepali
- **Holiday Calendar** - Year-round festival information

### 🔄 Date Conversion
- **Bidirectional Conversion** - Nepali ↔ English date conversion
- **Real-time Updates** - Instant conversion results
- **Quick Conversions** - Preset buttons for common dates
- **Accurate Calculations** - Using nepali_utils library

### 📝 Personal Events
- **Event Management** - Add, edit, delete personal events
- **Color Coding** - Organize events with different colors
- **Event Reminders** - Local notifications for events
- **Event History** - Track all your important dates

### 🔔 Notifications
- **Festival Reminders** - Get notified about upcoming festivals
- **Event Alerts** - Personal event notifications
- **Daily Reminders** - Optional daily calendar notifications

### 🎨 UI/UX Features
- **Nepali Font Support** - Beautiful Devanagari text rendering
- **Dark/Light Theme** - Automatic theme switching
- **Responsive Design** - Works on all screen sizes
- **Intuitive Navigation** - Easy-to-use bottom navigation

## Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd nepali-calendar
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## Dependencies

- `nepali_utils: ^3.0.5` - Nepali date calculations
- `flutter_local_notifications: ^16.1.0` - Local notifications
- `table_calendar: ^3.0.9` - Calendar widget
- `hive: ^2.2.3` - Local storage
- `flutter_bloc: ^8.1.3` - State management

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   └── nepali_date_model.dart
├── screens/                  # App screens
│   ├── home_screen.dart
│   ├── date_converter_screen.dart
│   └── events_screen.dart
├── widgets/                  # Reusable widgets
│   ├── calendar_widget.dart
│   ├── today_info_widget.dart
│   └── festivals_widget.dart
├── services/                 # Services
│   └── notification_service.dart
└── utils/                    # Utilities
    ├── app_theme.dart
    └── nepali_festivals.dart
```

## Features in Detail

### Calendar Widget
- Monthly view with Nepali dates
- Festival and holiday indicators
- Today's date highlighting
- Date selection functionality

### Date Converter
- Convert Nepali dates to English
- Convert English dates to Nepali
- Quick conversion buttons
- Accurate BS/AD conversion

### Events Management
- Create personal events
- Edit existing events
- Delete events
- Color-coded organization
- Local storage persistence

### Notifications
- Festival reminders
- Event notifications
- Customizable timing
- Local notification system

## Customization

### Adding New Festivals
Edit `lib/utils/nepali_festivals.dart` to add new festivals:

```dart
'month-day': [Festival(name: 'Festival Name', description: 'Description', isPublicHoliday: true)],
```

### Changing Theme
Modify `lib/utils/app_theme.dart` to customize colors and fonts.

### Adding Languages
The app supports Nepali and English. Additional languages can be added through internationalization.

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Acknowledgments

- `nepali_utils` package for accurate Nepali date calculations
- Flutter team for the amazing framework
- Nepali community for festival information