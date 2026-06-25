# Ygride Keystore & SHA-1 Fingerprints

## Keystore Files Generated

| App | Keystore File | Alias | Password |
|-----|---------------|-------|----------|
| **Ygride Driver** | `ygride-driver/android/app/ygride_driver.jks` | `ygride_driver` | `ygride2025` |
| **Ygride Users** | `ygride-users/android/app/ygride.jks` | `ygride` | `ygride2025` |

---

## SHA-1 Fingerprints (Release Keystores)

### Ygride Driver App
**File:** `ygride_driver.jks`  
**SHA-1:** `E4:2D:39:17:6C:AB:67:84:53:39:76:F7:5E:2D:54:51:01:77:10:0C`

### Ygride Users App
**File:** `ygride.jks`  
**SHA-1:** `1B:6C:25:D2:EE:02:2B:5B:24:BB:CA:77:35:A5:E6:8A:17:34:2C:14`

---

## Firebase Setup

Add these SHA-1 fingerprints in Firebase Console:

1. Go to [Firebase Console](https://console.firebase.google.com/) → Your Project
2. Project Settings → Your apps
3. **Driver app** (`com.ygride.driver`): Add SHA-1 `E4:2D:39:17:6C:AB:67:84:53:39:76:F7:5E:2D:54:51:01:77:10:0C`
4. **Users app** (`com.ygride.user`): Add SHA-1 `1B:6C:25:D2:EE:02:2B:5B:24:BB:CA:77:35:A5:E6:8A:17:34:2C:14`

---

## Key Properties Files

- **Driver:** `ygride-driver/android/key.properties`
- **Users:** `ygride-users/android/keystore.properties`

⚠️ **IMPORTANT:** Change the password `ygride2025` for production! Keep keystore files and key.properties secure and never commit to Git.
