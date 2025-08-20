import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:built_collection/built_collection.dart';

import 'media_audio_model.dart';
import 'media_data_response.dart';

part 'serializers.g.dart';

@SerializersFor([
  MediaAudioModel,
  MediaDataResponse
])

final Serializers serializers = (_$serializers.toBuilder()
  ..addBuilderFactory(
    const FullType(
      BuiltList,
      [FullType(MediaAudioModel)],
    ), () => ListBuilder<MediaAudioModel>(),
  )
  ..addPlugin(StandardJsonPlugin())
).build();