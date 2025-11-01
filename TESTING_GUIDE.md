# Firebase Authentication - Quick Testing Guide

## Prerequisites
✅ Firebase project configured via `flutterfire configure`
✅ Dependencies installed via `flutter pub get`
✅ All auth screens updated with Firebase integration

## Test Scenarios

### 1. Sign Up (New User Registration)

**Steps:**
1. Launch the app
2. Wait for splash screen (2 seconds)
3. You'll see the Login screen
4. Tap "Sign Up" or "Create Account" button
5. Fill in the form:
   - Name: `John Doe`
   - Email: `john.doe@test.com`
   - Password: `Test123!`
   - Confirm Password: `Test123!`
6. Tap "Sign Up" button

**Expected Results:**
- ✅ Loading indicator appears
- ✅ Green SnackBar: "Account created successfully! Welcome to Prithvi Sahay!"
- ✅ Automatically navigates to HomeScreen
- ✅ User is now logged in

**Test Edge Cases:**
| Test Case | Input | Expected Error |
|-----------|-------|----------------|
| Existing email | `existing@test.com` | "This email is already registered" |
| Invalid email | `notanemail` | "Please enter a valid email address" |
| Weak password | `12345` | "Password is too weak" |
| Password mismatch | Different confirm password | "Passwords do not match" |
| Empty fields | Leave any field empty | "This field is required" |

---

### 2. Sign In (Existing User Login)

**Steps:**
1. Launch the app
2. On the Login screen, enter:
   - Email: `john.doe@test.com` (previously registered)
   - Password: `Test123!`
3. Tap "Login" button

**Expected Results:**
- ✅ Loading indicator appears
- ✅ Green SnackBar: "Welcome back to Prithvi Sahay!"
- ✅ Automatically navigates to HomeScreen
- ✅ User is now logged in

**Test Edge Cases:**
| Test Case | Input | Expected Error |
|-----------|-------|----------------|
| Wrong password | Correct email + wrong password | "Incorrect password. Please try again" |
| Unregistered email | `notregistered@test.com` | "No account found with this email" |
| Invalid email | `notanemail` | "Please enter a valid email address" |
| Empty fields | Leave any field empty | "This field is required" |

---

### 3. Forgot Password (Password Reset)

**Steps:**
1. On the Login screen, tap "Forgot Password?" link
2. Enter email: `john.doe@test.com`
3. Tap "Send Reset Link" button

**Expected Results:**
- ✅ Loading indicator appears
- ✅ Green SnackBar: "Password reset link sent to your email"
- ✅ Automatically navigates back to Login screen
- ✅ Check email inbox for reset link from Firebase

