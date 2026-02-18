# EventHub Flutter App - Visual Overview & Screen Guide

## 🎨 Design Language

### Color Palette
```
Primary:   #9D4EDD (Neon Purple) ⬤ 
Secondary: #3A86FF (Neon Blue)   ⬤
Accent:    #00D9FF (Cyan)        ⬤
Dark:      #0A0E27 (Background) ⬛
Card:      #1A1F4B              ⬜
Text:      #FFFFFF (Primary)    ⚪
Text:      #B0B3D9 (Secondary)  ⚫
Success:   #00FF88 (Green)      🟢
Error:     #FF3B5C (Red)        🔴
```

### Typography Hierarchy
```
H1: 32px Bold      - Page titles
H2: 24px SemiBold  - Section headers  
Body: 14px Regular - Main text
Caption: 12px      - Helper text
```

---

## 📱 Screen Flow Diagram

```
┌─────────────────────────────────────────────────────────────┐
│                    SPLASH SCREEN (3.5s)                     │
│  - Flash animation effect                                   │
│  - Gradient logo with shimmer                               │
│  - 20 particle animations                                   │
│  Image: splash_3_flash.jpg                                  │
└──────────────────┬──────────────────────────────────────────┘
                   │
                   ↓
┌─────────────────────────────────────────────────────────────┐
│              ONBOARDING SCREEN (3 pages)                    │
│  ┌─────────────────────────────────────────────────────┐   │
│  │ Page 1: Discover Events                             │   │
│  │ - Illustration with people searching                │   │
│  │ Image: onboarding_1.jpg                             │   │
│  └─────────────────────────────────────────────────────┘   │
│  ┌─────────────────────────────────────────────────────┐   │
│  │ Page 2: Book Tickets                                │   │
│  │ - Illustration with payment concept                 │   │
│  │ Image: onboarding_2.jpg                             │   │
│  └─────────────────────────────────────────────────────┘   │
│  ┌─────────────────────────────────────────────────────┐   │
│  │ Page 3: Attend Live                                 │   │
│  │ - Illustration with video streaming                 │   │
│  │ Image: onboarding_3.jpg                             │   │
│  └─────────────────────────────────────────────────────┘   │
│  [Get Started Button]                                       │
└──────────────────┬──────────────────────────────────────────┘
                   │
        ┌──────────┼──────────┐
        │          │          │
        ↓          ↓          ↓
    [Login]  [Signup]  [Skip]
        │          │
        │          └─────────┐
        ↓                     ↓
    ┌──────────────┐  ┌──────────────┐
    │ LOGIN SCREEN │  │ SIGNUP SCREEN│
    └──────┬───────┘  └──────┬───────┘
           │                 │
           └────────┬────────┘
                    ↓
        ┌─────────────────────────┐
        │ ROLE SELECTION SCREEN   │
        │ • User / Organizer      │
        └────────┬────────────────┘
                 ↓
        ┌──────────────────────────┐
        │   HOME SCREEN            │
        │ ┌──────────────────────┐ │
        │ │ Hero Banner Image    │ │ home_hero.jpg
        │ │ (300h × full width)  │ │
        │ └──────────────────────┘ │
        │ ┌──────────────────────┐ │
        │ │ Featured Events      │ │ featured_event_1/2/3.jpg
        │ │ Carousel (3 items)   │ │
        │ └──────────────────────┘ │
        │ ┌──────────────────────┐ │
        │ │ 6 Categories Grid    │ │ category_icons
        │ │ [Music] [Sports]     │ │
        │ │ [Tech] [Food]        │ │
        │ │ [Art] [Business]     │ │
        │ └──────────────────────┘ │
        │ ┌──────────────────────┐ │
        │ │ Recommended Events   │ │ event_placeholder.jpg
        │ │ [Event] [Event]      │ │
        │ │ [Event]              │ │
        │ └──────────────────────┘ │
        └────────┬─────────────────┘
                 │
    ┌────────────┼────────────┐
    ↓            ↓            ↓
[Event]      [Search]    [Profile]
[Detail]     [Screen]    [Screen]
    │
    ↓
┌─────────────────────────────────────────────────────────────┐
│          EVENT DETAIL SCREEN                                │
│  ┌───────────────────────────────────────────────────────┐  │
│  │ Hero Image Banner (350h)  featured_event_1.jpg       │  │
│  │ [Back] [Share]                                        │  │
│  │ Title: Music Festival 2024                           │  │
│  │ Location: Madison Square Garden, NYC                 │  │
│  └───────────────────────────────────────────────────────┘  │
│  About Event                                                 │
│  Description text...                                         │
│  ┌───────────────────────────────────────────────────────┐  │
│  │ Organizer Card:     organizer_avatar.jpg             │  │
│  │ [Avatar] EventPro Productions  [Follow]              │  │
│  │ Rating: ★★★★★ 4.8 (245 reviews)                    │  │
│  └───────────────────────────────────────────────────────┘  │
│  Ticket Options:                                             │
│  [Standard $45]  [VIP $85]  [Premium $125]                 │
│  Reviews (2+)                                                │
│  ┌───────────────────────────────────────────────────────┐  │
│  │ [Avatar] John Doe  ★★★★☆                            │  │
│  │ "Amazing event! Great organization"                 │  │
│  └───────────────────────────────────────────────────────┘  │
│  ┌───────────────────────────────────────────────────────┐  │
│  │         [Price From $45] [Book Now] →               │  │
│  └───────────────────────────────────────────────────────┘  │
└──────────────────┬──────────────────────────────────────────┘
                   │
                   ↓
┌─────────────────────────────────────────────────────────────┐
│          SEAT SELECTION SCREEN                              │
│  ┌───────────────────────────────────────────────────────┐  │
│  │ Background: seat_selection_bg.jpg                    │  │
│  │ Theater Layout Visualization                         │  │
│  │                                                       │  │
│  │    STAGE                                             │  │
│  │  [A] [✓A] [A] [A] [A]  (Selected in neon)          │  │
│  │  [A] [A]  [A] [A] [A]                              │  │
│  │  [A] [X]  [A] [A] [A]  (X = Unavailable)           │  │
│  │  [A] [A]  [A] [A] [A]                              │  │
│  │                                                       │  │
│  │ Selected Seats: A1, A5                              │  │
│  │ Total: $170 (2 × VIP $85)                           │  │
│  │        [Continue] →                                 │  │
│  └───────────────────────────────────────────────────────┘  │
└──────────────────┬──────────────────────────────────────────┘
                   │
                   ↓
┌─────────────────────────────────────────────────────────────┐
│          TICKET SUMMARY SCREEN                              │
│  ┌───────────────────────────────────────────────────────┐  │
│  │ Event: Music Festival 2024                           │  │
│  │ Date: Apr 15, 2024 • 7:00 PM                        │  │
│  │ Seats: A1, A5 (VIP)                                 │  │
│  │ Quantity: 2 Tickets                                  │  │
│  └───────────────────────────────────────────────────────┘  │
│  Ticket Breakdown:                                           │
│  • VIP Ticket × 2      = $170.00                            │
│  • Convenience Fee     = $5.00                              │
│  ┌───────────────────────────────────────────────────────┐  │
│  │ Subtotal             $175.00                         │  │
│  │ [Apply Coupon Code]                                 │  │
│  │ Total                $175.00                         │  │
│  │        [Continue to Payment] →                      │  │
│  └───────────────────────────────────────────────────────┘  │
└──────────────────┬──────────────────────────────────────────┘
                   │
                   ↓
┌─────────────────────────────────────────────────────────────┐
│          PAYMENT SCREEN                                     │
│  Image: payment_methods.jpg                                 │
│  ┌───────────────────────────────────────────────────────┐  │
│  │ Select Payment Method                                │  │
│  │                                                       │  │
│  │ [✓] Credit Card                                     │  │
│  │     Card Number: •••• •••• •••• 4242               │  │
│  │     Exp: 12/25                                      │  │
│  │                                                       │  │
│  │ [ ] Debit Card                                      │  │
│  │ [ ] Google Pay                                      │  │
│  │ [ ] Apple Pay                                       │  │
│  │ [ ] Wallet Balance                                  │  │
│  │                                                       │  │
│  │ Amount: $175.00                                     │  │
│  │        [Proceed to Payment] →                       │  │
│  └───────────────────────────────────────────────────────┘  │
└──────────────────┬──────────────────────────────────────────┘
                   │
                   ↓ (Payment Processing)
                   │
┌─────────────────────────────────────────────────────────────┐
│       BOOKING CONFIRMATION SCREEN                           │
│  Image: booking_success.jpg (with confetti animation)      │
│                                                             │
│          ✓  (checkmark - elastic animation)               │
│                                                             │
│       BOOKING CONFIRMED!                                   │
│   Your tickets have been successfully booked              │
│                                                             │
│  ┌───────────────────────────────────────────────────────┐ │
│  │ Event: Music Festival 2024                           │ │
│  │ Date: Apr 15, 2024 • 7:00 PM                        │ │
│  │ Seats: A1, A5 (VIP - 2 Tickets)                    │ │
│  │ Booking ID: #BK-2024-5847                           │ │
│  │ Total Amount: $175.00  ✓ Paid                       │ │
│  └───────────────────────────────────────────────────────┘ │
│                                                             │
│  ┌───────────────────────────────────────────────────────┐ │
│  │           [QR CODE]                                 │ │
│  │      Show this QR code at the venue                 │ │
│  └───────────────────────────────────────────────────────┘ │
│                                                             │
│  [⬇ Download Tickets]                                     │
│  [📤 Share with Friends]                                   │
│  [🏠 Back to Home]                                         │
│                                                             │
└──────────────────┬──────────────────────────────────────────┘
                   │
                   ↓
        ┌──────────┴──────────┐
        ↓                     ↓
   [My Tickets]         [Profile]
        │                     │
        ↓                     ↓
    ┌──────────────┐  ┌──────────────────┐
    │ MY TICKETS   │  │ PROFILE SCREEN   │
    │              │  │                  │
    │ Active Tabs: │  │ Hero Background  │
    │ • Active (1) │  │ profile_hero.jpg │
    │ • Past (18)  │  │                  │
    │ • Cancelled  │  │ [Avatar]         │
    │              │  │ Sarah Johnson    │
    │ [Music       │  │ ✓ Verified      │
    │  Festival    │  │                  │
    │  Apr 15]     │  │ Stats:           │
    │              │  │ • 24 Events      │
    │ [Tech Conf   │  │ • 18 Attended    │
    │  Apr 20]     │  │ • 12 Saved       │
    │              │  │                  │
    │ [Sports      │  │ Tabs:            │
    │  May 5]      │  │ 📋 My Tickets    │
    │              │  │ 💾 Saved Events  │
    │              │  │ ⭐ Reviews       │
    │              │  │                  │
    │              │  │ Settings:        │
    │              │  │ 👤 Edit Profile  │
    │              │  │ 🔒 Password      │
    │              │  │ 🔔 Notifications │
    │              │  │ 💳 Payment       │
    │              │  │                  │
    │              │  │ [Logout]         │
    └──────────────┘  └──────────────────┘
```

