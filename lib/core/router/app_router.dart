import 'package:dorm_app/features/admin/presentation/views/admin_home_page.dart';
import 'package:dorm_app/features/admin/presentation/views/issue_master_detail_page.dart';
import 'package:dorm_app/features/auth/presentation/views/auth_gate.dart';
import 'package:dorm_app/features/auth/presentation/views/choose_role_page.dart';
import 'package:dorm_app/features/auth/presentation/views/login_page.dart';
import 'package:dorm_app/features/auth/domain/entities/user_role.dart';
import 'package:dorm_app/features/auth/presentation/views/register_page.dart';
import 'package:dorm_app/features/auth/presentation/views/welcome_page.dart';
import 'package:dorm_app/features/home/presentation/views/owner_home_page.dart';
import 'package:dorm_app/features/home/presentation/views/user_home_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';

/// path ของทุกหน้าระดับบน ใช้กับ `context.go(...)` / `context.push(...)`
/// (หน้าย่อยที่ต้องส่ง object ไปด้วย ยังใช้ Navigator.push ได้ตามปกติ)
abstract final class AppRoutes {
  static const root = '/';
  static const welcome = '/welcome';
  static const login = '/welcome/login';
  static const chooseRole = '/welcome/register';
  static const registerUser = '/welcome/register/user';
  static const registerOwner = '/welcome/register/owner';
  static const userHome = '/user';
  static const ownerHome = '/owner';
  static const adminHome = '/admin';
  static const adminIssues = '/admin/issues';

  static const _public = [root, welcome];

  static bool isPublic(String location) =>
      _public.contains(location) || location.startsWith('$welcome/');

  /// หน้าแรกตาม role ของผู้ใช้
  static String? homeForRole(String? role) => switch (role) {
        'owner' => ownerHome,
        'user' => userHome,
        'admin' => adminHome,
        _ => null,
      };
}

final appRouter = GoRouter(
  initialLocation: AppRoutes.root,
  redirect: (context, state) {
    final loggedIn = FirebaseAuth.instance.currentUser != null;
    if (!loggedIn && !AppRoutes.isPublic(state.matchedLocation)) {
      return AppRoutes.welcome;
    }
    return null;
  },
  routes: [
    // ตรวจสถานะล็อกอิน + role แล้วแสดงหน้าที่เหมาะสม
    GoRoute(path: AppRoutes.root, builder: (_, __) => const LoginService()),
    GoRoute(
      path: AppRoutes.welcome,
      builder: (_, __) => const IndexScreen(),
      routes: [
        GoRoute(path: 'login', builder: (_, __) => const LoginScreen()),
        GoRoute(
          path: 'register',
          builder: (_, __) => const RoleScreen(),
          routes: [
            GoRoute(
              path: 'user',
              builder: (_, __) => const RegisterPage(role: UserRole.user),
            ),
            GoRoute(
              path: 'owner',
              builder: (_, __) => const RegisterPage(role: UserRole.owner),
            ),
          ],
        ),
      ],
    ),
    GoRoute(path: AppRoutes.userHome, builder: (_, __) => const Homepage()),
    GoRoute(path: AppRoutes.ownerHome, builder: (_, __) => const Ownerhome()),
    GoRoute(
      path: AppRoutes.adminHome,
      builder: (_, __) => const AdminScreen(),
      routes: [
        GoRoute(
          path: 'issues',
          builder: (_, __) => const IssueMasterDetailPage(),
        ),
      ],
    ),
  ],
);
