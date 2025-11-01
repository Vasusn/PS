import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_hi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('gu'),
    Locale('hi'),
  ];

  /// The application title
  ///
  /// In en, this message translates to:
  /// **'Prithvi Sahay'**
  String get appTitle;

  /// Application tagline
  ///
  /// In en, this message translates to:
  /// **'Growing Together for Tomorrow'**
  String get appTagline;

  /// App version
  ///
  /// In en, this message translates to:
  /// **'Version 1.0.0'**
  String get version;

  /// Home tab label
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// Crops tab label
  ///
  /// In en, this message translates to:
  /// **'Crops'**
  String get crops;

  /// Weather tab label
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get weather;

  /// Profile tab label
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// Morning greeting
  ///
  /// In en, this message translates to:
  /// **'Good Morning!'**
  String get goodMorning;

  /// Welcome message on dashboard
  ///
  /// In en, this message translates to:
  /// **'Welcome to your farm dashboard'**
  String get welcomeToDashboard;

  /// Quick stats section heading
  ///
  /// In en, this message translates to:
  /// **'Quick Stats'**
  String get quickStats;

  /// Active crops label
  ///
  /// In en, this message translates to:
  /// **'Active Crops'**
  String get activeCrops;

  /// Irrigation task type
  ///
  /// In en, this message translates to:
  /// **'Irrigation'**
  String get irrigation;

  /// Temperature label
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get temperature;

  /// Harvest label
  ///
  /// In en, this message translates to:
  /// **'Harvest'**
  String get harvest;

  /// On status
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get on;

  /// Recent activities heading
  ///
  /// In en, this message translates to:
  /// **'Recent Activities'**
  String get recentActivities;

  /// Irrigation completed activity
  ///
  /// In en, this message translates to:
  /// **'Irrigation Completed'**
  String get irrigationCompleted;

  /// Field activity time
  ///
  /// In en, this message translates to:
  /// **'Field A - 2 hours ago'**
  String get fieldAHoursAgo;

  /// Weather alert activity
  ///
  /// In en, this message translates to:
  /// **'Weather Alert'**
  String get weatherAlert;

  /// Weather alert message
  ///
  /// In en, this message translates to:
  /// **'Heavy rain expected tomorrow'**
  String get heavyRainExpected;

  /// Fertilizer scheduled activity
  ///
  /// In en, this message translates to:
  /// **'Fertilizer Scheduled'**
  String get fertilizerScheduled;

  /// Scheduled activity time
  ///
  /// In en, this message translates to:
  /// **'Field B - Tomorrow at 8:00 AM'**
  String get fieldBTomorrow;

  /// Crops management heading
  ///
  /// In en, this message translates to:
  /// **'Crops Management'**
  String get cropsManagement;

  /// Coming soon message
  ///
  /// In en, this message translates to:
  /// **'Coming soon...'**
  String get comingSoon;

  /// Weather forecast heading
  ///
  /// In en, this message translates to:
  /// **'Weather Forecast'**
  String get weatherForecast;

  /// Default farmer name
  ///
  /// In en, this message translates to:
  /// **'Farmer Name'**
  String get farmerName;

  /// Default farmer email
  ///
  /// In en, this message translates to:
  /// **'farmer@example.com'**
  String get farmerEmail;

  /// Verified farmer badge
  ///
  /// In en, this message translates to:
  /// **'Verified Farmer'**
  String get verifiedFarmer;

  /// Account settings section
  ///
  /// In en, this message translates to:
  /// **'Account Settings'**
  String get accountSettings;

  /// Edit profile option
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// Edit profile subtitle
  ///
  /// In en, this message translates to:
  /// **'Update your personal information'**
  String get updatePersonalInfo;

  /// Farm details option
  ///
  /// In en, this message translates to:
  /// **'My Farm Details'**
  String get myFarmDetails;

  /// Farm details subtitle
  ///
  /// In en, this message translates to:
  /// **'Manage your farm information'**
  String get manageFarmInfo;

  /// Notifications option
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// Notifications subtitle
  ///
  /// In en, this message translates to:
  /// **'Manage notification preferences'**
  String get manageNotificationPrefs;

  /// Language option
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// Language subtitle
  ///
  /// In en, this message translates to:
  /// **'Change app language'**
  String get changeAppLanguage;

  /// Resources section heading
  ///
  /// In en, this message translates to:
  /// **'Resources'**
  String get resources;

  /// Help & support option
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get helpSupport;

  /// Help & support subtitle
  ///
  /// In en, this message translates to:
  /// **'Get help and support'**
  String get getHelpSupport;

  /// About option
  ///
  /// In en, this message translates to:
  /// **'About Prithvi Sahay'**
  String get aboutApp;

  /// Privacy policy option
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// Privacy policy subtitle
  ///
  /// In en, this message translates to:
  /// **'Read our privacy policy'**
  String get readPrivacyPolicy;

  /// Logout button
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// Logout confirmation message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get logoutConfirm;

  /// Cancel button text
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Farm details coming soon message
  ///
  /// In en, this message translates to:
  /// **'Farm Details coming soon!'**
  String get farmDetailsComingSoon;

  /// Notifications coming soon message
  ///
  /// In en, this message translates to:
  /// **'Notifications coming soon!'**
  String get notificationsComingSoon;

  /// Language settings coming soon message
  ///
  /// In en, this message translates to:
  /// **'Language settings coming soon!'**
  String get languageSettingsComingSoon;

  /// Help support coming soon message
  ///
  /// In en, this message translates to:
  /// **'Help & Support coming soon!'**
  String get helpSupportComingSoon;

  /// About coming soon message
  ///
  /// In en, this message translates to:
  /// **'About coming soon!'**
  String get aboutComingSoon;

  /// Privacy policy coming soon message
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy coming soon!'**
  String get privacyPolicyComingSoon;

  /// Logout functionality coming soon message
  ///
  /// In en, this message translates to:
  /// **'Logout functionality coming soon!'**
  String get logoutFunctionalityComingSoon;

  /// Successful logout message
  ///
  /// In en, this message translates to:
  /// **'Logged out successfully'**
  String get loggedOutSuccessfully;

  /// Welcome back message
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get welcomeBack;

  /// Login subtitle
  ///
  /// In en, this message translates to:
  /// **'Login to your farm account'**
  String get loginToAccount;

  /// Email field label
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// Email field hint
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get enterEmail;

  /// Password field label
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// Password field hint
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get enterPassword;

  /// Forgot password button
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// Login button
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No account message
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? '**
  String get noAccount;

  /// Sign up button
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// Email validation message
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get pleaseEnterEmail;

  /// Valid email validation message
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email'**
  String get pleaseEnterValidEmail;

  /// Password validation message
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get pleaseEnterPassword;

  /// Password minimum length validation
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get passwordMinLength;

  /// Create account heading
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// Join community subtitle
  ///
  /// In en, this message translates to:
  /// **'Join our farming community'**
  String get joinCommunity;

  /// Full name field label
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// Full name field hint
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get enterFullName;

  /// Name validation message
  ///
  /// In en, this message translates to:
  /// **'Please enter your name'**
  String get pleaseEnterName;

  /// Name minimum length validation
  ///
  /// In en, this message translates to:
  /// **'Name must be at least 3 characters'**
  String get nameMinLength;

  /// Create password hint
  ///
  /// In en, this message translates to:
  /// **'Create a password'**
  String get createPassword;

  /// Confirm password field label
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// Re-enter password hint
  ///
  /// In en, this message translates to:
  /// **'Re-enter your password'**
  String get reEnterPassword;

  /// Confirm password validation
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get pleaseConfirmPassword;

  /// Passwords mismatch validation
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsNotMatch;

  /// Have account message
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get haveAccount;

  /// Forgot password heading
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPasswordTitle;

  /// Help message
  ///
  /// In en, this message translates to:
  /// **'Don\'t worry, we\'ll help you'**
  String get helpYou;

  /// Enter email heading
  ///
  /// In en, this message translates to:
  /// **'Enter your email address'**
  String get enterEmailAddress;

  /// Send reset link message
  ///
  /// In en, this message translates to:
  /// **'We will send you a password reset link'**
  String get sendResetLink;

  /// Send reset link button
  ///
  /// In en, this message translates to:
  /// **'Send Reset Link'**
  String get sendResetLinkButton;

  /// Back to login button
  ///
  /// In en, this message translates to:
  /// **'Back to Login'**
  String get backToLogin;

  /// Reset link sent message
  ///
  /// In en, this message translates to:
  /// **'Password reset link sent to your email!'**
  String get resetLinkSent;

  /// Personal information section
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get personalInformation;

  /// Phone number field label
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// Phone number hint
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number'**
  String get enterPhoneNumber;

  /// Phone validation message
  ///
  /// In en, this message translates to:
  /// **'Please enter your phone number'**
  String get pleaseEnterPhone;

  /// Gender field label
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// Male option
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// Female option
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// Other gender option
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// Address information section
  ///
  /// In en, this message translates to:
  /// **'Address Information'**
  String get addressInformation;

  /// Address field label
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// Address hint
  ///
  /// In en, this message translates to:
  /// **'Enter your address'**
  String get enterAddress;

  /// Address validation
  ///
  /// In en, this message translates to:
  /// **'Please enter your address'**
  String get pleaseEnterAddress;

  /// City field label
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// City hint
  ///
  /// In en, this message translates to:
  /// **'Enter your city'**
  String get enterCity;

  /// City validation
  ///
  /// In en, this message translates to:
  /// **'Please enter your city'**
  String get pleaseEnterCity;

  /// State field label
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get state;

  /// Pincode field label
  ///
  /// In en, this message translates to:
  /// **'Pincode'**
  String get pincode;

  /// Required field validation
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get required;

  /// Invalid field validation
  ///
  /// In en, this message translates to:
  /// **'Invalid'**
  String get invalid;

  /// Save changes button
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// Profile updated message
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully!'**
  String get profileUpdated;

  /// Change photo button
  ///
  /// In en, this message translates to:
  /// **'Change Profile Photo'**
  String get changeProfilePhoto;

  /// Change photo coming soon message
  ///
  /// In en, this message translates to:
  /// **'Change photo coming soon!'**
  String get changePhotoComingSoon;

  /// Default farmer name placeholder
  ///
  /// In en, this message translates to:
  /// **'Farmer Name'**
  String get defaultFarmerName;

  /// Default farmer email placeholder
  ///
  /// In en, this message translates to:
  /// **'farmer@example.com'**
  String get defaultFarmerEmail;

  /// Default phone number placeholder
  ///
  /// In en, this message translates to:
  /// **'+91 9876543210'**
  String get defaultPhone;

  /// Default address placeholder
  ///
  /// In en, this message translates to:
  /// **'123 Farm Street'**
  String get defaultAddress;

  /// Default city placeholder
  ///
  /// In en, this message translates to:
  /// **'Mumbai'**
  String get defaultCity;

  /// Default state placeholder
  ///
  /// In en, this message translates to:
  /// **'Maharashtra'**
  String get defaultState;

  /// Default pincode placeholder
  ///
  /// In en, this message translates to:
  /// **'400001'**
  String get defaultPincode;

  /// Language changed confirmation message
  ///
  /// In en, this message translates to:
  /// **'Language changed to {languageName}'**
  String languageChangedTo(String languageName);

  /// English language name
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// Gujarati language name
  ///
  /// In en, this message translates to:
  /// **'Gujarati'**
  String get gujarati;

  /// Hindi language name
  ///
  /// In en, this message translates to:
  /// **'Hindi'**
  String get hindi;

  /// English in native script
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get englishNative;

  /// Gujarati in native script
  ///
  /// In en, this message translates to:
  /// **'ગુજરાતી'**
  String get gujaratiNative;

  /// Hindi in native script
  ///
  /// In en, this message translates to:
  /// **'हिंदी'**
  String get hindiNative;

  /// AI Assistant title
  ///
  /// In en, this message translates to:
  /// **'AI Assistant'**
  String get aiAssistant;

  /// Farming assistant subtitle
  ///
  /// In en, this message translates to:
  /// **'Farming Assistant'**
  String get farmingAssistant;

  /// Chat input placeholder
  ///
  /// In en, this message translates to:
  /// **'Ask me anything about farming...'**
  String get askMeAnything;

  /// Input hint text
  ///
  /// In en, this message translates to:
  /// **'Type your message'**
  String get typeYourMessage;

  /// Welcome message from AI
  ///
  /// In en, this message translates to:
  /// **'Hello! I\'m your farming assistant. How can I help you today?'**
  String get chatWelcomeMessage;

  /// Sample user question 1
  ///
  /// In en, this message translates to:
  /// **'What\'s the best time to plant wheat?'**
  String get sampleQuestion1;

  /// Sample AI answer 1
  ///
  /// In en, this message translates to:
  /// **'The best time to plant wheat is typically in late October to early November in most regions of India. This allows the crop to benefit from cool weather during germination.'**
  String get sampleAnswer1;

  /// Sample user question 2
  ///
  /// In en, this message translates to:
  /// **'How often should I irrigate my crops?'**
  String get sampleQuestion2;

  /// Sample AI answer 2
  ///
  /// In en, this message translates to:
  /// **'Irrigation frequency depends on your crop type, soil, and weather. Generally, most crops need watering every 7-10 days. Monitor soil moisture and adjust accordingly.'**
  String get sampleAnswer2;

  /// Current location button text
  ///
  /// In en, this message translates to:
  /// **'Current Location'**
  String get currentLocation;

  /// Find location button text
  ///
  /// In en, this message translates to:
  /// **'Find Location'**
  String get findLocation;

  /// Search location dialog title
  ///
  /// In en, this message translates to:
  /// **'Search Location'**
  String get searchLocation;

  /// Search location input hint
  ///
  /// In en, this message translates to:
  /// **'Enter city name'**
  String get enterCityName;

  /// Search button text
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// Location validation message
  ///
  /// In en, this message translates to:
  /// **'Please enter a location'**
  String get pleaseEnterLocation;

  /// Fetching weather loading message
  ///
  /// In en, this message translates to:
  /// **'Fetching weather data...'**
  String get fetchingWeather;

  /// Humidity label
  ///
  /// In en, this message translates to:
  /// **'Humidity'**
  String get humidity;

  /// Wind speed label
  ///
  /// In en, this message translates to:
  /// **'Wind Speed'**
  String get windSpeed;

  /// Feels like temperature label
  ///
  /// In en, this message translates to:
  /// **'Feels Like'**
  String get feelsLike;

  /// Pressure label
  ///
  /// In en, this message translates to:
  /// **'Pressure'**
  String get pressure;

  /// Visibility label
  ///
  /// In en, this message translates to:
  /// **'Visibility'**
  String get visibility;

  /// Sunrise label
  ///
  /// In en, this message translates to:
  /// **'Sunrise'**
  String get sunrise;

  /// Sunset label
  ///
  /// In en, this message translates to:
  /// **'Sunset'**
  String get sunset;

  /// Forecast section title
  ///
  /// In en, this message translates to:
  /// **'5-Day Forecast'**
  String get forecast;

  /// Error message for weather loading
  ///
  /// In en, this message translates to:
  /// **'Error loading weather data'**
  String get errorLoadingWeather;

  /// Retry button text
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// Dialog title for location permission request
  ///
  /// In en, this message translates to:
  /// **'Location Permission Required'**
  String get locationPermissionRequired;

  /// Dialog description for location permission request
  ///
  /// In en, this message translates to:
  /// **'This app needs location permission to show weather information for your current location. You can also view weather by reading location from the text file.'**
  String get locationPermissionDescription;

  /// Button text to grant location permission
  ///
  /// In en, this message translates to:
  /// **'Grant Permission'**
  String get grantPermission;

  /// Dialog title for permanently denied location permission
  ///
  /// In en, this message translates to:
  /// **'Location Permission Denied'**
  String get locationPermissionDenied;

  /// Dialog description for permanently denied location permission
  ///
  /// In en, this message translates to:
  /// **'Location permission is permanently denied. Please enable it in app settings to use current location. You can still view weather using the file location.'**
  String get locationPermissionDeniedDescription;

  /// Button text to open app settings
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get openSettings;

  /// Error label for location issues
  ///
  /// In en, this message translates to:
  /// **'Location Error'**
  String get locationError;

  /// Suggestion to use Find Location
  ///
  /// In en, this message translates to:
  /// **'Try using \'Find Location\' instead.'**
  String get tryFindLocation;

  /// Error message for failed weather fetch
  ///
  /// In en, this message translates to:
  /// **'Failed to fetch weather for \'{location}\':'**
  String fetchWeatherFailed(String location);

  /// Weather info section title
  ///
  /// In en, this message translates to:
  /// **'Weather Information'**
  String get weatherInformation;

  /// Weather info section subtitle
  ///
  /// In en, this message translates to:
  /// **'Get real-time weather updates for your location or any city'**
  String get weatherDescription;

  /// Button text to use current location
  ///
  /// In en, this message translates to:
  /// **'Use Current Location'**
  String get useCurrentLocation;

  /// Generic error message
  ///
  /// In en, this message translates to:
  /// **'Oops! Something went wrong'**
  String get somethingWentWrong;

  /// Minimum temperature label
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get min;

  /// Maximum temperature label
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get max;

  /// Weather details section title
  ///
  /// In en, this message translates to:
  /// **'Weather Details'**
  String get weatherDetails;

  /// 5-day forecast section title
  ///
  /// In en, this message translates to:
  /// **'5-Day Forecast'**
  String get fiveDayForecast;

  /// Quick actions section heading
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;

  /// Crop health monitor action title
  ///
  /// In en, this message translates to:
  /// **'Crop Health Monitor'**
  String get cropHealthMonitor;

  /// Crop health monitor subtitle
  ///
  /// In en, this message translates to:
  /// **'Scan & identify plants'**
  String get scanIdentifyPlants;

  /// Live camera feed action title
  ///
  /// In en, this message translates to:
  /// **'Live Camera Feed'**
  String get liveCameraFeed;

  /// Live camera feed subtitle
  ///
  /// In en, this message translates to:
  /// **'Real-time field monitoring'**
  String get realtimeFieldMonitoring;

  /// Schedule tasks screen title
  ///
  /// In en, this message translates to:
  /// **'Schedule Tasks'**
  String get scheduleTasks;

  /// Schedule tasks subtitle
  ///
  /// In en, this message translates to:
  /// **'Irrigation & pesticide timing'**
  String get irrigationPesticideTiming;

  /// Control devices action title
  ///
  /// In en, this message translates to:
  /// **'Control Devices'**
  String get controlDevices;

  /// Control devices subtitle
  ///
  /// In en, this message translates to:
  /// **'Switch on/off irrigation pumps, etc.'**
  String get switchIrrigationPumps;

  /// Analytics and reports action title
  ///
  /// In en, this message translates to:
  /// **'Analytics & Reports'**
  String get analyticsReports;

  /// Analytics and reports subtitle
  ///
  /// In en, this message translates to:
  /// **'Moisture, yield, and patterns'**
  String get moistureYieldPatterns;

  /// Animal detection alerts action title
  ///
  /// In en, this message translates to:
  /// **'Animal Detection Alerts'**
  String get animalDetectionAlerts;

  /// Animal detection alerts subtitle
  ///
  /// In en, this message translates to:
  /// **'Real-time notifications'**
  String get realtimeNotifications;

  /// Community forum action title
  ///
  /// In en, this message translates to:
  /// **'Community Forum'**
  String get communityForum;

  /// Community forum subtitle
  ///
  /// In en, this message translates to:
  /// **'Farmers share and connect'**
  String get farmersShareConnect;

  /// Clear chat option
  ///
  /// In en, this message translates to:
  /// **'Clear Chat'**
  String get clearChat;

  /// Reset chat option
  ///
  /// In en, this message translates to:
  /// **'Reset Chat'**
  String get resetChat;

  /// About assistant option
  ///
  /// In en, this message translates to:
  /// **'About AI Assistant'**
  String get aboutAssistant;

  /// Clear chat confirmation message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to clear all messages?'**
  String get clearChatConfirm;

  /// Clear button
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// About assistant detailed description
  ///
  /// In en, this message translates to:
  /// **'This AI assistant is designed to help farmers with:\n\n• Crop cultivation advice\n• Pest and disease management\n• Irrigation and water management\n• Soil health tips\n• Weather-based recommendations\n• Government schemes information\n• Sustainable farming practices\n\nSupported languages: English, Hindi, Gujarati\n\nPowered by Google Gemini AI'**
  String get aboutAssistantDescription;

  /// Voice control tooltip
  ///
  /// In en, this message translates to:
  /// **'Voice Control'**
  String get voiceControl;

  /// Listening indicator text
  ///
  /// In en, this message translates to:
  /// **'Listening...'**
  String get listening;

  /// AI thinking indicator
  ///
  /// In en, this message translates to:
  /// **'Thinking...'**
  String get thinking;

  /// Suggestion chip 1
  ///
  /// In en, this message translates to:
  /// **'Best time to plant wheat?'**
  String get suggestion1;

  /// Suggestion chip 2
  ///
  /// In en, this message translates to:
  /// **'How to manage pests?'**
  String get suggestion2;

  /// Suggestion chip 3
  ///
  /// In en, this message translates to:
  /// **'Irrigation tips'**
  String get suggestion3;

  /// AI initialization error title
  ///
  /// In en, this message translates to:
  /// **'Error Initializing AI'**
  String get errorInitializingAI;

  /// Schedule tasks subtitle
  ///
  /// In en, this message translates to:
  /// **'Automate your irrigation and crop care'**
  String get automateIrrigationCropCare;

  /// Calendar view screen title
  ///
  /// In en, this message translates to:
  /// **'Calendar View'**
  String get calendarView;

  /// Add schedule button text
  ///
  /// In en, this message translates to:
  /// **'Add Schedule'**
  String get addSchedule;

  /// Add new task dialog title
  ///
  /// In en, this message translates to:
  /// **'Add New Task'**
  String get addNewTask;

  /// Edit task dialog title
  ///
  /// In en, this message translates to:
  /// **'Edit Task'**
  String get editTask;

  /// Task title label
  ///
  /// In en, this message translates to:
  /// **'Task Title'**
  String get taskTitle;

  /// Task title hint text
  ///
  /// In en, this message translates to:
  /// **'e.g., Morning Irrigation'**
  String get taskTitleHint;

  /// Task title validation error
  ///
  /// In en, this message translates to:
  /// **'Please enter a task title'**
  String get taskTitleRequired;

  /// Task type label
  ///
  /// In en, this message translates to:
  /// **'Task Type'**
  String get taskType;

  /// Pesticide task type
  ///
  /// In en, this message translates to:
  /// **'Pesticide'**
  String get pesticide;

  /// Fertilizer task type
  ///
  /// In en, this message translates to:
  /// **'Fertilizer'**
  String get fertilizer;

  /// Date label
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// Time label
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// Frequency label
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get frequency;

  /// Daily frequency
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get daily;

  /// Weekly frequency
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get weekly;

  /// Custom frequency
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get custom;

  /// Recurring task label
  ///
  /// In en, this message translates to:
  /// **'Recurring Task'**
  String get recurringTask;

  /// Recurring task description
  ///
  /// In en, this message translates to:
  /// **'Task will repeat automatically'**
  String get taskWillRepeatAutomatically;

  /// Enable task label
  ///
  /// In en, this message translates to:
  /// **'Enable Task'**
  String get enableTask;

  /// Enable task description
  ///
  /// In en, this message translates to:
  /// **'Task will be active'**
  String get taskWillBeActive;

  /// Notes field label
  ///
  /// In en, this message translates to:
  /// **'Notes (Optional)'**
  String get notesOptional;

  /// Notes field hint
  ///
  /// In en, this message translates to:
  /// **'Add any additional notes...'**
  String get addNotesHint;

  /// Create task button text
  ///
  /// In en, this message translates to:
  /// **'Create Task'**
  String get createTask;

  /// Update task button text
  ///
  /// In en, this message translates to:
  /// **'Update Task'**
  String get updateTask;

  /// Delete task dialog title
  ///
  /// In en, this message translates to:
  /// **'Delete Task'**
  String get deleteTask;

  /// Delete task confirmation message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{taskTitle}\"?'**
  String deleteTaskConfirmation(String taskTitle);

  /// Delete button text
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// Task created success message
  ///
  /// In en, this message translates to:
  /// **'{taskTitle} created successfully'**
  String taskCreatedSuccess(String taskTitle);

  /// Task updated success message
  ///
  /// In en, this message translates to:
  /// **'{taskTitle} updated successfully'**
  String taskUpdatedSuccess(String taskTitle);

  /// Task deleted message
  ///
  /// In en, this message translates to:
  /// **'{taskTitle} deleted'**
  String taskDeleted(String taskTitle);

  /// Next scheduled task card title
  ///
  /// In en, this message translates to:
  /// **'Next Scheduled Task'**
  String get nextScheduledTask;

  /// Upcoming status
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get upcoming;

  /// Pending status
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// Completed status
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// Skipped status
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get skipped;

  /// Smart controls section title
  ///
  /// In en, this message translates to:
  /// **'Smart Controls'**
  String get smartControls;

  /// Motor on status text
  ///
  /// In en, this message translates to:
  /// **'MOTOR ON'**
  String get motorOn;

  /// Start motor button text
  ///
  /// In en, this message translates to:
  /// **'START MOTOR'**
  String get startMotor;

  /// Connected status
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get connected;

  /// Offline status
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offline;

  /// Soil moisture label
  ///
  /// In en, this message translates to:
  /// **'Soil Moisture:'**
  String get soilMoisture;

  /// Weather summary label
  ///
  /// In en, this message translates to:
  /// **'Weather Summary'**
  String get weatherSummary;

  /// All tasks section title
  ///
  /// In en, this message translates to:
  /// **'All Tasks'**
  String get allTasks;

  /// Tasks label
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get tasks;

  /// Task count text
  ///
  /// In en, this message translates to:
  /// **'{count} tasks'**
  String taskCount(int count);

  /// Today button text
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No tasks message
  ///
  /// In en, this message translates to:
  /// **'No tasks scheduled'**
  String get noTasksScheduled;

  /// Single task label
  ///
  /// In en, this message translates to:
  /// **'task'**
  String get task;

  /// Camera navigation label
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// Analytics navigation label
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get analytics;

  /// Camera feature placeholder
  ///
  /// In en, this message translates to:
  /// **'Camera feature coming soon'**
  String get cameraFeatureComingSoon;

  /// Analytics feature placeholder
  ///
  /// In en, this message translates to:
  /// **'Analytics feature coming soon'**
  String get analyticsFeatureComingSoon;

  /// Profile feature placeholder
  ///
  /// In en, this message translates to:
  /// **'Profile feature coming soon'**
  String get profileFeatureComingSoon;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'gu', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'gu':
      return AppLocalizationsGu();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
