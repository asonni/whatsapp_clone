import 'package:go_router/go_router.dart';

import '../../presentation/screens/chat_screen.dart';
import '../../presentation/screens/main_screen.dart';
import '../../presentation/screens/calls_screen.dart';
import '../../presentation/screens/updates_screen.dart';
import '../../presentation/screens/settings_screen.dart';
import '../../presentation/screens/communities_screen.dart';

var router = GoRouter(
  routes: [
    StatefulShellRoute.indexedStack(
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: UpdatesScreen.path,
              builder: (context, state) => const UpdatesScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: CallsScreen.path,
              builder: (context, state) => const CallsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: CommunitiesScreen.path,
              builder: (context, state) => const CommunitiesScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: ChatScreen.path,
              builder: (context, state) => const ChatScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: SettingsScreen.path,
              builder: (context, state) => const SettingsScreen(),
            ),
          ],
        ),
      ],
      builder: (context, state, shell) =>
          MainScreen(statefulNavigationShell: shell),
    ),
  ],
  initialLocation: ChatScreen.path,
);
