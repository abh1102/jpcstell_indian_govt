# JPC Steel Flutter App - API Integration List
## Complete API Reference Document

---

**Project:** JPC Steel Mobile Application  
**Base URL (Staging):** https://staging.jpcsteel.com/  
**Base URL (Production):** https://your-production-api.com  
**API Type:** REST (Django Backend with CSRF Protection)  
**Content Type:** application/json / application/x-www-form-urlencoded  
**Date Generated:** August 20, 2026

---

# PART 1: CURRENTLY INTEGRATED APIs

---

## 1.1 Authentication APIs

### 1. Send OTP
| Field | Value |
|-------|-------|
| **Endpoint** | `send_opt/` |
| **Method** | `GET` |
| **Status** | ✅ Integrated |
| **Service File** | `lib/app/services/otp_service.dart` |
| **Controller** | `verify_otp_controller.dart`, `forgot_password_controller.dart`, `signup_controller.dart` |

**Request Parameters:**
- `email` (query parameter) - User's email address

**Response Model:** `SendOtpResponse`
- `otp` (int) - The OTP code
- `message` (String) - Response message

---

### 2. Register
| Field | Value |
|-------|-------|
| **Endpoint** | `register/` |
| **Method** | `POST` |
| **Status** | ✅ Integrated |
| **Service File** | `lib/app/services/register_service.dart` |
| **Controller** | `signup_controller.dart` |

**Request Body (multipart/form-data):**
- `full_name` (String) - User's full name
- `email` (String) - Email address
- `contact_no` (String) - Phone number
- `password` (String) - Password
- `gst_number` (String) - GST number (optional)
- `address` (String) - Address (optional)
- `pan_number` (String) - PAN number (optional)
- `state` (String) - State (optional)
- `company_name` (String) - Company name (optional)
- `gst_document` (File) - GST document upload (optional)

**Response Model:** `RegisterResponse`
- `success` (bool) - Registration status
- `message` (String) - Response message

---

### 3. Login
| Field | Value |
|-------|-------|
| **Endpoint** | `membership-login/` |
| **Method** | `POST` |
| **Status** | ✅ Integrated |
| **Service File** | `lib/app/services/login_service.dart` |
| **Controller** | `logi_controller.dart` |

**Request Body (application/x-www-form-urlencoded):**
- `email` (String) - User's email
- `password` (String) - User's password

**Response Model:** `LoginResponse`
- `success` (bool) - Login status
- `message` (String) - Response message

---

# PART 2: APIs TO BE INTEGRATED

---

## 2.1 Authentication & Account APIs

### 4. Forgot Password - Reset Password
| Field | Value |
|-------|-------|
| **Endpoint** | `reset-password/` (TBD) |
| **Method** | `POST` |
| **Priority** | 🔴 HIGH |
| **Status** | ❌ Not Integrated |
| **Controller** | `forgot_password_controller.dart` |
| **Screen** | `forgot_password_screen.dart` |

**Request Body:**
- `email` (String) - User's email
- `new_password` (String) - New password
- `otp` (int) - Verified OTP code

**Expected Response:**
- `success` (bool)
- `message` (String)

---

### 5. Logout
| Field | Value |
|-------|-------|
| **Endpoint** | `logout/` (TBD) |
| **Method** | `POST` |
| **Priority** | 🟡 MEDIUM |
| **Status** | ❌ Not Integrated |
| **Controller** | `profile_menu_controller.dart` |
| **Screen** | `profile_menu_screen.dart` |

**Request Headers:**
- Authorization token (if applicable)

**Expected Response:**
- `success` (bool)
- `message` (String)

---

### 6. Google Login
| Field | Value |
|-------|-------|
| **Endpoint** | `social-login/google/` (TBD) |
| **Method** | `POST` |
| **Priority** | 🟡 MEDIUM |
| **Status** | ❌ Not Integrated |
| **Controller** | `logi_controller.dart` |
| **Screen** | `logiscreen.dart` |

