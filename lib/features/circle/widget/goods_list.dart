import 'package:cached_network_image/cached_network_image.dart';
import 'package:convergence_media/features/circle/models/goods_list_model.dart';
import 'package:convergence_media/features/circle/riverpod/goods_list_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class GoodsList extends ConsumerWidget {
  const GoodsList({required this.isLocal, super.key});

  final bool isLocal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncValue = ref.watch(goodsListModelProvider(isLocal));

    return asyncValue.map(
      data: (data) {
        final goodsList = data.hasValue ? data.value : <GoodsListModel>[];
        return MasonryGoodsList(goodsList: goodsList);
      },
      error: (error) => const SliverToBoxAdapter(
        child: Text('出错了'),
      ),
      loading: (loading) {
        if (loading.hasValue) {
          final goodsList =
              loading.hasValue ? loading.value! : <GoodsListModel>[];
          return MasonryGoodsList(goodsList: goodsList);
        }
        return const SliverToBoxAdapter(
          child: Center(child: CircularProgressIndicator.adaptive()),
        );
      },
    );
  }
}

class MasonryGoodsList extends StatelessWidget {
  const MasonryGoodsList({
    required this.goodsList,
    super.key,
  });

  final List<GoodsListModel> goodsList;

  @override
  Widget build(BuildContext context) {
    return SliverMasonryGrid.count(
      crossAxisCount: 2,
      crossAxisSpacing: 7.r,
      mainAxisSpacing: 9.r,
      childCount: goodsList.length,
      itemBuilder: (context, index) {
        final item = goodsList[index];
        return Container(
          width: 118.r,
          decoration: BoxDecoration(
            color: const Color(0xfff6f6f6),
            borderRadius: BorderRadius.circular(4.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CachedNetworkImage(
                imageUrl: item.headPic ?? '',
                fit: BoxFit.cover,
                width: 188.r,
                placeholder: (context, url) => const SizedBox(),
                errorWidget: (context, url, error) =>
                    const Center(child: Icon(Icons.error)),
              ),
              SizedBox(height: 9.r),
              Container(
                margin: EdgeInsets.symmetric(
                  horizontal: 15.r,
                  vertical: 11.r,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      item.title ?? '',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: const Color(0xff525252),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 6.r),
                    Row(
                      children: [
                        CachedNetworkImage(
                          imageUrl: item.userModel?.avatar ?? '',
                          width: 18.r,
                          height: 18.r,
                          placeholder: (context, url) => const SizedBox(),
                          errorWidget: (context, url, error) =>
                              const Icon(Icons.error),
                        ),
                        SizedBox(width: 8.r),
                        Expanded(
                          child: Text(
                            item.userModel?.nickname ?? '',
                            style: TextStyle(
                              fontSize: 10.sp,
                              color: const Color(0xff383838),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Text(item.userModel?.id.toString() ?? '??'),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