---

## 🎬 Animation Timeline Reference

### Splash Screen
```
0ms ─────────────────────────────── 600ms: Background fade-in
    
100ms ──── 1600ms: Logo scale animation (elasticOut)
    0 → 1.0 (bouncy pop effect)

600ms ───────────────────── 2400ms: Logo shimmer (repeating)

600ms ──── 1800ms: Text fade-in + drop shadow

0ms ──────────────────────── 2000ms: Particle animations (20x)
    Each particle: scale 1→1.5, then fade out

3000ms → Navigation to next screen
```

### Home Screen
```
0ms: Page load
  0-100ms: All items prepare
  100ms: Featured banner slides up
  200-300ms: Featured carousel scales in
  300-400ms: Categories grid appears
  400-500ms: Recommended items slide left (staggered)
```

### Event Detail Screen
```
0ms: Hero image loads with parallax
  Scroll offset 0-200px: Image moves slower (-parallax)
  
0-100ms: Info chips fade in
0-150ms: Organizer card slides up
0-200ms: Ticket options slide up (staggered)
0-300ms: Reviews slide up (staggered)
```

### Booking Confirmation
```
0ms ─────── 2000ms: Overall animation sequence
  0-600ms: Checkmark scale animation (elasticOut)
  300-2000ms: Title + text fade in (staggered)
  300-1000ms: Confetti particle burst
    Each particle: scale 1→0, slide down-outward
  600-1200ms: Details card slides up
  600-1400ms: QR code slides up
  600-1600ms: Button slides up (staggered)
```