**Request Body:**
- `access_token` (String) - Google OAuth token

**Expected Response:**
- `success` (bool)
- `token` (String) - Session token
- `user` (Object) - User details

---

### 7. OTP Login
| Field | Value |
|-------|-------|
| **Endpoint** | `login-otp/` (TBD) |
| **Method** | `POST` |
| **Priority** | 🟡 MEDIUM |
| **Status** | ❌ Not Integrated |
| **Controller** | `logi_controller.dart` |
| **Screen** | `logiscreen.dart` |

**Request Body:**
- `email` (String) - User's email
- `otp` (int) - OTP code

**Expected Response:**
- `success` (bool)
- `token` (String) - Session token
- `user` (Object) - User details

---

### 8. Get User Profile
| Field | Value |
|-------|-------|
| **Endpoint** | `profile/` (TBD) |
| **Method** | `GET` |
| **Priority** | 🔴 HIGH |
| **Status** | ❌ Not Integrated |
| **Controller** | `profile_menu_controller.dart` |
| **Screen** | `profile_menu_screen.dart` |

**Request Headers:**
- Authorization token (if applicable)

**Expected Response:**
- `user_id` (int)
- `full_name` (String)
- `email` (String)
- `contact_no` (String)
- `company_name` (String)
- `gst_number` (String)
- `pan_number` (String)
- `state` (String)
- `address` (String)
- `profile_image` (String - URL)

---

### 9. Update Profile
| Field | Value |
|-------|-------|
| **Endpoint** | `profile/update/` (TBD) |
| **Method** | `PUT` / `PATCH` |
| **Priority** | 🟡 MEDIUM |
| **Status** | ❌ Not Integrated |
| **Controller** | `profile_menu_controller.dart` |

**Request Body:**
- `full_name` (String) - Optional
- `contact_no` (String) - Optional
- `company_name` (String) - Optional
- `gst_number` (String) - Optional
- `pan_number` (String) - Optional
- `state` (String) - Optional
- `address` (String) - Optional
- `profile_image` (File) - Optional

**Expected Response:**
- `success` (bool)
- `message` (String)
- `user` (Object) - Updated user details

---

### 10. Change Password
| Field | Value |
|-------|-------|
| **Endpoint** | `change-password/` (TBD) |
| **Method** | `POST` |
| **Priority** | 🟡 MEDIUM |
| **Status** | ❌ Not Integrated |
| **Controller** | `profile_menu_controller.dart` |

**Request Body:**
- `current_password` (String)
- `new_password` (String)
- `confirm_password` (String)

**Expected Response:**
- `success` (bool)
- `message` (String)

---

## 2.2 Home Screen APIs

### 11. Get Carousel/Banner Data
| Field | Value |
|-------|-------|
| **Endpoint** | `home/carousel/` (TBD) |
| **Method** | `GET` |
| **Priority** | 🟡 MEDIUM |
| **Status** | ❌ Not Integrated |
| **Controller** | `home_controller.dart` |
| **Screen** | `home_screen.dart` |

**Expected Response:**
```json
{
  "items": [
    {
      "id": 1,
      "title": "Building India Stronger with Steel",
      "image_url": "https://...",
      "redirect_url": "https://..."
    }
  ]
}
```

---

### 12. Get Key Indicators
| Field | Value |
|-------|-------|
| **Endpoint** | `home/key-indicators/` (TBD) |
| **Method** | `GET` |
| **Priority** | 🔴 HIGH |
| **Status** | ❌ Not Integrated |
| **Controller** | `home_controller.dart` |
| **Screen** | `home_screen.dart` |

**Expected Response:**
```json
{
  "indicators": [
    {
      "title": "Crude Steel",
      "value": "60.36",
      "unit": "MT",
      "change": "+4.2%",
      "is_positive": true
    },
    {
      "title": "Finished Steel",
      "value": "71.96",
      "unit": "MT",
      "change": "+5.1%",
      "is_positive": true
    },
    {
      "title": "Consumption",
      "value": "67.70",
      "unit": "MT",
      "change": "+7.2%",
      "is_positive": true
    }
  ]
}
```

