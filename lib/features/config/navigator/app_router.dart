import 'package:auto_route/auto_route.dart';
import 'package:convergence_media/features/app/app.dart';
import 'package:convergence_media/features/circle/circle.dart';
import 'package:convergence_media/features/news/features/convergence/view/convergence.dart';
import 'package:convergence_media/features/news/features/information/view/information.dart';
import 'package:convergence_media/features/news/features/recommand/view/recommand.dart';
import 'package:convergence_media/features/news/news.dart';
import 'package:convergence_media/features/service/service.dart';
import 'package:convergence_media/features/video/video.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen,Route')
class AppRouter extends _$AppRouter {
  @override
  RouteType get defaultRouteType => const RouteType.adaptive();

  @override
  List<AutoRoute> get routes => [
        AutoRoute(
          path: '/main',
          page: MainRoute.page,
          initial: true,
          children: [
            RedirectRoute(path: '', redirectTo: NewsRoute.name),
            AutoRoute(
              page: NewsRoute.page,
              path: 'news',
              children: [
                RedirectRoute(path: '', redirectTo: RecommandRoute.name),
                AutoRoute(
                  page: RecommandRoute.page,
                  path: 'recommand',
                ),
                AutoRoute(
                  page: ConvergenceRoute.page,
                  path: 'convergence',
                ),
                AutoRoute(
                  page: InformationRoute.page,
                  path: 'information',
                ),
              ],
            ),
            AutoRoute(
              page: VideoRoute.page,
              path: 'video',
            ),
            AutoRoute(
              page: CircleRoute.page,
              path: 'circle',
            ),
            AutoRoute(
              page: ServiceRoute.page,
              path: 'service',
            ),
          ],
        ),
      ];
}
