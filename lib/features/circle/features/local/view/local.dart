import 'package:auto_route/auto_route.dart';
import 'package:convergence_media/features/circle/widget/follow_list.dart';
import 'package:convergence_media/features/circle/widget/goods_list.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

@RoutePage()
class LocalScreen extends StatelessWidget {
  const LocalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Container(
            height: 38.r,
            alignment: Alignment.center,
            child: const CatgoryList(
              isLocal:true,
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 13.r),
          sliver: const GoodsList(
            isLocal: true,
          ),
        ),
      ],
    );
  }
}
