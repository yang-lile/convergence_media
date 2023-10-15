// import 'package:convergence_media/features/api/apis/circle_csavs_api.dart';
// import 'package:convergence_media/features/circle/features/follow/entity/follow_user.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';

// part 'follow_list.g.dart';

// @riverpod
// class UserMyGoodsListController extends _$UserMyGoodsListController {
//   @override
//   FutureOr<List<FollowUser>> build() async {
//     await AsyncValue.guard(() async {
//       final userMyGoodsListResponse =
//           await ref.watch(circleCsavsApiProvider).postUserMyGoodsList('5', '1');
//       return userMyGoodsListResponse.data.data
//           .map((e) => FollowUser(avatar: e.userAvatar, nickname: e.userName));
//     });
//   }

//   void getMore(){
// state = ;
//   }

// }
