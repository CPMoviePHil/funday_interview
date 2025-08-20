import 'dart:convert';

import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

import 'media_audio_model.dart';
import 'serializers.dart';

part 'media_data_response.g.dart';

abstract class MediaDataResponse implements Built<MediaDataResponse, MediaDataResponseBuilder> {

  int get total;

  @BuiltValueField(wireName: "data")
  BuiltList<MediaAudioModel> get data;

  MediaDataResponse._();

  factory MediaDataResponse([Function(MediaDataResponseBuilder b) updates]) = _$MediaDataResponse;

  static Serializer<MediaDataResponse> get serializer => _$mediaDataResponseSerializer;


  Map<String, dynamic>? toJsonMap() {
    return serializers.serializeWith(MediaDataResponse.serializer, this) as Map<String, dynamic>?;
  }

  String? toJson() {
    return json.encode(toJsonMap());
  }

  static MediaDataResponse? fromJson(String data) {
    return serializers.deserializeWith(
      MediaDataResponse.serializer,
      json.decode(data),
    );
  }

  static MediaDataResponse? fromJsonMap(Map<String, dynamic> data) {
    return serializers.deserializeWith(MediaDataResponse.serializer, data);
  }
}