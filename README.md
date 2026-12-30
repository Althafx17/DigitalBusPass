# DigiPass Digital Bus Pass

DigiPass is a Flutter-based digital bus pass management system for colleges and transport operations. It connects students and bus staff with a remote backend over HTTP and provides a digital pass, attendance, payment, complaint, notification, location tracking, QR scanning, and emergency workflows.

The app supports two primary user roles:

- **Student**: manages a digital pass, views profile and balance, makes payments, marks attendance, tracks the bus, submits complaints/refund requests, and receives notifications.
- **Bus staff**: views assigned students, scans student QR codes, records attendance, accesses student information, sends notifications, and submits or reviews complaints.

> **Backend required:** This repository contains the Flutter client only. It requires a compatible HTTP backend to provide the login, registration, profile, payment, attendance, location, complaint, and notification endpoints described below.

## Features

### Student module

- Student registration with college, route, and bus-stop selection
- Username/password login
- Student profile view
- Digital QR pass
- Attendance calendar
- Bus route and live location access
- Bus fare/balance and trip information
- 20-day and 40-day payment packages
- Payment processing through Razorpay
- Student complaints and admin replies
- Refund requests
- Notifications
- Emergency/shake detection workflow

### Bus staff module

- Staff login
- Student list and profile search
- Assigned bus and route access
- QR code scanning for student verification
- Attendance recording
- Staff complaints
- Staff notification viewing and sending
- Staff location updates
- Emergency response handling

## Module map

| Module | Main file | Description |
|---|---|---|
| Backend configuration | `lib/ipset.dart` | Stores the backend IP/URL in `SharedPreferences` |
| Authentication | `lib/login.dart` | Student/staff login and role routing |
| Student registration | `lib/reg.dart` | Creates student accounts and loads routes/stops |
| Student home | `lib/home.dart` | Student dashboard, balance, attendance, navigation, and bus tracking |
| Student profile | `lib/view_prof_new.dart`, `lib/viewprofile.dart` | Displays student details and pass-related data |
| Digital QR pass | `lib/QR.dart` | Displays the student's profile and generated QR pass |
| QR attendance scanner | `lib/QrScan.dart`, `lib/viewstuddemo.dart` | Staff view for students and QR-based attendance |
| Staff home | `lib/Staffhome.dart` | Staff dashboard and student list |
| Attendance | `lib/calender.dart` | Student attendance calendar |
| Payment | `lib/payment.dart`, `lib/Paymentprocess.dart` | Package selection and Razorpay payment flow |
| Bus location | `lib/location_service.dart`, `lib/location.dart`, `lib/track.dart`, `lib/map.dart` | Location updates, bus tracking, maps, and weather/location features |
| Student complaints | `lib/sstudsendcomplaint.dart`, `lib/sendcomplaints.dart` | Submit complaints, view replies, and request refunds |
| Staff complaints | `lib/staffsendcomplaint.dart` | Submit and view staff complaints |
| Notifications | `lib/viewnotification.dart`, `lib/staffviewnotification.dart` | User notification views |
| Staff notifications | `lib/staffsendnoti.dart` | Send staff notifications |
| Registration utilities | `lib/Registration.dart`, `lib/regi.dart`, `lib/regiroute.dart` | Additional registration components |

## Technology stack

- Flutter and Dart
- Material UI
- Shared Preferences for local session/configuration data
- HTTP package for REST API communication
- Razorpay for payments
- QR code scanner
- Geolocator and geocoding
- Image picker
- Local notifications
- URL launcher
- Google Maps external navigation
- Shake/device sensor support for emergency detection

## Project structure

```text
lib/
  main.dart                 # Application entry point
  ipset.dart                # Backend server configuration
  login.dart                # Login and role routing
  reg.dart                  # Student registration
  home.dart                 # Student dashboard
  Staffhome.dart            # Staff dashboard
  QR.dart                   # Student QR pass
  QrScan.dart               # QR attendance scanning
  calender.dart             # Attendance calendar
  payment.dart              # Payment workflow
  location_service.dart     # Location and emergency handling
  sstudsendcomplaint.dart   # Student complaints/refunds
  staffsendcomplaint.dart   # Staff complaints
  viewnotification.dart     # Student notifications
  staffsendnoti.dart        # Staff notifications
android/                    # Android platform project
ios/                        # iOS platform project
web/                        # Web platform project
windows/                    # Windows platform project
linux/                      # Linux platform project
macos/                      # macOS platform project
test/                       # Flutter widget tests
```

