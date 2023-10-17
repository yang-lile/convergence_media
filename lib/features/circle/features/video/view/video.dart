import 'package:auto_route/auto_route.dart';
import 'package:convergence_media/features/circle/widget/follow_list.dart';
import 'package:convergence_media/features/circle/widget/goods_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

@RoutePage(name: 'CircleVideoRoute')
class CircleVideoScreen extends StatelessWidget {
  const CircleVideoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Container(
            height: 38.r,
            alignment: Alignment.center,
            child: const CatgoryList(
              isLocal: false,
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 13.r),
          sliver: const GoodsList(
            isLocal: false,
          ),
        ),
      ],
    );
  }
}
