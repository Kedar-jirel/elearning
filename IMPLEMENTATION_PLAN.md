# Learner App Implementation Plan

This plan outlines the transformation of the Flutter project into a full-featured Learner App, adhering to the provided UI, Visual, and Flow guidelines.

## User Review Required

> [!IMPORTANT]
> The app will transition from a simple counter app to a multi-feature educational platform. This involves significant changes to `main.dart` and the creation of a new directory structure.

## UI Screens & Modules Implementation

The following modules will be implemented as separate features in the `lib/features/` directory:

| Module | Features / Screens |
|--------|-------------------|
| **Onboarding** | Splash Screen, Onboarding Carousel |
| **Auth** | Login, Register, Forgot Password Flow |
| **Dashboard** | Home Screen, Course Catalog |
| **Learning** | Course Detail, My Learning, Course Content, Video Player, PDF Viewer |
| **Assessment** | Quizzes, Quiz Results, Progress Analytics |
| **Social & Support** | Notifications, Discussion Board, In-App Announcements, Help & Support |
| **Utilities** | Offline Mode / Downloads |
| **Account** | Profile Screen, Settings, Privacy & Security |

## Proposed Changes

### Core & Theming

#### [NEW] [app_colors.dart](file:///Users/mac/Documents/elearning/lib/core/theme/app_colors.dart)
Define the color palette:
- Primary: Deep Blue / Maroon
- Secondary: Accent Orange / Yellow
- Background: Light (White/Light Gray), Dark (Dark Gray/Black)

#### [NEW] [app_theme.dart](file:///Users/mac/Documents/elearning/lib/core/theme/app_theme.dart)
Define `ThemeData`:
- Typography: Bold Serif for headings (18–24pt), Sans-serif for body (14–16pt).
- UI Components: Rounded corners for buttons (8–12dp) and cards (12dp).

### Navigation Framework

#### [MODIFY] [pubspec.yaml](file:///Users/mac/Documents/elearning/pubspec.yaml)
Add dependencies: `google_fonts`, `carousel_slider`, `flutter_svg`, `video_player`, `flutter_pdfview`, `fl_chart`.

#### [NEW] [main_navigation_screen.dart](file:///Users/mac/Documents/elearning/lib/features/navigation/main_navigation_screen.dart)
Implement the 5-tab Bottom Navigation Bar: Home, Courses, My Learning, Notifications, Profile.

### Feature Implementation (Phased)

#### [Phase 1] Onboarding & Auth [DONE]
- [x] Splash Screen with auto-redirect.
- [x] Onboarding Carousel slides.
- [x] Login/Register forms with validation and brand styling.
- [x] Forgot Password multi-step flow.

#### [Phase 2] Dashboard & Catalog [IN PROGRESS]
- [NEW] **Home Screen**: Dynamic sections for "Continue Learning", "Featured Courses", and "Live Classes".
- [NEW] **Course Catalog**: Listing with search and a filter bottom sheet.
- [NEW] **Notifications Screen**: Unread management with primary accent markers.

#### [Phase 3] Course Content & Learning
- [NEW] **Course Detail**: Comprehensive info with tabs (Overview/Syllabus/Instructor/Reviews).
- [NEW] **My Learning**: Tracking ongoing and completed courses with progress cards.
- [NEW] **Lesson Player**: Integrated Video player (with bookmarking) and PDF viewer.
- [NEW] **Discussion Board**: Course-specific Q&A threads.

#### [Phase 4] Assessments & Analytics
- [NEW] **Quizzes**: MCQ interface with a timer and results summary.
- [NEW] **Analytics Dashboard**: Minimalistic charts for study time and completion rings.

#### [Phase 5] Account & Settings
- [NEW] **Profile**: Edit form and subscription status.
- [NEW] **Settings**: Theme toggles and language selection.
- [NEW] **Offline Mode**: Download manager and offline content access.

## Verification Plan

### Automated Tests
- Running `flutter analyze` after each major component addition.
- Widget tests for critical paths (Login success, Search functionality).

### Manual Verification
- **Visual Audit**: Compare every screen against the "Global Visual Guidelines".
- **Interaction Check**: Verify ripple effects, smooth transitions, and accessibility (48x48dp targets).
- **Offline Simulation**: Test navigation while airplane mode is simulated (if logic is present).
