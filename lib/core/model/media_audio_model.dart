import 'dart:convert';

import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

import 'serializers.dart';

part 'media_audio_model.g.dart';

abstract class MediaAudioModel implements Built<MediaAudioModel, MediaAudioModelBuilder> {

  int get id;
  String get title;
  String? get summary;
  String? get url;
  String? get filePath;
  String? get fileName;

  @BuiltValueField(wireName: "file_ext")
  String? get fileExt;

  @BuiltValueField(wireName: "modified")
  String? get modifiedDate;

  int? get createAt;

  MediaAudioModel._();

  factory MediaAudioModel([Function(MediaAudioModelBuilder b) updates]) = _$MediaAudioModel;

  static Serializer<MediaAudioModel> get serializer => _$mediaAudioModelSerializer;


  Map<String, dynamic>? toJsonMap() {
    return serializers.serializeWith(MediaAudioModel.serializer, this) as Map<String, dynamic>?;
  }

  String? toJson() {
    return json.encode(toJsonMap());
  }

  static MediaAudioModel? fromJson(String data) {
    return serializers.deserializeWith(
      MediaAudioModel.serializer,
      json.decode(data),
    );
  }

  static MediaAudioModel? fromJsonMap(Map<String, dynamic> data) {
    return serializers.deserializeWith(MediaAudioModel.serializer, data);
  }
}