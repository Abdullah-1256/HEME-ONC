# GetX Architecture Documentation

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── routes/
│   ├── app_routes.dart      # Route constants
│   └── app_pages.dart       # Route definitions and bindings
├── services/
│   └── navigation_service.dart  # Navigation helper
├── auth/
│   ├── login.dart           # Login UI
│   └── login_controller.dart # Login logic
├── home/
│   ├── home_screen.dart     # Home UI
│   └── home_controller.dart # Home logic
├── splash/
│   ├── splash_screen.dart   # Splash UI
│   └── splash_controller.dart # Splash logic
└── theme/
    └── app_colors.dart      # Theme colors
```

## Routing System

The app uses GetX's named routing system for clean navigation without tight coupling.

### Available Routes

- `/splash` - Splash screen (initial route)
- `/login` - Login screen
- `/home` - Home screen

### Navigation Usage

Navigate using route names:
```dart
Get.offNamed(AppRoutes.login);     // Replace current screen
Get.toNamed(AppRoutes.home);       // Push to screen
Get.back();                         // Go back
```

## State Management

### Controllers

Each screen has a corresponding controller that extends `GetxController`:

- **SplashController**: Manages splash screen logic and navigation timer
- **LoginController**: Manages login form and authentication state
- **HomeController**: Manages home screen actions and drawer operations

### Reactive State

Use `.obs` suffix for reactive variables:
```dart
final obscurePassword = true.obs;

// Update value
obscurePassword.value = false;
```

### Dependency Injection

Controllers are automatically injected via bindings defined in `AppPages`:

```dart
class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(() => LoginController());
  }
}
```

Access controller in UI:
```dart
final LoginController controller = Get.find<LoginController>();
```

## Best Practices

1. **Never use Get.put() in UI** - Use bindings instead
2. **Use Get.find()** - To access already injected controllers
3. **Use named routes** - Define routes in AppRoutes class
4. **Clean code** - Use Get.offNamed() for route replacement, Get.toNamed() for push
5. **Snackbars & Dialogs** - Use Get.snackbar() and Get.defaultDialog()

## Flow

1. **App starts** → SplashScreen (via initialRoute)
2. **SplashController** → Waits 3 seconds
3. **Navigate** → LoginScreen (via Get.offNamed)
4. **User logs in** → LoginController calls login()
5. **Navigate** → HomeScreen (via Get.offNamed)
6. **User logs out** → Navigate back to LoginScreen
7. **User closes app** → All state is cleaned up automatically

## Adding New Routes

1. Add route constant in `lib/routes/app_routes.dart`:
   ```dart
   static const newScreen = '/new-screen';
   ```

2. Add controller and binding in `lib/routes/app_pages.dart`:
   ```dart
   GetPage(
     name: AppRoutes.newScreen,
     page: () => const NewScreen(),
     binding: NewBinding(),
   ),

   class NewBinding extends Bindings {
     @override
     void dependencies() {
       Get.lazyPut<NewController>(() => NewController());
     }
   }
   ```

3. Create controller: `lib/screens/new_screen_controller.dart`
4. Create screen: `lib/screens/new_screen.dart`
5. Navigate: `Get.toNamed(AppRoutes.newScreen)`
