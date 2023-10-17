import 'package:convergence_media/features/circle/riverpod/video_catgory_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class CatgoryList extends ConsumerWidget {
  const CatgoryList({required this.isLocal, super.key});

  final bool isLocal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncValue = ref.watch(videoCatgoryProvider);
    final selectedIndex = ref.watch(selectedVideoCatgoryProvider(isLocal));

    return asyncValue.map(
      data: (data) {
        if (!data.hasValue) {
          return Container();
        }
        final list = data.value;

        return ListView.builder(
          itemCount: list.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () => ref
                  .read(selectedVideoCatgoryProvider(isLocal).notifier)
                  .setIndexById(index),
              child: Container(
                width: 64.r,
                alignment: Alignment.center,
                child: Text(
                  list[index].name,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: selectedIndex == index
                        ? const Color(0xff545454)
                        : const Color(0xff999999),
                    fontWeight: selectedIndex == index
                        ? FontWeight.w700
                        : FontWeight.w400,
                  ),
                ),
              ),
            );
          },
        );
      },
      error: (error) {
        return Text('Error:$error');
      },
      loading: (data) => const LinearProgressIndicator(),
    );
  }
}
