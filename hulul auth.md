# User App Authentication API Documentation

## 📌 Overview

This document describes all authentication-related endpoints used in the **User Mobile App**.

These endpoints handle:

* User Registration
* OTP Verification
* Login
* Logout
* Forgot Password
* Reset Password

---

# 🌐 Base URL

```text
https://portal2.hululksa.com/api
```

---

# 🔐 Authentication Type

Most protected endpoints require:

```http
Authorization: Bearer {token}
Accept: application/json
Content-Type: application/json
```

---

# 🔄 Authentication Flow

## Register Flow

```text
Register
→ Verify OTP
→ Login
→ Get Profile
→ Logout
```

## Password Reset Flow

```text
Forgot Password
→ Verify OTP
→ Reset Password
```

---

# 📌 Endpoint: Register User

## Method

```http
POST /user/auth/register
```

## Headers

```http
Accept: application/json
Content-Type: application/json
```

## Request Body

```json
{
  "name": "Ahmed Mohamed",
  "phone": "01000000000",
  "email": "user@email.com",
  "password": "123456",
  "password_confirmation": "123456"
}
```

## Success Response

```json
{
  "status": true,
  "message": "OTP sent successfully"
}
```

## Notes

* Creates new user
* Sends OTP to phone
* User must verify OTP before login

---

# 📌 Endpoint: Verify OTP

## Method

```http
POST /user/auth/verify-otp
```

## Request Body

```json
{
  "phone": "01000000000",
  "otp": "1234"
}
```

## Success Response

```json
{
  "status": true,
  "message": "Verified successfully"
}
```

## Notes

* Activates user account
* Required before login

---

# 📌 Endpoint: Resend OTP

## Method

```http
POST /user/auth/resend-otp
```

## Request Body

```json
{
  "phone": "01000000000"
}
```

## Response

```json
{
  "status": true,
  "message": "OTP resent successfully"
}
```

---

# 📌 Endpoint: Login

## Method

```http
POST /user/auth/login
```

## Request Body

```json
{
  "phone": "01000000000",
  "password": "123456"
}
```

## Success Response

```json
{
  "status": true,
  "token": "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiIs...",
  "user": {
    "id": 1,
    "name": "Ahmed Mohamed",
    "phone": "01000000000"
  }
}
```

## Important

Save the returned:

```text
token
```

It will be used in protected APIs.

---

# 📌 Endpoint: Logout

## Method

```http
POST /user/auth/logout
```

## Headers

```http
Authorization: Bearer {token}
```

## Response

```json
{
  "status": true,
  "message": "Logged out successfully"
}
```

---

# 🔑 Forgot Password Flow

---

# 📌 Endpoint: Forgot Password

## Method

```http
POST /user/auth/forgot-password
```

## Request Body

```json
{
  "phone": "01000000000"
}
```

## Response

```json
{
  "status": true,
  "message": "OTP sent successfully"
}
```

---

# 📌 Endpoint: Verify Reset OTP

## Method

```http
POST /user/auth/verify-reset-otp
```

## Request Body

```json
{
  "phone": "01000000000",
  "otp": "1234"
}
```

---

# 📌 Endpoint: Reset Password

## Method

```http
POST /user/auth/reset-password
```

## Request Body

```json
{
  "phone": "01000000000",
  "password": "123456",
  "password_confirmation": "123456"
}
```

## Response

```json
{
  "status": true,
  "message": "Password reset successfully"
}
```

---

# 📌 Token Usage

After login, include token in headers:

```http
Authorization: Bearer YOUR_TOKEN
```

Used in:

* Logout
* Profile APIs
* Orders APIs
* Address APIs

---

# 🧪 Testing Order (Recommended)

```text
1 → Register
2 → Verify OTP
3 → Login
4 → Copy Token
5 → Call Protected APIs
6 → Logout
```

---

# ⚠️ Common Errors

## 401 Unauthorized

Cause:

```text
Token missing or invalid
```

Fix:

```http
Authorization: Bearer TOKEN
```

---

## 422 Validation Error

Cause:

```text
Invalid request data
```

Fix:

Check:

* phone format
* password confirmation
* OTP value

---

## 500 Server Error

Cause:

```text
Backend issue
```

Fix:

Check server logs.

---

# 📱 Flutter Integration Notes

## Login Example

```dart
Future login() async {

  final response = await http.post(
    Uri.parse("$baseUrl/user/auth/login"),
    headers: {
      "Accept": "application/json"
    },
    body: {
      "phone": phoneController.text,
      "password": passwordController.text,
    },
  );

  var data = jsonDecode(response.body);

  if (data["status"]) {

    String token = data["token"];

    await storage.write(
      key: "token",
      value: token,
    );
  }

}
```

---

# 🔒 Token Storage Best Practice

Recommended:

```text
flutter_secure_storage
```

Avoid:

```text
SharedPreferences (for sensitive tokens)
```

---

# 📌 Security Notes

* Always use HTTPS
* Never expose tokens in logs
* Use secure storage
* Refresh token if expired

---

# 📄 End of Document
