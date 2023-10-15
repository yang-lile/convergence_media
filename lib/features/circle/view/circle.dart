import 'package:auto_route/auto_route.dart';
import 'package:convergence_media/navigator/app_router.dart';
import 'package:convergence_media/wigets/convergence_app_bar.dart';
import 'package:flutter/material.dart';

@RoutePage()
class CircleScreen extends StatelessWidget {
  const CircleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter.tabBar(
      routes: const [
        FollowRoute(),
        CircleVideoRoute(),
        LocalRoute(),
      ],
      builder: (context, child, tabController) {
        final tabsRouter = AutoTabsRouter.of(context);
        return Column(
          children: [
            ConvergenceAppTabBar(
              tabsRouter: tabsRouter,
              tabController: tabController,
              tabs: const [
                Text('关注'),
                Text('视频号'),
                Text('本地'),
              ],
            ),
            Expanded(child: child),
          ],
        );
      },
    );
  }
}
