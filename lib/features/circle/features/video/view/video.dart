import 'package:auto_route/auto_route.dart';
import 'package:convergence_media/features/circle/widget/follow_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

@RoutePage(name: 'CircleVideoRoute')
class CircleVideoScreen extends StatelessWidget {
  const CircleVideoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 33.r,
          child: const CatgoryList(),
        ),
        Expanded(
          child: ListView.builder(
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(index.toString()),
              );
            },
          ),
        ),
      ],
    );
  }
}
