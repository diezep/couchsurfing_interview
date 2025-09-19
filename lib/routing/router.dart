import 'package:couchsurfing_interview/routing/routes.dart';
import 'package:couchsurfing_interview/ui/home/home_screen.dart';
import 'package:go_router/go_router.dart';

GoRouter router = GoRouter(
  routes: [
    GoRoute(path: Routes.home, builder: (context, state) => HomeScreen()),
  ],
);
