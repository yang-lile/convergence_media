import 'package:convergence_media/features/api/apis/circle_csavs_api.dart';
import 'package:convergence_media/features/api/dtos/circle_csavs_dtos/get_goods_list_request.dart';

class VideoService {
  VideoService({
    required CircleCsavsApi circleCsavsApi,
  }) : _circleCsavsApi = circleCsavsApi;

  final CircleCsavsApi _circleCsavsApi;

  // getVideoList() {
  //   _circleCsavsApi.getGetGoodsList(
  //     GetGoodsListRequest(
  //       cateId: cateId,
  //       page: page,
  //       pageSize: pageSize,
  //       county: county,
  //     ),
  //   );
  // }
}
