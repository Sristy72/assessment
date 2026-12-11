import 'package:go_router/go_router.dart';

import '../../features/notices/presentation/screens/notice_screen.dart';


/// The app has one screen. Notices open in place, so there is no detail route.
final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      name: 'notices',
      builder: (context, state) => const NoticeScreen(),
    ),
  ],
);