## Prerequisites

Install the following before running the app:

- Flutter SDK with a compatible Dart SDK
- Android Studio or VS Code
- Android SDK and an Android emulator or physical device
- A compatible backend server
- Network access between the device and backend

The app's declared Dart constraint is `>=3.1.0 <4.0.0`. For Android builds, the project currently declares `minSdkVersion 20`.

Verify the local environment:

```powershell
flutter doctor -v
flutter --version
```

## Backend configuration

When the app starts, [lib/main.dart](lib/main.dart) opens [lib/ipset.dart](lib/ipset.dart). Enter the backend computer or server address without `http://` and without a trailing path.

Examples:

- Emulator connecting to the host machine: `10.0.2.2`
- Physical phone on the same Wi-Fi network: `192.168.1.25`
- Accessible server: `example-server-ip`

The app constructs these URLs:

```text
http://<ip-address>:8000/
http://<ip-address>:8000
```

The value is saved in `SharedPreferences` under:

- `url`: API base URL ending in `/`
- `imgurl`: image base URL
- `imgurl2`: image base URL
- `lid`: logged-in user login ID
- `type`: `students` or `busstaff`

The backend must listen on port `8000` and expose the API endpoints used by the client. For development, ensure that:

- the device and backend are on the same network
- the backend firewall allows port `8000`
- HTTP cleartext traffic is permitted by the backend/device configuration
- any media URLs returned by the backend are reachable from the app

## Backend API endpoints

The client calls the following endpoint names. Exact request and response formats must match the existing Dart implementations.

| Endpoint | Purpose |
|---|---|
| `android_login` | Login and role identification |
| `android_register` | Student registration |
| `android_view_bus_route` | Load available bus routes |
| `android_view_bus_stop` | Load stops for a route |
| `student_view_profile` | Student profile and pass details |
| `displaybalance` | Student trips and balance |
| `stud_view_map` | Bus location coordinates |
| `view_students` | Student list for staff |
| `staff_mark_attendance` | QR-based staff attendance |
| `updatelocation` | Staff/student location updates |
| `insert_emergency` | Emergency report |
| `sendpayment` | Payment record |
| `student_add_payment` | Alternative payment recording |
| `send_refund_request` | Student refund request |
| `student_send_complaint` | Student complaint submission |
| `stud_send_complaint` | Alternative student complaint submission |
| `staff_send_complaint` | Staff complaint submission |
| `staff_view_complaints` | Complaint list |
| `staff_view_reply` | Complaint replies |
| `viewnotification` / `staff_view_staffnotification` | Notification lists |
| `staff_send_notification` | Send notification |
| `get_weather` | Location weather data |
| `em_update_user_request` | Emergency tracking request |
| `/add_post` | Registration/additional post API |

Implementations, database schema, migrations, and server configuration are not included in this repository.

## Setup and installation

1. Clone the repository:

```powershell
git clone https://github.com/Althafx17/DigitalBusPass.git
cd DigitalBusPass
```

2. Install Flutter dependencies:

```powershell
flutter pub get
```

3. Start the compatible backend on port `8000`.

4. List available devices:

```powershell
flutter devices
```

5. Run the app:

```powershell
flutter run
```

For a specific device:

```powershell
flutter run -d <device-id>
```

## Running on Android

Android is the primary target environment.

1. Enable USB debugging or start an Android emulator.
2. Run:

```powershell
flutter run -d android
```

Or open `android/` in Android Studio and run the app module.

At first use, allow the following runtime permissions when prompted:

- Camera: QR scanning
- Location: location tracking and emergency features
- Notifications: local notifications
- Image/gallery access: profile or registration image selection

For a physical phone, enter the backend computer's LAN IP in the DigiPass server configuration screen. Do not enter `localhost` or `127.0.0.1` because those refer to the phone itself.

For an Android emulator, start by trying `10.0.2.2` as the backend host IP.

## Running on web

```powershell
flutter run -d chrome
```

