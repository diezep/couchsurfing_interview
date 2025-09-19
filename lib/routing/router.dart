import 'package:couchsurfing_interview/routing/routes.dart';
import 'package:couchsurfing_interview/ui/home/home_screen.dart';
import 'package:couchsurfing_interview/ui/post/post_screen.dart';
import 'package:go_router/go_router.dart';

GoRouter router = GoRouter(
  routes: [
    GoRoute(
      path: Routes.home,
      builder: (context, state) {
        return HomeScreen();
      },
    ),
    GoRoute(
      path: Routes.post(':id'),
      builder: (context, state) {
        String id = state.pathParameters['id']!;
        return PostScreen(id: int.parse(id));
      },
    ),
    GoRoute(
      path: Routes.user(':id'),
      builder: (context, state) {
        String id = state.pathParameters['id']!;
        return PostScreen(id: int.parse(id));
      },
    ),
  ],
);