---

### 13. Get Latest News
| Field | Value |
|-------|-------|
| **Endpoint** | `home/latest-news/` (TBD) |
| **Method** | `GET` |
| **Priority** | 🔴 HIGH |
| **Status** | ❌ Not Integrated |
| **Controller** | `home_controller.dart` |
| **Screen** | `home_screen.dart` |

**Query Parameters:**
- `page` (int) - Page number (optional)
- `limit` (int) - Items per page (optional)

**Expected Response:**
```json
{
  "news": [
    {
      "id": 1,
      "title": "India's Crude Steel Production",
      "description": "India's crude steel production continues to grow strongly.",
      "date": "2025-06-10",
      "image": "https://...",
      "url": "https://..."
    }
  ],
  "total_count": 50,
  "page": 1
}
```

---

## 2.3 Industry Data APIs

### 14. Get Industry Sectors
| Field | Value |
|-------|-------|
| **Endpoint** | `industry/sectors/` (TBD) |
| **Method** | `GET` |
| **Priority** | 🔴 HIGH |
| **Status** | ❌ Not Integrated |
| **Controller** | `industry_controller.dart` |
| **Screen** | `industry_screen.dart` |

**Expected Response:**
```json
{
  "summary": {
    "label": "Total Crude Steel Production",
    "value": "1,234",
    "unit": "Lakh MT",
    "change": "+2.5%"
  },
  "sectors": [
    {
      "name": "Crude Steel",
      "value": "1,234 Lakh MT",
      "change": "+2.5%",
      "is_up": true,
      "icon": "factory",
      "color": "#1858D9"
    },
    {
      "name": "Finished Steel",
      "value": "1,145 Lakh MT",
      "change": "+3.1%",
      "is_up": true,
      "icon": "architecture",
      "color": "#18A957"
    }
  ]
}
```

---

### 15. Get Industry Sector Details
| Field | Value |
|-------|-------|
| **Endpoint** | `industry/sectors/{sector_id}/` (TBD) |
| **Method** | `GET` |
| **Priority** | 🟡 MEDIUM |
| **Status** | ❌ Not Integrated |
| **Controller** | `industry_controller.dart` |

**Path Parameters:**
- `sector_id` (int) - Sector ID

**Expected Response:**
```json
{
  "id": 1,
  "name": "Crude Steel",
  "value": "1,234 Lakh MT",
  "change": "+2.5%",
  "historical_data": [...],
  "description": "...",
  "trend_chart": [...]
}
```

---

## 2.4 Price Data APIs

### 16. Get Product List
| Field | Value |
|-------|-------|
| **Endpoint** | `prices/products/` (TBD) |
| **Method** | `GET` |
| **Priority** | 🟡 MEDIUM |
| **Status** | ❌ Not Integrated |
| **Controller** | `price_controller.dart` |
| **Screen** | `price_screen.dart` |

**Expected Response:**
```json
{
  "products": [
    {"id": 1, "name": "TMT Bars"},
    {"id": 2, "name": "Steel Sheets"},
    {"id": 3, "name": "Wire Rod"},
    {"id": 4, "name": "Angles"}
  ]
}
```

---

### 17. Get Price by Product and City
| Field | Value |
|-------|-------|
| **Endpoint** | `prices/` (TBD) |
| **Method** | `GET` |
| **Priority** | 🔴 HIGH |
| **Status** | ❌ Not Integrated |
| **Controller** | `price_controller.dart` |
| **Screen** | `price_screen.dart` |

**Query Parameters:**
- `product` (String) - Product name (e.g., "TMT Bars")
- `city` (String) - City name (e.g., "Mumbai")
- `period` (String) - Time period (e.g., "1W", "1M", "3M", "6M", "1Y")

