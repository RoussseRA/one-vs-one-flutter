/// Typed route path constants.  Use these everywhere instead of raw strings.
abstract final class Routes {
  static const splash        = '/';
  static const login         = '/login';
  static const register      = '/register';
  static const forgotPassword = '/forgot-password';
  static const home          = '/home';
  static const feed          = '/home/feed';
  static const postDetail    = '/home/posts/:postId';
  static const createPost    = '/home/create-post';
  static const profile       = '/home/profile/:userId';
  static const editProfile   = '/home/edit-profile';
  static const search        = '/home/search';
  static const chatList      = '/home/chat';
  static const chatDetail    = '/home/chat/:conversationId';
  static const notifications = '/home/notifications';
  static const terms         = '/terms';
  static const notFound      = '/404';

  // Helpers to build paths with parameters
  static String postDetailPath(String postId)         => '/home/posts/$postId';
  static String profilePath(String userId)            => '/home/profile/$userId';
  static String chatDetailPath(String conversationId) => '/home/chat/$conversationId';
}
