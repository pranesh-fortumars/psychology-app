
# ClarityMind Blueprint

## Overview

ClarityMind is a mobile application that connects users with therapists, providing a calm and professional environment for managing mental well-being. The platform supports three user roles: Admin, Doctor/Therapist, and Patient, each with specific permissions and functionalities.

## Style, Design, and Features

### UI and Design Mandate (Critical)

- **Aesthetics:** The UI will be calm, professional, and psychologically comforting.
- **Color Palette:** A pale color style guide will be strictly followed, using only mild and soft color tones. Dark shades and red tones are prohibited across all UI elements.

### User Roles and Access Control

- **Admin:**
    - Dedicated login.
    - Exclusive authority to create Doctor/Therapist IDs.
    - System configuration, user management, and platform oversight.
- **Doctor/Therapist:**
    - Dedicated login (ID created by Admin).
    - Manage personal and public profiles.
    - View patient reports and feedback.
    - Conduct therapy sessions.
- **Patient:**
    - Self-registration and login.
    - Schedule appointments.
    - Coin recharge system.
    - View personal session history (last 30 days).

### Therapist Profile Module

- **Public Profile:**
    - Star Rating system.
    - Feedback section for patient reviews.
- **Private Profile:**
    - Internal Report Generation for patient sessions.
    - Suggestions section for professional recommendations.

### Data Management and Security

- **Patient History Retention Limit (DM-401):** Patient session history will be stored for a maximum of 30 days.
- **Auto-Delete Feature (DM-402):** An automated process will permanently delete patient history data after the 30-day retention period.

## Implementation Plan

1.  **Update Theme:** I will first update the theme to match the pale color style guide.
2.  **Implement User Roles:** I will then create the authentication and authorization flows for each user role.
3.  **Build Therapist Profile:** Next, I will build the therapist profile module with all the specified features.
4.  **Implement Data Management:** Finally, I will implement the data retention and auto-delete features.