**Expected Response:**
```json
{
  "product": "TMT Bars",
  "city": "Mumbai",
  "current_price": "₹ 56,500",
  "change": "+250",
  "chart_data": [
    {"date": "2025-06-01", "price": 52000},
    {"date": "2025-06-02", "price": 53500}
  ]
}
```

---

### 18. Get City-wise Prices
| Field | Value |
|-------|-------|
| **Endpoint** | `prices/city-wise/` (TBD) |
| **Method** | `GET` |
| **Priority** | 🔴 HIGH |
| **Status** | ❌ Not Integrated |
| **Controller** | `price_controller.dart` |
| **Screen** | `price_screen.dart` |

**Query Parameters:**
- `product` (String) - Product name

**Expected Response:**
```json
{
  "product": "TMT Bars",
  "cities": [
    {
      "city": "Mumbai",
      "price": "₹ 56,500",
      "change": "+250"
    },
    {
      "city": "Delhi",
      "price": "₹ 55,900",
      "change": "+150"
    },
    {
      "city": "Kolkata",
      "price": "₹ 54,900",
      "change": "+250"
    },
    {
      "city": "Chennai",
      "price": "₹ 54,700",
      "change": "+180"
    }
  ]
}
```

---

### 19. Get Price Chart Data
| Field | Value |
|-------|-------|
| **Endpoint** | `prices/chart/` (TBD) |
| **Method** | `GET` |
| **Priority** | 🔴 HIGH |
| **Status** | ❌ Not Integrated |
| **Controller** | `price_controller.dart` |
| **Screen** | `price_screen.dart` |

**Query Parameters:**
- `product` (String) - Product name
- `city` (String) - City name
- `period` (String) - Time period ("1W", "1M", "3M", "6M", "1Y")

**Expected Response:**
```json
{
  "data_points": [
    {"date": "2025-06-01", "price": 52000},
    {"date": "2025-06-02", "price": 53500},
    {"date": "2025-06-03", "price": 55000}
  ]
}
```

---

## 2.5 Reports APIs

### 20. Get Reports List
| Field | Value |
|-------|-------|
| **Endpoint** | `reports/` (TBD) |
| **Method** | `GET` |
| **Priority** | 🔴 HIGH |
| **Status** | ❌ Not Integrated |
| **Controller** | `report_controller.dart` |
| **Screen** | `report_screen.dart` |

**Query Parameters:**
- `category` (String) - Filter by category (All, Annual, Monthly, Bulletin, Database)
- `page` (int) - Page number
- `limit` (int) - Items per page

**Expected Response:**
```json
{
  "reports": [
    {
      "id": 1,
      "title": "Annual Statistics of Indian Iron & Steel Industry 2023-24",
      "file_type": "PDF",
      "file_size": "4.8 MB",
      "category": "Annual",
      "download_url": "https://...",
      "upload_date": "2025-06-01"
    }
  ],
  "total_count": 25,
  "categories": ["Annual", "Monthly", "Bulletin", "Database"]
}
```

---

### 21. Download Report
| Field | Value |
|-------|-------|
| **Endpoint** | `reports/{report_id}/download/` (TBD) |
| **Method** | `GET` |
| **Priority** | 🔴 HIGH |
| **Status** | ❌ Not Integrated |
| **Controller** | `report_controller.dart` |

**Path Parameters:**
- `report_id` (int) - Report ID

**Response:** Binary file stream (PDF/Excel)

---

## 2.6 Support/Tickets APIs

### 22. Get Support Tickets
| Field | Value |
|-------|-------|
| **Endpoint** | `tickets/` (TBD) |
| **Method** | `GET` |
| **Priority** | 🔴 HIGH |
| **Status** | ❌ Not Integrated |
| **Controller** | `support_controller.dart` |
| **Screen** | `support_screen.dart` |

