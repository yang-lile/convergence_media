import 'package:auto_route/auto_route.dart';
import 'package:convergence_media/features/config/navigator/app_router.dart';
import 'package:flutter/material.dart';

@RoutePage()
class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter.tabBar(
      routes: const [
        RecommandRoute(),
        ConvergenceRoute(),
        InformationRoute(),
      ],
      builder: (context, child, tabController) {
        final tabsRouter = AutoTabsRouter.of(context);
        return Column(
          children: [
            Container(
              decoration: const BoxDecoration(color: Colors.white),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      // 跳转搜索页
                    },
                    icon: const Icon(Icons.search),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: TabBar(
                        controller: tabController,
                        labelColor: Colors.black,
                        labelStyle: const TextStyle(
                          color: Colors.red,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        unselectedLabelColor: Colors.black54,
                        unselectedLabelStyle:
                            const TextStyle(color: Colors.black54),
                        onTap: tabsRouter.setActiveIndex,
                        indicatorSize: TabBarIndicatorSize.label,
                        padding: EdgeInsets.zero,
                        indicatorColor: Colors.red,
                        labelPadding: EdgeInsets.zero,
                        tabs: const [
                          Tab(
                            height: 40,
                            iconMargin: EdgeInsets.zero,
                            child: Text('推荐'),
                          ),
                          Tab(
                            height: 40,
                            iconMargin: EdgeInsets.zero,
                            child: Text('融合号'),
                          ),
                          Tab(
                            height: 40,
                            iconMargin: EdgeInsets.zero,
                            child: Text('资讯'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      // 跳转个人信息页
                    },
                    icon: const Icon(Icons.person_outline),
                  ),
                ],
              ),
            ),
            Expanded(child: child),
          ],
        );
      },
    );
  }
}
