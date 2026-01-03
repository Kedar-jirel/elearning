// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../domain/repositories/account_repository.dart' as _i810;
import '../../domain/repositories/assessment_repository.dart' as _i722;
import '../../domain/repositories/auth_repository.dart' as _i1073;
import '../../domain/repositories/course_repository.dart' as _i577;
import '../../domain/repositories/learning_repository.dart' as _i610;
import '../../domain/repositories/social_repository.dart' as _i367;
import '../../domain/repository/analytics_repository.dart' as _i761;
import '../../domain/repository/auth_repository.dart' as _i614;
import '../../domain/repository/course_repository.dart' as _i1068;
import '../../domain/repository/learning_repository.dart' as _i1019;
import '../../domain/repository/quiz_repository.dart' as _i955;
import '../../domain/usecase/get_courses_usecase.dart' as _i642;
import '../../domain/usecase/get_quiz_usecase.dart' as _i420;
import '../../domain/usecase/login_usecase.dart' as _i158;
import '../../domain/usecase/submit_quiz_usecase.dart' as _i649;
import '../../domain/usecases/account/account_usecases.dart' as _i295;
import '../../domain/usecases/assessment/assessment_usecases.dart' as _i523;
import '../../domain/usecases/auth/auth_usecases.dart' as _i725;
import '../../domain/usecases/dashboard/get_courses.dart' as _i234;
import '../../domain/usecases/dashboard/get_featured_courses.dart' as _i541;
import '../../domain/usecases/dashboard/search_courses.dart' as _i656;
import '../../domain/usecases/learning/get_course_detail.dart' as _i276;
import '../../domain/usecases/learning/get_enrolled_courses.dart' as _i93;
import '../../domain/usecases/social/social_usecases.dart' as _i1033;
import '../../features/account/data/datasources/mock_account_datasource.dart'
    as _i407;
import '../../features/account/data/repositories/account_repository_impl.dart'
    as _i857;
import '../../features/account/edit_profile/bloc/edit_profile_bloc.dart'
    as _i909;
import '../../features/account/presentation/bloc/profile_bloc.dart' as _i254;
import '../../features/account/presentation/bloc/settings_bloc.dart' as _i13;
import '../../features/assessment/data/datasources/mock_assessment_datasource.dart'
    as _i978;
import '../../features/assessment/data/repositories/analytics_repository_impl.dart'
    as _i1016;
import '../../features/assessment/data/repositories/assessment_repository_impl.dart'
    as _i351;
import '../../features/assessment/data/repositories/quiz_repository_impl.dart'
    as _i538;
import '../../features/assessment/presentation/analytics/bloc/analytics_bloc.dart'
    as _i843;
import '../../features/assessment/presentation/bloc/analytics_bloc.dart'
    as _i219;
import '../../features/assessment/presentation/bloc/quiz_bloc.dart' as _i157;
import '../../features/auth/data/datasources/mock_auth_datasource.dart'
    as _i811;
import '../../features/auth/data/repositories/auth_repository_impl.dart'
    as _i153;
import '../../features/auth/presentation/bloc/auth_bloc.dart' as _i797;
import '../../features/auth/presentation/bloc/forgot_password_bloc.dart'
    as _i970;
import '../../features/dashboard/data/datasources/mock_dashboard_datasource.dart'
    as _i314;
import '../../features/dashboard/data/repositories/course_repository_impl.dart'
    as _i635;
import '../../features/dashboard/presentation/bloc/course_bloc.dart' as _i1041;
import '../../features/dashboard/presentation/bloc/course_catalog_bloc.dart'
    as _i7;
import '../../features/dashboard/presentation/bloc/dashboard_bloc.dart'
    as _i652;
import '../../features/learning/data/datasources/mock_learning_datasource.dart'
    as _i353;
import '../../features/learning/data/repositories/learning_repository_impl.dart'
    as _i173;
import '../../features/learning/presentation/bloc/course_detail_bloc.dart'
    as _i676;
import '../../features/learning/presentation/bloc/lesson_player_bloc.dart'
    as _i215;
import '../../features/learning/presentation/bloc/my_learning_bloc.dart'
    as _i991;
import '../../features/learning/presentation/my_learning/bloc/my_learning_bloc.dart'
    as _i562;
import '../../features/social/data/datasources/mock_social_datasource.dart'
    as _i1043;
