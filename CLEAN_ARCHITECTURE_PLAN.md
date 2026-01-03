
# Clean Architecture Migration Plan

This document outlines the plan to migrate all screens in the Learner App to a Clean Architecture structure using BLoC for state management.

## Goals
- **Standardized Architecture**: Domain (Entities, Repositories, Use Cases), Data (Models, Data Sources, Repositories Impl), Presentation (BLoCs, Screens).
- **Mock Data**: Use JSON files in `assets/json/` to simulate API responses.
- **Pagination & Filtering**: Implement repository logic to handle `page`, `limit`, and filter parameters.
- **Code Generation**: Use `build_runner` for JSON serialization and Dependency Injection.

## Architecture Guidelines

### 1. Domain Layer (`lib/domain/`)
Centralized domain definitions.
- **Entities**: Pure Dart classes representing core business objects (Equatable).
- **Repositories**: Abstract interfaces defining data operations.
- **Use Cases**: Encapsulate specific business rules (e.g., `GetCoursesUseCase`).

### 2. Data Layer (`lib/features/[feature]/data/` or `lib/data/`)
- **Models**: DTOs extending Entities. Annotated with `@JsonSerializable()` to generate `fromJson` and `toJson` methods automatically.
- **Data Sources**: `Mock[Feature]DataSource` reading from JSON assets in `assets/json/`.
- **Repository Implementations**: Implement domain repositories. Map Models to Entities and handle pagination/filtering.

### 3. Presentation Layer (`lib/features/[feature]/presentation/`)
- **BLoCs**: Handle events and emit states (`Loading`, `Loaded`, `Error`).
- **Screens**: Wrapped in `BlocProvider` and `BlocBuilder` to react to state changes.

### 4. Dependency Injection (`lib/core/di/`)
Use `get_it` and `injectable` for managing dependencies.
- **Network Service**: Register `DioNetworkService` (or `MockNetworkService`) as `@singleton`.
- **Data Sources**: Register as `@lazySingleton`.
- **Repositories**: Register implementations as `@LazySingleton(as: IRepository)`.
- **Use Cases**: Register as `@lazySingleton` or `@injectable`.
- **BLoCs**: Register as `@injectable`.

## Feature Breakdown

### 1. Dashboard (`lib/features/dashboard`)
**Screens**: `HomeScreen`, `CourseCatalogScreen`
- **Domain**: `Course` entity.
- **Data**: `CourseModel` (@JsonSerializable), `MockDashboardDataSource`.
- **BLoC**: `DashboardBloc`, `CourseCatalogBloc`.
- **JSON**: `assets/json/courses.json`.

### 2. Learning (`lib/features/learning`)
**Screens**: `MyLearningScreen`, `CourseDetailScreen`, `LessonPlayerScreen`
- **Domain**: `EnrolledCourse`, `Lesson`, `CourseDetail`.
- **Data**: `EnrolledCourseModel`, `LessonModel` (@JsonSerializable).
- **BLoC**: `MyLearningBloc`, `CourseDetailBloc`, `LessonPlayerBloc`.
- **JSON**: `assets/json/my_learning.json`, `assets/json/course_details.json`.

### 3. Auth (`lib/features/auth`)
**Screens**: `LoginScreen`, `RegisterScreen`, `ForgotPasswordScreen`
- **Domain**: `User` entity.
- **Data**: `UserModel` (@JsonSerializable).
- **BLoC**: `AuthBloc`, `ForgotPasswordBloc`.
- **JSON**: `assets/json/user_profile.json` (for login response).

### 4. Account (`lib/features/account`)
**Screens**: `ProfileScreen`, `EditProfileScreen`, `SettingsScreen`
- **Domain**: `UserProfile`, `Settings`.
- **Data**: `UserProfileModel` (@JsonSerializable).
- **BLoC**: `ProfileBloc`, `SettingsBloc`.
- **JSON**: `assets/json/user_profile.json`.

### 5. Social (`lib/features/social`)
**Screens**: `NotificationsScreen`, `DiscussionThreadScreen`
- **Domain**: `Notification`, `DiscussionPost`.
- **Data**: `NotificationModel`, `DiscussionPostModel` (@JsonSerializable).
- **BLoC**: `NotificationBloc`, `DiscussionBloc`.
- **JSON**: `assets/json/notifications.json`.

### 6. Assessment (`lib/features/assessment`)
**Screens**: `QuizScreen`, `AnalyticsScreen`
- **Domain**: `Quiz`, `Question`, `LearningStats`.
- **Data**: `QuizModel`, `LearningStatsModel` (@JsonSerializable).
- **BLoC**: `QuizBloc`, `AnalyticsBloc`.
- **JSON**: `assets/json/quiz.json`.

## Implementation Steps

1.  **Setup Assets**: Create `assets/json/` and populate JSON files.
2.  **Update Setup**: Ensure `pubspec.yaml` includes `assets/json/`.
3.  **Domain Layer**: Define Entities and Repository Interfaces.
4.  **Data Layer**: 
    - Create Models with `@JsonSerializable`.
    - Run `flutter pub run build_runner build` to generate `g.dart` files.
    - Implement Mock Data Sources reading from `assets/json/` and Repositories.
5.  **DI Setup**: Decorate classes with `injectable` annotations.
6.  **BLoC Implementation**: Create BLoCs and inject Use Cases.
7.  **Screen Refactor**: Connect UI to BLoCs.
8.  **Run Build Runner**: `flutter pub run build_runner build --delete-conflicting-outputs` to generate DI and Serialization code.