---

## 🎨 Component Gallery

### Glassmorphic Card
```
┌─────────────────────────────────────┐
│  ░░░░ Frosted Glass Effect ░░░░    │
│  ▒▒▒▒ Semi-transparent bg ▒▒▒▒    │
│  ▓▓▓▓ Neon border accent ▓▓▓▓    │
│  Content goes here...             │
│  With blurred background behind    │
└─────────────────────────────────────┘
  • Background: Color(0xFF1A1F4B)
  • Border: Color(0xFF9D4EDD) @ 0.2 opacity
  • Shadow: Color(0xFF9D4EDD) @ 0.1 opacity
```

### Gradient Button
```
 ┌─────────────────────────┐
 │ GRADIENT BUTTON TEXT    │  ← Elevation effect
 └─────────────────────────┘
  ╱╱╱╱╱ Gradient fill:
  • Top: Color(0xFF9D4EDD)
  • Bottom: Color(0xFF3A86FF)
  ╲╲╲╲╲ Glow shadow effect
    - Color(0xFF9D4EDD) @ 0.4 opacity
    - 15-20px blur radius
```

### Info Chip
```
  [ 📅 Apr 15, 2024 ]
  • Border radius: 20px (pill shape)
  • Background: Color(0xFF9D4EDD) @ 0.15 opacity
  • Border: Color(0xFF9D4EDD) @ 0.3 opacity
  • Icon color: Color(0xFF9D4EDD)
  • Text color: Color(0xFF9D4EDD)
```