import '../../features/social/data/repositories/social_repository_impl.dart'
    as _i5;
import '../../features/social/presentation/bloc/discussion_bloc.dart' as _i37;
import '../../features/social/presentation/bloc/notification_bloc.dart'
    as _i506;
import '../network/dio_network_service.dart' as _i1029;
import '../network/network_service.dart' as _i1025;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i909.EditProfileBloc>(() => _i909.EditProfileBloc());
    gh.factory<_i13.SettingsBloc>(() => _i13.SettingsBloc());
    gh.factory<_i215.LessonPlayerBloc>(() => _i215.LessonPlayerBloc());
    gh.lazySingleton<_i811.AuthDataSource>(() => _i811.MockAuthDataSource());
    gh.lazySingleton<_i978.AssessmentDataSource>(
      () => _i978.MockAssessmentDataSource(),
    );
    gh.lazySingleton<_i353.LearningDataSource>(
      () => _i353.MockLearningDataSource(),
    );
    gh.lazySingleton<_i642.GetCoursesUseCase>(
      () => _i642.GetCoursesUseCase(gh<_i1068.CourseRepository>()),
    );
    gh.lazySingleton<_i407.AccountDataSource>(
      () => _i407.MockAccountDataSource(),
    );
    gh.factory<_i562.MyLearningBloc>(
      () => _i562.MyLearningBloc(gh<_i1019.LearningRepository>()),
    );
    gh.lazySingleton<_i1025.NetworkService>(() => _i1029.DioNetworkService());
    gh.lazySingleton<_i1043.SocialDataSource>(
      () => _i1043.MockSocialDataSource(),
    );
    gh.lazySingleton<_i761.AnalyticsRepository>(
      () => _i1016.AnalyticsRepositoryImpl(gh<_i1025.NetworkService>()),
    );
    gh.lazySingleton<_i722.AssessmentRepository>(
      () => _i351.AssessmentRepositoryImpl(gh<_i978.AssessmentDataSource>()),
    );
    gh.lazySingleton<_i314.DashboardDataSource>(
      () => _i314.MockDashboardDataSource(),
    );
    gh.lazySingleton<_i158.LoginUseCase>(
      () => _i158.LoginUseCase(gh<_i614.AuthRepository>()),
    );
    gh.lazySingleton<_i577.CourseRepository>(
      () => _i635.CourseRepositoryImpl(gh<_i314.DashboardDataSource>()),
    );
    gh.factory<_i1041.CourseBloc>(
      () => _i1041.CourseBloc(gh<_i642.GetCoursesUseCase>()),
    );
    gh.lazySingleton<_i810.AccountRepository>(
      () => _i857.AccountRepositoryImpl(gh<_i407.AccountDataSource>()),
    );
    gh.lazySingleton<_i610.LearningRepository>(
      () => _i173.LearningRepositoryImpl(gh<_i353.LearningDataSource>()),
    );
    gh.lazySingleton<_i1073.AuthRepository>(
      () => _i153.AuthRepositoryImpl(gh<_i811.AuthDataSource>()),
    );
    gh.factory<_i843.AnalyticsBloc>(
      () => _i843.AnalyticsBloc(gh<_i761.AnalyticsRepository>()),
    );
    gh.lazySingleton<_i523.GetQuiz>(
      () => _i523.GetQuiz(gh<_i722.AssessmentRepository>()),
    );
    gh.lazySingleton<_i523.GetLearningStats>(
      () => _i523.GetLearningStats(gh<_i722.AssessmentRepository>()),
    );
    gh.lazySingleton<_i523.SubmitQuizScore>(
      () => _i523.SubmitQuizScore(gh<_i722.AssessmentRepository>()),
    );
    gh.lazySingleton<_i955.QuizRepository>(
      () => _i538.QuizRepositoryImpl(gh<_i1025.NetworkService>()),
    );
    gh.lazySingleton<_i367.SocialRepository>(
      () => _i5.SocialRepositoryImpl(gh<_i1043.SocialDataSource>()),
    );
    gh.lazySingleton<_i276.GetCourseDetail>(
      () => _i276.GetCourseDetail(gh<_i610.LearningRepository>()),
    );
    gh.lazySingleton<_i93.GetEnrolledCourses>(
      () => _i93.GetEnrolledCourses(gh<_i610.LearningRepository>()),
    );
    gh.lazySingleton<_i234.GetCourses>(
      () => _i234.GetCourses(gh<_i577.CourseRepository>()),
    );
    gh.lazySingleton<_i541.GetFeaturedCourses>(
      () => _i541.GetFeaturedCourses(gh<_i577.CourseRepository>()),
    );
    gh.lazySingleton<_i656.SearchCourses>(
      () => _i656.SearchCourses(gh<_i577.CourseRepository>()),
    );
    gh.lazySingleton<_i420.GetQuizUseCase>(
      () => _i420.GetQuizUseCase(gh<_i955.QuizRepository>()),
    );
    gh.lazySingleton<_i649.SubmitQuizUseCase>(
      () => _i649.SubmitQuizUseCase(gh<_i955.QuizRepository>()),
    );
    gh.factory<_i991.MyLearningBloc>(
      () => _i991.MyLearningBloc(gh<_i93.GetEnrolledCourses>()),
    );
    gh.lazySingleton<_i295.GetUserProfile>(
      () => _i295.GetUserProfile(gh<_i810.AccountRepository>()),
    );
    gh.lazySingleton<_i295.UpdateUserProfile>(
      () => _i295.UpdateUserProfile(gh<_i810.AccountRepository>()),
    );
    gh.factory<_i254.ProfileBloc>(
      () => _i254.ProfileBloc(
        gh<_i295.GetUserProfile>(),
        gh<_i295.UpdateUserProfile>(),
      ),
    );
    gh.lazySingleton<_i725.Login>(
      () => _i725.Login(gh<_i1073.AuthRepository>()),
    );
    gh.lazySingleton<_i725.Register>(
      () => _i725.Register(gh<_i1073.AuthRepository>()),
    );
    gh.lazySingleton<_i725.Logout>(
      () => _i725.Logout(gh<_i1073.AuthRepository>()),
    );
    gh.lazySingleton<_i725.ForgotPassword>(
      () => _i725.ForgotPassword(gh<_i1073.AuthRepository>()),
    );
    gh.factory<_i7.CourseCatalogBloc>(
      () => _i7.CourseCatalogBloc(
        gh<_i234.GetCourses>(),
        gh<_i656.SearchCourses>(),
      ),
    );
    gh.factory<_i797.AuthBloc>(
      () => _i797.AuthBloc(
        gh<_i725.Login>(),
        gh<_i725.Register>(),
        gh<_i725.Logout>(),
      ),
    );
    gh.factory<_i219.AnalyticsBloc>(
      () => _i219.AnalyticsBloc(gh<_i523.GetLearningStats>()),
    );
    gh.factory<_i652.DashboardBloc>(
      () => _i652.DashboardBloc(
        gh<_i541.GetFeaturedCourses>(),
        gh<_i234.GetCourses>(),
      ),
    );
    gh.lazySingleton<_i1033.GetNotifications>(
      () => _i1033.GetNotifications(gh<_i367.SocialRepository>()),
    );
    gh.lazySingleton<_i1033.MarkNotificationRead>(
      () => _i1033.MarkNotificationRead(gh<_i367.SocialRepository>()),
    );
    gh.lazySingleton<_i1033.GetDiscussionThreads>(
      () => _i1033.GetDiscussionThreads(gh<_i367.SocialRepository>()),
    );
    gh.lazySingleton<_i1033.PostReply>(
      () => _i1033.PostReply(gh<_i367.SocialRepository>()),
    );
    gh.factory<_i506.NotificationBloc>(
      () => _i506.NotificationBloc(
        gh<_i1033.GetNotifications>(),
        gh<_i1033.MarkNotificationRead>(),
      ),
    );
    gh.factory<_i676.CourseDetailBloc>(
      () => _i676.CourseDetailBloc(gh<_i276.GetCourseDetail>()),
    );
    gh.factory<_i157.QuizBloc>(
      () => _i157.QuizBloc(gh<_i523.GetQuiz>(), gh<_i523.SubmitQuizScore>()),
    );
    gh.factory<_i970.ForgotPasswordBloc>(
      () => _i970.ForgotPasswordBloc(gh<_i725.ForgotPassword>()),
    );
    gh.factory<_i37.DiscussionBloc>(
      () => _i37.DiscussionBloc(
        gh<_i1033.GetDiscussionThreads>(),
        gh<_i1033.PostReply>(),
      ),
    );
    return this;
  }
}