**Query Parameters:**
- `status` (String) - Filter by status (Open, In Progress, Resolved)
- `page` (int) - Page number

**Expected Response:**
```json
{
  "tickets": [
    {
      "id": 1,
      "ticket_id": "#JPC25061001",
      "title": "Report download issue",
      "date": "2025-06-10",
      "status": "Open",
      "priority": "Medium",
      "category": "Report Issue"
    }
  ],
  "summary": {
    "open_count": 12,
    "in_progress_count": 5,
    "resolved_count": 45
  },
  "total_count": 62
}
```

---

### 23. Create New Ticket
| Field | Value |
|-------|-------|
| **Endpoint** | `tickets/create/` (TBD) |
| **Method** | `POST` |
| **Priority** | 🔴 HIGH |
| **Status** | ❌ Not Integrated |
| **Controller** | `new_ticket_controller.dart` |
| **Screen** | `new_ticket_screen.dart` |

**Request Body:**
- `category` (String) - Ticket category
- `priority` (String) - Priority (Low, Medium, High)
- `subject` (String) - Ticket subject
- `description` (String) - Detailed description

**Expected Response:**
```json
{
  "success": true,
  "message": "Ticket created successfully",
  "ticket": {
    "id": 1,
    "ticket_id": "#JPC25061002",
    "status": "Open"
  }
}
```

---

### 24. Get Ticket Details
| Field | Value |
|-------|-------|
| **Endpoint** | `tickets/{ticket_id}/` (TBD) |
| **Method** | `GET` |
| **Priority** | 🟡 MEDIUM |
| **Status** | ❌ Not Integrated |
| **Controller** | `support_controller.dart` |

**Path Parameters:**
- `ticket_id` (int) - Ticket ID

**Expected Response:**
```json
{
  "id": 1,
  "ticket_id": "#JPC25061001",
  "title": "Report download issue",
  "description": "...",
  "status": "Open",
  "priority": "Medium",
  "category": "Report Issue",
  "created_at": "2025-06-10T10:30:00Z",
  "messages": [
    {
      "sender": "user",
      "message": "...",
      "timestamp": "2025-06-10T10:30:00Z"
    }
  ]
}
```

---

### 25. Reply to Ticket
| Field | Value |
|-------|-------|
| **Endpoint** | `tickets/{ticket_id}/reply/` (TBD) |
| **Method** | `POST` |
| **Priority** | 🟡 MEDIUM |
| **Status** | ❌ Not Integrated |

**Path Parameters:**
- `ticket_id` (int) - Ticket ID

**Request Body:**
- `message` (String) - Reply message

**Expected Response:**
```json
{
  "success": true,
  "message": "Reply sent successfully"
}
```

---

## 2.7 Notifications APIs

### 26. Get Notifications
| Field | Value |
|-------|-------|
| **Endpoint** | `notifications/` (TBD) |
| **Method** | `GET` |
| **Priority** | 🔴 HIGH |
| **Status** | ❌ Not Integrated |
| **Controller** | `notification_controller.dart` |
| **Screen** | `notification_screen.dart` |

**Query Parameters:**
- `page` (int) - Page number
- `limit` (int) - Items per page

**Expected Response:**
```json
{
  "notifications": [
    {
      "id": 1,
      "title": "New Report Published",
      "message": "Annual Statistics 2023-24 is now available for download.",
      "date": "2025-06-10T10:30:00Z",
      "icon": "notifications_active",
      "icon_color": "#8064D8",
      "unread": true,
      "redirect_type": "report",
      "redirect_id": 1
    }
  ],
  "unread_count": 5,
  "total_count": 50
}
```

---

### 27. Mark Notification as Read
| Field | Value |
|-------|-------|
| **Endpoint** | `notifications/{notification_id}/read/` (TBD) |
| **Method** | `PUT` / `PATCH` |
| **Priority** | 🟡 MEDIUM |
| **Status** | ❌ Not Integrated |
| **Controller** | `notification_controller.dart` |