### Loading Spinner
```
     ↙ ↖
   ↙     ↖
  →         ←
 ↘         ↗
   ↘     ↗
     ↘ ↗
     
  • Circular progress indicator
  • Stroke width: 2px
  • Color: Color(0xFF00D9FF) @ 0.7 opacity
  • Animation: 2000ms full rotation
```

---

## 📸 Image Asset Directory

```
assets/images/
├── App Icons (3 variants)
│  ├── app_icon_1.jpg ........... [512×512] Main gradient
│  ├── app_icon_2.jpg ........... [512×512] Geometric
│  └── app_icon_3.jpg ........... [512×512] Holographic
│
├── Splash Screens (3 variants)
│  ├── splash_1.jpg ............. [1080×1920] Particles
│  ├── splash_2.jpg ............. [1080×1920] Holographic
│  └── splash_3_flash.jpg ........ [1080×1920] Flash burst
│
├── Screen Backgrounds
│  ├── login_bg.jpg ............. [1080×1920] Login screen
│  ├── home_hero.jpg ............ [1080×600] Home banner
│  ├── profile_hero.jpg ......... [1080×600] Profile header
│  ├── seat_selection_bg.jpg .... [1080×1920] Booking screen
│  └── organizer_dashboard.jpg .. [1080×600] Organizer hero
│
├── Featured Events (3)
│  ├── featured_event_1.jpg ...... [600×400] Music festival
│  ├── featured_event_2.jpg ...... [600×400] Tech conference
│  └── featured_event_3.jpg ...... [600×400] Sports event
│
├── Illustrations
│  ├── onboarding_1.jpg ......... [1080×400] Discover events
│  ├── onboarding_2.jpg ......... [1080×400] Book tickets
│  ├── onboarding_3.jpg ......... [1080×400] Attend live
│  ├── signup_illustration.jpg .. [500×500] Signup concept
│  ├── role_selection_hero.jpg .. [1080×600] Role selection
│  ├── payment_methods.jpg ....... [600×400] Payment options
│  ├── booking_success.jpg ....... [600×600] Success celebrate
│  ├── tickets_hero.jpg ......... [1080×600] My tickets
│  ├── event_placeholder.jpg .... [400×300] Event card default
│  ├── organizer_avatar.jpg ..... [256×256] User profile avatar
│  └── empty_state.jpg .......... [400×400] No events found
│
└── Categories (6 icons)
   ├── music_icon.jpg ........... [256×256] Music category
   ├── sports_icon.jpg .......... [256×256] Sports category
   ├── tech_icon.jpg ............ [256×256] Tech category
   ├── food_icon.jpg ............ [256×256] Food category
   ├── art_icon.jpg ............. [256×256] Art category
   └── business_icon.jpg ........ [256×256] Business category

Total: 20+ High-quality images
Format: JPG (optimized)
Color: Neon Dark Theme
```

