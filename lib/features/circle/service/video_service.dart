import 'package:convergence_media/features/api/apis/circle_csavs_api.dart';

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
