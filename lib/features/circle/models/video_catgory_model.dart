import 'package:freezed_annotation/freezed_annotation.dart';

part 'video_catgory_model.freezed.dart';

@freezed
class VideoCatgoryModel with _$VideoCatgoryModel {
  const factory VideoCatgoryModel({
    required String name,
    required int id,
  }) = _VideoCatgoryModel;
}