**Path Parameters:**
- `notification_id` (int) - Notification ID

**Expected Response:**
```json
{
  "success": true,
  "message": "Notification marked as read"
}
```

---

### 28. Mark All Notifications as Read
| Field | Value |
|-------|-------|
| **Endpoint** | `notifications/read-all/` (TBD) |
| **Method** | `PUT` / `POST` |
| **Priority** | 🟡 MEDIUM |
| **Status** | ❌ Not Integrated |
| **Controller** | `notification_controller.dart` |

**Expected Response:**
```json
{
  "success": true,
  "message": "All notifications marked as read",
  "updated_count": 5
}
```

---

## 2.8 AI Assistant APIs

### 29. Send Chat Message (AI)
| Field | Value |
|-------|-------|
| **Endpoint** | `ai/chat/` (TBD) |
| **Method** | `POST` |
| **Priority** | 🟡 MEDIUM |
| **Status** | ❌ Not Integrated |
| **Controller** | `ai_assistant_controller.dart` |
| **Screen** | `ai_assistant_screen.dart` |

**Request Body:**
- `message` (String) - User's message
- `context` (String) - Optional context (e.g., "steel_production", "market_prices")

**Expected Response:**
```json
{
  "response": "I can help you find steel production data...",
  "suggestions": ["Steel Production Data", "Market Prices"],
  "data": null
}
```

---

### 30. Get AI Quick Actions Context
| Field | Value |
|-------|-------|
| **Endpoint** | `ai/context/` (TBD) |
| **Method** | `GET` |
| **Priority** | 🟢 LOW |
| **Status** | ❌ Not Integrated |
| **Controller** | `ai_assistant_controller.dart` |

**Expected Response:**
```json
{
  "quick_actions": [
    {
      "id": 1,
      "title": "Steel Production Data",
      "icon": "factory",
      "context_key": "steel_production"
    },
    {
      "id": 2,
      "title": "Market Prices",
      "icon": "location_on",
      "context_key": "market_prices"
    }
  ]
}
```

---

## 2.9 Subscription APIs

### 31. Get Subscription Plans
| Field | Value |
|-------|-------|
| **Endpoint** | `subscription/plans/` (TBD) |
| **Method** | `GET` |
| **Priority** | 🟡 MEDIUM |
| **Status** | ❌ Not Integrated |
| **Controller** | `subscription_controller.dart` |
| **Screen** | `subscription_screen.dart` |

**Expected Response:**
```json
{
  "plans": [
    {
      "id": 1,
      "name": "Basic",
      "price": "₹ 999/month",
      "features": ["Feature 1", "Feature 2"],
      "is_popular": false
    }
  ]
}
```

---

### 32. Get User Subscription Status
| Field | Value |
|-------|-------|
| **Endpoint** | `subscription/status/` (TBD) |
| **Method** | `GET` |
| **Priority** | 🟡 MEDIUM |
| **Status** | ❌ Not Integrated |

**Expected Response:**
```json
{
  "has_subscription": true,
  "plan_name": "Premium",
  "start_date": "2025-01-01",
  "end_date": "2026-01-01",
  "is_active": true,
  "features_enabled": ["reports", "prices", "ai_assistant"]
}
```

---

### 33. Subscribe to Plan
| Field | Value |
|-------|-------|
| **Endpoint** | `subscription/subscribe/` (TBD) |
| **Method** | `POST` |
| **Priority** | 🟡 MEDIUM |
| **Status** | ❌ Not Integrated |

**Request Body:**
- `plan_id` (int) - Selected plan ID
- `payment_method` (String) - Payment method
- `payment_token` (String) - Payment token (if using gateway)

**Expected Response:**
```json
{
  "success": true,
  "message": "Subscription activated successfully",
  "subscription": {
    "id": 1,
    "plan_name": "Premium",
    "end_date": "2026-08-20"
  }
}
```

---

## 2.10 Miscellaneous APIs