Some mobile-only features require real hardware or Android/iOS and may be unavailable in Chrome, including QR camera scanning, sensors, notifications, geolocation behavior, and Razorpay checkout.

## Running on Windows

```powershell
flutter run -d windows
```

Windows support may use fewer mobile-specific features. Ensure the Visual Studio C++ desktop build tools are available.

## Running on Linux or macOS

Linux:

```bash
flutter run -d linux
```

macOS:

```bash
flutter run -d macos
```

The macOS and Linux runners are included, but Android is the recommended and fully targeted platform for this project.

## iOS

On macOS:

```bash
flutter pub get
cd ios
pod install
cd ..
flutter run -d ios
```

Update signing and required iOS usage descriptions in `ios/Runner/Info.plist` before requesting camera, photo library, location, or notification capabilities.

## User workflows

### Student login and dashboard

1. Enter the backend IP in the server configuration screen.
2. Open Sign Up or enter student credentials.
3. After login, DigiPass stores the login ID and opens the student dashboard.
4. Use the dashboard to open attendance, bus location, complaints, payments, notifications, profile, or QR pass.

### Student registration

1. Select Sign Up on the login screen.
2. Enter personal, account, and bus information.
3. Select the bus route and stop.
4. Attach a photo when supported by the backend.
5. Submit the registration request.

### Bus staff login

1. Configure the backend URL.
2. Enter staff credentials.
3. Staff login routes to the student and QR attendance interface.
4. Search students or scan a student's QR code to verify attendance.

### Payment

1. Open Payment from the student bottom navigation.
2. Select a 20-day or 40-day package.
3. Confirm the amount.
4. Complete Razorpay checkout.
5. Confirm that `sendpayment` has updated the backend balance.

> Before production use, replace the Razorpay test key and prefilled personal details in [lib/Paymentprocess.dart](lib/Paymentprocess.dart) with secure environment-specific values. Keep secret/server credentials out of the Flutter source.

## Permissions and external services

The app can use:

- Camera
- Location
- Device sensors
- Local notifications
- SMS/phone permissions in debug manifests
- Internet
- Google Maps browser navigation
- Razorpay

Phone and SMS permissions in the debug Android manifest may require Play Store declaration and justification before release. Review them before publishing.

## Debugging

Clean dependencies:

```powershell
flutter clean
flutter pub get
```

Run static analysis:

```powershell
flutter analyze
```

Run tests:

```powershell
flutter test
```

Build Android APK:

```powershell
flutter build apk
```

The APK is normally generated in:

```text
build/app/outputs/flutter-apk/app-release.apk
```

Build Android App Bundle:

```powershell
flutter build appbundle
```

### Common issues

**Connection refused or no response**

- Confirm the backend is running on port `8000`.
- Enter the backend LAN IP, not the phone's IP.
- Confirm the firewall allows port `8000`.
- On Android emulator, try `10.0.2.2`.

**QR scanner does not open**

- Grant camera permission.
- Use an Android/iOS device rather than unsupported desktop/web builds.

**Profile or QR images do not appear**

- Confirm `imgurl2` and returned media paths are reachable.
- Check that the image URL returned by the backend is valid.

**Login succeeds but profile fails**

- Confirm `lid` is returned by `android_login`.
- Confirm `student_view_profile` or `view_students` accepts the login ID.

**Razorpay payment fails**

- Use a valid test key.
- Verify Razorpay package configuration and Android API settings.
- Confirm payment amount and backend payment endpoints.

## Security before deployment

- Remove hardcoded personal contact and payment data.
- Replace the Razorpay test key with the intended production/test key configuration.
- Do not store passwords or access secrets in the app unless required and encrypted.
- Use HTTPS for production APIs.
- Add backend authentication and authorization for all role-specific endpoints.
- Validate uploaded images and student/staff input on the server.
- Configure release signing and an appropriate Android/iOS package identifier.
- Remove debug-only SMS, phone, and notification permissions if the features do not require them.

## Testing

The repository includes `test/widget_test.dart`. It can be run with:

```powershell
flutter test
```

Backend-dependent features should be tested with a running server, test accounts for both roles, and test data for routes, stops, students, payments, complaints, notifications, and attendance.

## Repository

- GitHub: https://github.com/Althafx17/DigitalBusPass
- Branch: `main`
- Project version: `1.0.0+1`
