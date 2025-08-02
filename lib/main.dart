import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'l10n/app_localizations.dart'; // Generated localization delegate
import 'settings/settings_provider.dart'; // Provider class

// Shared Screens
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';

// Patient Screens
import 'patient/patient_dashboard.dart';
import 'patient/booking_screen.dart';
import 'patient/new_booking_page.dart';
import 'support/support_chat_page.dart';
import 'patient/payments_page.dart';
import 'patient/history_pages.dart';
import 'patient/reports_screen.dart'; // <-- Make sure file name matches
import 'patient/profile_screen.dart' as patient;
import 'patient/packages_screen.dart';
import 'patient/notifications_screen.dart';
import 'patient/support_screen.dart';
import 'patient/settings_screen.dart';

// Support Screens
import 'support/support_dashboard.dart';
import 'support/profile_screen.dart' as support;
import 'support/support_tickets_page.dart';
import 'support/support_settings_screen.dart';
import 'support/support_inventory_page.dart';
import 'support/support_alerts_page.dart';
import 'support/support_reorders_page.dart';
import 'support/team_management_page.dart'; // ✅ NEW



void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => SettingsProvider(),
      child: const RootApp(),
    ),
  );
}

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Builder(
        builder: (context) {
          final settings = Provider.of<SettingsProvider>(context);

          return MaterialApp(
            title: 'Phoenixopia LIMS',
            debugShowCheckedModeBanner: false,
            themeMode: settings.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            theme: ThemeData.light().copyWith(
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.blue,
                brightness: Brightness.light,
              ),
            ),
            darkTheme: ThemeData.dark().copyWith(
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.blue,
                brightness: Brightness.dark,
              ),
            ),
            locale: settings.currentLocale,
            supportedLocales: const [Locale('en'), Locale('am')],
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            initialRoute: '/',
            routes: {
              '/': (context) => const SplashScreen(),
              '/auth/login': (context) => const LoginScreen(),
              '/auth/signup': (context) => const SignupScreen(),

              // Patient Routes
              '/patient/dashboard': (context) => const PatientDashboard(),
              '/patient/settings': (context) => const PatientSettingsScreen(),
              '/patient/bookings': (context) => AllBookingsPage(allBookings: []),
              '/patient/newbookings': (context) => NewBookingPage(onAddBooking: (name, date) {}),
              '/patient/reports': (context) => const ReportsScreen(),
              '/patient/profile': (context) => const patient.ProfileScreen(),
              '/patient/packages': (context) => const PackagesScreen(),
              '/patient/notifications': (context) => const NotificationsScreen(),
              '/patient/support': (context) => const SupportScreen(),
              '/patient/payments': (context) => const PaymentsPage(),        // If not yet added
              '/patient/history': (context) => HistoryPage(historyBookings: []),

              // Support Routes
              '/support/dashboard': (context) => const SupportDashboard(),
              '/support/tickets': (context) => const SupportTicketsPage(),
              '/support/chat': (context) => const SupportChatPage(),
              '/support/profile': (context) => const support.ProfileScreen(),
              '/support/settings': (context) => const SupportSettingsScreen(),
              '/support/inventory': (context) => const SupportInventoryPage(),
              '/support/alerts': (context) => const SupportAlertsPage(),
              '/support/reorders': (context) => const SupportReordersPage(),
              '/support/team-management': (context) => const TeamManagementPage(), // ✅ NEW
            },

          );
        },
      ),
    );
  }
}