### 34. Get Saved Reports
| Field | Value |
|-------|-------|
| **Endpoint** | `profile/saved-reports/` (TBD) |
| **Method** | `GET` |
| **Priority** | 🟡 MEDIUM |
| **Status** | ❌ Not Integrated |
| **Controller** | `profile_menu_controller.dart` |

**Expected Response:**
```json
{
  "saved_reports": [
    {
      "id": 1,
      "title": "Annual Statistics 2023-24",
      "saved_date": "2025-06-10",
      "download_url": "https://..."
    }
  ]
}
```

---

### 35. Save Report
| Field | Value |
|-------|-------|
| **Endpoint** | `reports/{report_id}/save/` (TBD) |
| **Method** | `POST` |
| **Priority** | 🟡 MEDIUM |
| **Status** | ❌ Not Integrated |

**Expected Response:**
```json
{
  "success": true,
  "message": "Report saved successfully"
}
```

---

### 36. Get Organisation Details
| Field | Value |
|-------|-------|
| **Endpoint** | `profile/organisation/` (TBD) |
| **Method** | `GET` |
| **Priority** | 🟡 MEDIUM |
| **Status** | ❌ Not Integrated |
| **Controller** | `profile_menu_controller.dart` |

**Expected Response:**
```json
{
  "company_name": "ABC Steel Corp",
  "gst_number": "27AABCU9603R1ZM",
  "pan_number": "AABCU9603R",
  "state": "Maharashtra",
  "address": "123 Steel Market, Mumbai"
}
```

---

### 37. Update Organisation Details
| Field | Value |
|-------|-------|
| **Endpoint** | `profile/organisation/update/` (TBD) |
| **Method** | `PUT` / `PATCH` |
| **Priority** | 🟡 MEDIUM |
| **Status** | ❌ Not Integrated |

**Request Body:**
- `company_name` (String) - Optional
- `gst_number` (String) - Optional
- `pan_number` (String) - Optional
- `state` (String) - Optional
- `address` (String) - Optional

**Expected Response:**
```json
{
  "success": true,
  "message": "Organisation details updated",
  "organisation": {...}
}
```

---

### 38. Get My Subscriptions
| Field | Value |
|-------|-------|
| **Endpoint** | `profile/subscriptions/` (TBD) |
| **Method** | `GET` |
| **Priority** | 🟡 MEDIUM |
| **Status** | ❌ Not Integrated |
| **Controller** | `profile_menu_controller.dart` |

**Expected Response:**
```json
{
  "subscriptions": [
    {
      "id": 1,
      "plan_name": "Premium",
      "start_date": "2025-01-01",
      "end_date": "2026-01-01",
      "status": "active",
      "amount": "₹ 9,999"
    }
  ]
}
```

---

### 39. Update Notification Settings
| Field | Value |
|-------|-------|
| **Endpoint** | `profile/notification-settings/` (TBD) |
| **Method** | `PUT` / `PATCH` |
| **Priority** | 🟢 LOW |
| **Status** | ❌ Not Integrated |

**Request Body:**
- `email_notifications` (bool) - Enable/disable email notifications
- `push_notifications` (bool) - Enable/disable push notifications
- `price_alerts` (bool) - Enable/disable price alerts
- `news_alerts` (bool) - Enable/disable news alerts

**Expected Response:**
```json
{
  "success": true,
  "message": "Notification settings updated",
  "settings": {
    "email_notifications": true,
    "push_notifications": true,
    "price_alerts": true,
    "news_alerts": false
  }
}
```

---

# PART 3: API SUMMARY MATRIX

---

## 3.1 Status Overview

| Status | Count |
|--------|-------|
| ✅ Integrated | 3 |
| ❌ To Integrate | 36 |
| **Total** | **39** |

---

## 3.2 Priority Breakdown