---

## 🎯 Animation Effects Used

```
┌─────────────────────────────────────────────────────┐
│             ANIMATION EFFECTS CATALOG                │
├─────────────────────────────────────────────────────┤
│                                                     │
│  1. Fade-In         [   ........ → ████████ ]     │
│  2. Slide-In-Up     [           ↑ ████████ ]     │
│  3. Slide-In-Left   [      → ████████       ]     │
│  4. Scale           [ ◇ ... → ████████ ]         │
│  5. Elastic Scale   [ ◇...↗ BOUNCE ↙...████ ]   │
│  6. Parallax        [ ╱╱╱╱ Scroll Offset ]       │
│  7. Shimmer         [ ✨ Glow Animation ]        │
│  8. Confetti        [ 🎊 Particle Burst ]        │
│  9. Rotation        [ ⟳ Spinner 360° ]          │
│  10. Pulse          [ ◯ ◯ ◯ Size Pulse ]        │
│                                                     │
└─────────────────────────────────────────────────────┘
```

---

## 📊 Screen Dimensions Reference

### Mobile (360×800) - Portrait
```
Splash: 360×800 (full screen)
  - Logo: 120×120 (centered)
  - Text: Dynamic width
  - Particles: 8 × scattered

Home: 360×800
  - AppBar: 56px
  - Hero Banner: 280×full
  - Carousel: 200×280 (horizontal scroll)
  - Categories: 3 columns × 2 rows
```

### Tablet (768×1024) - Landscape
```
Home: 768×1024
  - AppBar: 56px
  - Hero Banner: 350×full
  - Carousel: 280×400 (larger cards)
  - Categories: 4 columns × 2 rows
  - Recommended: 2 columns
```

---

## ✨ Visual Polish Checklist

- ✅ All text uses Poppins font
- ✅ All icons use neon colors
- ✅ All cards have glassmorphic design
- ✅ All buttons have gradient + glow
- ✅ All transitions are 300-600ms
- ✅ All shadows use neon colors
- ✅ All borders are 1-2px
- ✅ All spacing uses design system (4px grid)
- ✅ All images are high-quality JPG
- ✅ All animations are smooth 60fps

---

This visual overview gives you a complete picture of how all screens fit together, what animations are used where, and how the design system creates a cohesive user experience throughout the app!
