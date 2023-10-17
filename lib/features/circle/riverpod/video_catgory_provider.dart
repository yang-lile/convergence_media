import 'package:convergence_media/features/api/apis/circle_csavs_api.dart';
import 'package:convergence_media/features/circle/models/video_catgory_model.dart';
import 'package:convergence_media/features/config/logger/logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'video_catgory_provider.g.dart';

@riverpod
FutureOr<List<VideoCatgoryModel>> videoCatgory(VideoCatgoryRef ref) async {
  final circleCsavsApi = ref.watch(circleCsavsApiProvider);
  try {
    final getCatgoryResponse = await circleCsavsApi.getGetCatgory();

    logger.t(getCatgoryResponse);
    return [
      const VideoCatgoryModel(name: '推荐', id: 0),
      ...getCatgoryResponse.data.map(
        (e) => VideoCatgoryModel(
          name: e.title,
          id: e.id,
        ),
      ),
    ];
  } catch (e, s) {
    logger.e(e, stackTrace: s);
    return [];
  }
}

@riverpod
class SelectedVideoCatgory extends _$SelectedVideoCatgory {
  @override
  int build(bool isLocal) {
    return 0;
  }

  Future<void> setIndexById(int index) async {
    // final videoCatgoryModel = await ref.watch(videoCatgoryProvider.future);
    state = index;
  }
}
