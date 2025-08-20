// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_data_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<MediaDataResponse> _$mediaDataResponseSerializer =
    _$MediaDataResponseSerializer();

class _$MediaDataResponseSerializer
    implements StructuredSerializer<MediaDataResponse> {
  @override
  final Iterable<Type> types = const [MediaDataResponse, _$MediaDataResponse];
  @override
  final String wireName = 'MediaDataResponse';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    MediaDataResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'total',
      serializers.serialize(object.total, specifiedType: const FullType(int)),
      'data',
      serializers.serialize(
        object.data,
        specifiedType: const FullType(BuiltList, const [
          const FullType(MediaAudioModel),
        ]),
      ),
    ];

    return result;
  }

  @override
  MediaDataResponse deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MediaDataResponseBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'total':
          result.total =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(int),
                  )!
                  as int;
          break;
        case 'data':
          result.data.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(BuiltList, const [
                    const FullType(MediaAudioModel),
                  ]),
                )!
                as BuiltList<Object?>,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$MediaDataResponse extends MediaDataResponse {
  @override
  final int total;
  @override
  final BuiltList<MediaAudioModel> data;

  factory _$MediaDataResponse([
    void Function(MediaDataResponseBuilder)? updates,
  ]) => (MediaDataResponseBuilder()..update(updates))._build();

  _$MediaDataResponse._({required this.total, required this.data}) : super._();
  @override
  MediaDataResponse rebuild(void Function(MediaDataResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MediaDataResponseBuilder toBuilder() =>
      MediaDataResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MediaDataResponse &&
        total == other.total &&
        data == other.data;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, total.hashCode);
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MediaDataResponse')
          ..add('total', total)
          ..add('data', data))
        .toString();
  }
}

class MediaDataResponseBuilder
    implements Builder<MediaDataResponse, MediaDataResponseBuilder> {
  _$MediaDataResponse? _$v;

  int? _total;
  int? get total => _$this._total;
  set total(int? total) => _$this._total = total;

  ListBuilder<MediaAudioModel>? _data;
  ListBuilder<MediaAudioModel> get data =>
      _$this._data ??= ListBuilder<MediaAudioModel>();
  set data(ListBuilder<MediaAudioModel>? data) => _$this._data = data;

  MediaDataResponseBuilder();

  MediaDataResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _total = $v.total;
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MediaDataResponse other) {
    _$v = other as _$MediaDataResponse;
  }

  @override
  void update(void Function(MediaDataResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MediaDataResponse build() => _build();

  _$MediaDataResponse _build() {
    _$MediaDataResponse _$result;
    try {
      _$result =
          _$v ??
          _$MediaDataResponse._(
            total: BuiltValueNullFieldError.checkNotNull(
              total,
              r'MediaDataResponse',
              'total',
            ),
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'MediaDataResponse',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
