import 'package:shared_preferences/shared_preferences.dart';
import '../../data/datasources/local/local_storage_datasource.dart';
import '../../data/datasources/remote/auth_remote_datasource.dart';
import '../../data/datasources/remote/chat_remote_datasource.dart';
import '../../data/datasources/remote/user_remote_datasource.dart';
import '../../data/datasources/remote/notification_remote_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/chat_repository_impl.dart';
import '../../data/repositories/local_storage_repository_impl.dart';
import '../../data/repositories/notification_repository_impl.dart';
import '../../data/repositories/post_repository_impl.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/chat_repository.dart';
import '../../domain/repositories/notification_repository.dart';
import '../../domain/repositories/post_repository.dart';
import '../../domain/repositories/user_repository.dart';
import '../../domain/usecases/auth/forgot_password_usecase.dart';
import '../../domain/usecases/auth/login_usecase.dart';
import '../../domain/usecases/auth/logout_usecase.dart';
import '../../domain/usecases/auth/register_usecase.dart';
import '../../domain/usecases/posts/add_comment_usecase.dart';
import '../../domain/usecases/posts/create_post_usecase.dart';
import '../../domain/usecases/posts/delete_post_usecase.dart';
import '../../domain/usecases/posts/get_comments_usecase.dart';
import '../../domain/usecases/posts/get_feed_usecase.dart';
import '../../domain/usecases/posts/get_post_usecase.dart';
import '../../domain/usecases/posts/like_post_usecase.dart';
import '../../domain/usecases/users/follow_user_usecase.dart';
import '../../domain/usecases/users/get_user_usecase.dart';
import '../../domain/usecases/users/search_users_usecase.dart';
import '../../domain/usecases/users/update_profile_usecase.dart';
import '../../presentation/cubits/auth/auth_cubit.dart';
import '../../presentation/cubits/chat/chat_cubit.dart';
import '../../presentation/cubits/feed/feed_cubit.dart';
import '../../presentation/cubits/notifications/notifications_cubit.dart';
import '../../presentation/cubits/post_detail/post_detail_cubit.dart';
import '../../presentation/cubits/profile/profile_cubit.dart';
import '../../presentation/cubits/search/search_cubit.dart';
import '../network/api_client.dart';

/// Manual dependency injection container.
/// All dependencies are wired here and provided via [MultiBlocProvider] in main.
class AppInjection {
  AppInjection._();

  static late SharedPreferences _prefs;
  static late LocalStorageDataSourceImpl _localDs;

  static late AuthRepository authRepository;
  static late ChatRepository chatRepository;
  static late UserRepository userRepository;
  static late PostRepository postRepository;
  static late NotificationRepository notificationRepository;

  static Future<void> init() async {
    _prefs  = await SharedPreferences.getInstance();
    _localDs = LocalStorageDataSourceImpl(_prefs);

    final dio = ApiClient.instance.dio;

    // Data sources
    final authRemote = AuthRemoteDataSourceImpl(dio);
    final userRemote = UserRemoteDataSourceImpl(dio);
    final chatRemote = ChatRemoteDataSourceImpl(dio);

    // Repositories
    authRepository         = AuthRepositoryImpl(authRemote, _localDs);
    userRepository         = UserRepositoryImpl(userRemote);
    chatRepository         = ChatRepositoryImpl(chatRemote);
    postRepository         = PostRepositoryImpl(PostRemoteDataSourceImpl(dio));
    notificationRepository = NotificationRepositoryImpl(NotificationRemoteDataSourceImpl(dio));
  }

  // ── Cubit factories (called inside MultiBlocProvider) ────────────────────

  static AuthCubit buildAuthCubit() => AuthCubit(
        login: LoginUseCase(authRepository),
        register: RegisterUseCase(authRepository),
        logout: LogoutUseCase(authRepository),
        forgotPassword: ForgotPasswordUseCase(authRepository),
        authRepository: authRepository,
      );

  static FeedCubit buildFeedCubit() => FeedCubit(
        getFeed:    GetFeedUseCase(postRepository),
        likePost:   LikePostUseCase(postRepository),
        createPost: CreatePostUseCase(postRepository),
        deletePost: DeletePostUseCase(postRepository),
      );

  static PostDetailCubit buildPostDetailCubit() => PostDetailCubit(
        getPost:     GetPostUseCase(postRepository),
        getComments: GetCommentsUseCase(postRepository),
        addComment:  AddCommentUseCase(postRepository),
      );

  static ProfileCubit buildProfileCubit() => ProfileCubit(
        getUser: GetUserUseCase(userRepository),
        updateProfile: UpdateProfileUseCase(userRepository),
        followUser: FollowUserUseCase(userRepository),
      );

  static SearchCubit buildSearchCubit() =>
      SearchCubit(searchUsers: SearchUsersUseCase(userRepository));

  static ChatListCubit buildChatListCubit() =>
      ChatListCubit(chatRepository: chatRepository);

  static ChatDetailCubit buildChatDetailCubit() =>
      ChatDetailCubit(chatRepository: chatRepository);

  static NotificationsCubit buildNotificationsCubit() =>
      NotificationsCubit(notificationRepository: notificationRepository);
}