| Priority | Count | APIs |
|----------|-------|------|
| 🔴 HIGH | 16 | Register, Login, Reset Password, Get Profile, Key Indicators, Latest News, Industry Sectors, Product Prices, City Prices, Price Chart, Reports List, Download Report, Support Tickets, Create Ticket, Get Notifications, Get User Profile |
| 🟡 MEDIUM | 18 | Logout, Google Login, OTP Login, Update Profile, Change Password, Carousel, Sector Details, Product List, Ticket Details, Reply to Ticket, Mark Read, Mark All Read, AI Chat, Subscription Plans, Subscription Status, Subscribe, Saved Reports, Organisation |
| 🟢 LOW | 2 | AI Quick Actions, Notification Settings |

---

## 3.3 File Structure for New Services

```
lib/
├── app/
│   └── services/
│       ├── login_service.dart           ✅ EXISTS
│       ├── otp_service.dart             ✅ EXISTS
│       ├── register_service.dart        ✅ EXISTS
│       ├── home_service.dart            🔲 CREATE
│       ├── industry_service.dart        🔲 CREATE
│       ├── price_service.dart           🔲 CREATE
│       ├── report_service.dart          🔲 CREATE
│       ├── ticket_service.dart          🔲 CREATE
│       ├── notification_service.dart    🔲 CREATE
│       ├── profile_service.dart         🔲 CREATE
│       ├── subscription_service.dart    🔲 CREATE
│       ├── ai_service.dart              🔲 CREATE
│       └── auth_service.dart            🔲 CREATE
```

---

## 3.4 Recommended Implementation Order

### Phase 1: Core Features (Week 1-2)
1. ✅ Login API (Already done)
2. ✅ Register API (Already done)
3. ✅ OTP API (Already done)
4. 🔲 Reset Password API
5. 🔲 Logout API
6. 🔲 Get User Profile API

### Phase 2: Home & Industry (Week 2-3)
7. 🔲 Get Key Indicators API
8. 🔲 Get Latest News API
9. 🔲 Get Carousel API
10. 🔲 Get Industry Sectors API

### Phase 3: Prices (Week 3-4)
11. 🔲 Get Product List API
12. 🔲 Get Price by Product/City API
13. 🔲 Get City-wise Prices API
14. 🔲 Get Price Chart API

### Phase 4: Reports (Week 4-5)
15. 🔲 Get Reports List API
16. 🔲 Download Report API
17. 🔲 Save Report API
18. 🔲 Get Saved Reports API

### Phase 5: Support & Notifications (Week 5-6)
19. 🔲 Get Support Tickets API
20. 🔲 Create Ticket API
21. 🔲 Get Ticket Details API
22. 🔲 Reply to Ticket API
23. 🔲 Get Notifications API
24. 🔲 Mark as Read API

### Phase 6: Profile & Subscription (Week 6-7)
25. 🔲 Update Profile API
26. 🔲 Change Password API
27. 🔲 Organisation APIs
28. 🔲 Subscription APIs

### Phase 7: AI & Extras (Week 7-8)
29. 🔲 AI Chat API
30. 🔲 Social Login APIs
31. 🔲 Notification Settings API

---

# PART 4: TECHNICAL NOTES

---

## 4.1 Authentication Headers

All authenticated API calls should include:
```
Headers:
  Content-Type: application/json
  Accept: application/json
  X-CSRFToken: <csrf_token_from_cookie>
  Referer: https://staging.jpcsteel.com/
```

## 4.2 Error Response Format

Standard error response format:
```json
{
  "success": false,
  "message": "Error description",
  "errors": {
    "field_name": ["Error message"]
  }
}
```

## 4.3 Pagination Format

Paginated responses:
```json
{
  "data": [...],
  "meta": {
    "current_page": 1,
    "total_pages": 10,
    "total_count": 100,
    "per_page": 10
  }
}
```

---

## Document Generated By
**JPC Steel API Integration Analysis Tool**  
**Date:** August 20, 2026  
**Version:** 1.0

---

*End of Document*
