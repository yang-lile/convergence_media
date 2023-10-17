import 'package:convergence_media/features/api/apis/circle_csavs_api.dart';
import 'package:convergence_media/features/api/dtos/circle_csavs_dtos/get_goods_list_request.dart';
import 'package:convergence_media/features/api/dtos/circle_csavs_dtos/get_goods_list_response.dart';
import 'package:convergence_media/features/circle/models/goods_list_model.dart';
import 'package:convergence_media/features/circle/riverpod/video_catgory_provider.dart';
import 'package:convergence_media/features/config/logger/logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'goods_list_provider.g.dart';

@riverpod
FutureOr<GetGoodsListResponse> getGoodsListRespone(
  GetGoodsListResponeRef ref,
  int index,
  String county,
) async {
  final list = await ref.watch(videoCatgoryProvider.future);
  final circleCsavsApi = ref.watch(circleCsavsApiProvider);

  final getGoodsListResponse = await circleCsavsApi.getGetGoodsList(
    GetGoodsListRequest(
      cateId: list[index].id.toString(),
      page: '0',
      pageSize: '10',
      county: county,
    ),
  );
  logger.t(getGoodsListResponse);

  // 保活，缓存数据
  ref.keepAlive();

  return getGoodsListResponse;
}

@riverpod
Future<List<GoodsListModel>> goodsListModel(
  GoodsListModelRef ref,
  bool isLocal,
) async {
  final index = ref.watch(selectedVideoCatgoryProvider(isLocal));
  final getGetGoodsList = await ref
      .watch(getGoodsListResponeProvider(index, isLocal ? '' : '武侯区').future);

  late List<GoodsListModel> goodsListModel;
  try {
    goodsListModel = getGetGoodsList.data?.data
            ?.map(
              (e) => GoodsListModel(
                id: e.id,
                headPic: e.images?.elementAt(0),
                title: e.title,
                userModel: UserModel(
                  id: e.user?.id,
                  nickname: e.user?.nickname,
                  avatar: e.user?.avatar,
                ),
              ),
            )
            .toList() ??
        [];
  } catch (e, s) {
    logger.e(e, stackTrace: s);
  }

  return goodsListModel;
}