**Test Edge Cases:**
| Test Case | Input | Expected Error |
|-----------|-------|----------------|
| Unregistered email | `notregistered@test.com` | Shows success (Firebase security: don't reveal if email exists) |
| Invalid email | `notanemail` | "Please enter a valid email address" |
| Empty field | Leave field empty | "This field is required" |

**Email Reset Flow:**
1. Open email inbox
2. Find email from Firebase (noreply@...)
3. Click reset link
4. Opens Firebase password reset page
5. Enter new password
6. Return to app and login with new password

---

### 4. Auth State Persistence (Remember Me)

**Steps:**
1. Sign in to the app
2. Close the app completely (swipe away from app switcher)
3. Reopen the app

**Expected Results:**
- ✅ Splash screen shows for 2 seconds
- ✅ AuthWrapper checks auth state
- ✅ User is still logged in
- ✅ Automatically navigates to HomeScreen (skips Login screen)

---

### 5. Sign Out (Logout)

**Steps:**
1. Navigate to HomeScreen (while logged in)
2. Find and tap "Logout" or "Sign Out" button
   - Location: Usually in Settings, Profile, or App Drawer

**Expected Results:**
- ✅ User is signed out
- ✅ Auth state changes
- ✅ AuthWrapper detects change
- ✅ Automatically navigates to Login screen
- ✅ Cannot access HomeScreen without logging in again

---

## Testing Checklist

### Basic Functionality
- [ ] Sign up with valid credentials works
- [ ] Sign in with valid credentials works
- [ ] Password reset email is sent
- [ ] Sign out works correctly
- [ ] Auth state persists across app restarts

### Error Handling
- [ ] Invalid email format shows error
- [ ] Weak password shows error
- [ ] Wrong password shows error
- [ ] Email already in use shows error
- [ ] User not found shows error
- [ ] Network errors are handled gracefully

### UI/UX
- [ ] Loading indicators show during operations
- [ ] Success messages are green and clear
- [ ] Error messages are red and descriptive
- [ ] Navigation flows are smooth
- [ ] SnackBars have dismiss actions
- [ ] Forms validate before submission

### Security
- [ ] Passwords are not visible by default
- [ ] Passwords are hashed (Firebase handles this)
- [ ] Auth state is secure
- [ ] Cannot access HomeScreen while logged out
- [ ] Cannot bypass login screen

---

## Manual Test Script

### Test 1: Complete User Journey
```
1. Launch app → Splash → Login screen ✓
2. Tap "Sign Up" ✓
3. Enter: Name, Email, Password ✓
4. Submit form → Navigate to Home ✓
5. Sign out → Back to Login ✓
6. Sign in with same credentials → Navigate to Home ✓
7. Close and reopen app → Still logged in ✓
```

### Test 2: Error Scenarios
```
1. Launch app → Login screen ✓
2. Enter invalid email → Shows error ✓
3. Clear and enter valid email ✓
4. Enter wrong password → Shows error ✓
5. Tap "Forgot Password?" ✓
6. Enter email → Receives reset email ✓
7. Return and login with correct password ✓
```

### Test 3: Multiple Accounts
```
1. Sign up with email1@test.com → Success ✓
2. Sign out ✓
3. Sign up with email1@test.com again → Error (already exists) ✓
4. Sign up with email2@test.com → Success ✓
5. Sign out ✓
6. Sign in with email1@test.com → Success ✓
```

---

## Firebase Console Verification

### Check User Creation
1. Go to Firebase Console: https://console.firebase.google.com
2. Select your project
3. Navigate to Authentication → Users
4. Verify new users appear in the list
5. Check user details (email, UID, creation date)

### Check Authentication Methods
1. Go to Authentication → Sign-in method
2. Verify "Email/Password" is enabled
3. Check for any rate limiting or quota issues

### Monitor Activity
1. Go to Authentication → Usage
2. View sign-in activity
3. Monitor failed authentication attempts
4. Check for security alerts

---

## Troubleshooting

### "Network request failed"
**Cause:** No internet connection or Firebase service down
**Solution:** 
- Check device internet connection
- Verify Firebase project is active
- Check Firebase status page

### "Operation not allowed"
**Cause:** Email/password authentication not enabled in Firebase Console
**Solution:**
1. Go to Firebase Console → Authentication → Sign-in method
2. Enable "Email/Password" provider
3. Save changes and retry

### "Too many requests"
**Cause:** Multiple failed login attempts
**Solution:**
- Wait 15-30 minutes
- Check Firebase Console for rate limiting settings
- Implement captcha for repeated failures

### App crashes on launch
**Cause:** Firebase not initialized correctly
**Solution:**
- Verify `firebase_options.dart` exists
- Check `main.dart` has Firebase initialization
- Run `flutterfire configure` again if needed

### User not redirecting after login
**Cause:** Navigation or AuthWrapper issue
**Solution:**
- Check `AuthWrapper` is used in `splash_screen.dart`
- Verify `AuthProvider` is in `MultiProvider`
- Check `Navigator.pushReplacement()` is used, not `push()`

---

## Test User Credentials (For Development)

```dart
// Create these test accounts for consistent testing:

Test User 1:
- Email: test1@prithvisahay.com
- Password: Test123!
- Name: Test User One

Test User 2:
- Email: test2@prithvisahay.com
- Password: Test456!
- Name: Test User Two

Test User 3:
- Email: demo@prithvisahay.com
- Password: Demo123!
- Name: Demo User
```

---

## Performance Metrics

### Expected Response Times
- Sign up: 1-3 seconds
- Sign in: 1-2 seconds
- Password reset: 1-2 seconds
- Auth state check: < 1 second
- Sign out: < 1 second

### Monitor These
- Authentication latency
- Error rates
- User drop-off points
- Session duration
- Repeat login rates

---

## Next Steps After Testing

### If All Tests Pass ✅
1. Deploy to production Firebase project
2. Update Firebase security rules
3. Enable email verification (optional)
4. Set up analytics tracking
5. Monitor user behavior

### If Tests Fail ❌
1. Check error messages carefully
2. Verify Firebase configuration
3. Review code changes
4. Check network connectivity
5. Consult Firebase documentation
6. Review `FIREBASE_AUTH_IMPLEMENTATION.md`

---

## Additional Resources

- **Firebase Auth Documentation:** https://firebase.google.com/docs/auth
- **Flutter Fire Documentation:** https://firebase.flutter.dev/docs/auth/overview
- **Error Codes Reference:** https://firebase.google.com/docs/reference/js/auth#autherrorcodes

---

**Happy Testing! 🚀**

If you encounter any issues, refer to `FIREBASE_AUTH_IMPLEMENTATION.md` for detailed implementation information.
