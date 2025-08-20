// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_audio_model.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<MediaAudioModel> _$mediaAudioModelSerializer =
    _$MediaAudioModelSerializer();

class _$MediaAudioModelSerializer
    implements StructuredSerializer<MediaAudioModel> {
  @override
  final Iterable<Type> types = const [MediaAudioModel, _$MediaAudioModel];
  @override
  final String wireName = 'MediaAudioModel';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    MediaAudioModel object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'id',
      serializers.serialize(object.id, specifiedType: const FullType(int)),
      'title',
      serializers.serialize(
        object.title,
        specifiedType: const FullType(String),
      ),
    ];
    Object? value;
    value = object.summary;
    if (value != null) {
      result
        ..add('summary')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.url;
    if (value != null) {
      result
        ..add('url')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.filePath;
    if (value != null) {
      result
        ..add('filePath')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.fileName;
    if (value != null) {
      result
        ..add('fileName')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.fileExt;
    if (value != null) {
      result
        ..add('file_ext')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.modifiedDate;
    if (value != null) {
      result
        ..add('modified')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    value = object.createAt;
    if (value != null) {
      result
        ..add('createAt')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    return result;
  }

  @override
  MediaAudioModel deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MediaAudioModelBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'id':
          result.id =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(int),
                  )!
                  as int;
          break;
        case 'title':
          result.title =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
        case 'summary':
          result.summary =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'url':
          result.url =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'filePath':
          result.filePath =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'fileName':
          result.fileName =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'file_ext':
          result.fileExt =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'modified':
          result.modifiedDate =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'createAt':
          result.createAt =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int?;
          break;
      }
    }

    return result.build();
  }
}

class _$MediaAudioModel extends MediaAudioModel {
  @override
  final int id;
  @override
  final String title;
  @override
  final String? summary;
  @override
  final String? url;
  @override
  final String? filePath;
  @override
  final String? fileName;
  @override
  final String? fileExt;
  @override
  final String? modifiedDate;
  @override
  final int? createAt;

  factory _$MediaAudioModel([void Function(MediaAudioModelBuilder)? updates]) =>
      (MediaAudioModelBuilder()..update(updates))._build();

  _$MediaAudioModel._({
    required this.id,
    required this.title,
    this.summary,
    this.url,
    this.filePath,
    this.fileName,
    this.fileExt,
    this.modifiedDate,
    this.createAt,
  }) : super._();
  @override
  MediaAudioModel rebuild(void Function(MediaAudioModelBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MediaAudioModelBuilder toBuilder() => MediaAudioModelBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MediaAudioModel &&
        id == other.id &&
        title == other.title &&
        summary == other.summary &&
        url == other.url &&
        filePath == other.filePath &&
        fileName == other.fileName &&
        fileExt == other.fileExt &&
        modifiedDate == other.modifiedDate &&
        createAt == other.createAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, summary.hashCode);
    _$hash = $jc(_$hash, url.hashCode);
    _$hash = $jc(_$hash, filePath.hashCode);
    _$hash = $jc(_$hash, fileName.hashCode);
    _$hash = $jc(_$hash, fileExt.hashCode);
    _$hash = $jc(_$hash, modifiedDate.hashCode);
    _$hash = $jc(_$hash, createAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MediaAudioModel')
          ..add('id', id)
          ..add('title', title)
          ..add('summary', summary)
          ..add('url', url)
          ..add('filePath', filePath)
          ..add('fileName', fileName)
          ..add('fileExt', fileExt)
          ..add('modifiedDate', modifiedDate)
          ..add('createAt', createAt))
        .toString();
  }
}

class MediaAudioModelBuilder
    implements Builder<MediaAudioModel, MediaAudioModelBuilder> {
  _$MediaAudioModel? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _summary;
  String? get summary => _$this._summary;
  set summary(String? summary) => _$this._summary = summary;

  String? _url;
  String? get url => _$this._url;
  set url(String? url) => _$this._url = url;

  String? _filePath;
  String? get filePath => _$this._filePath;
  set filePath(String? filePath) => _$this._filePath = filePath;

  String? _fileName;
  String? get fileName => _$this._fileName;
  set fileName(String? fileName) => _$this._fileName = fileName;

  String? _fileExt;
  String? get fileExt => _$this._fileExt;
  set fileExt(String? fileExt) => _$this._fileExt = fileExt;

  String? _modifiedDate;
  String? get modifiedDate => _$this._modifiedDate;
  set modifiedDate(String? modifiedDate) => _$this._modifiedDate = modifiedDate;

  int? _createAt;
  int? get createAt => _$this._createAt;
  set createAt(int? createAt) => _$this._createAt = createAt;

  MediaAudioModelBuilder();

  MediaAudioModelBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _title = $v.title;
      _summary = $v.summary;
      _url = $v.url;
      _filePath = $v.filePath;
      _fileName = $v.fileName;
      _fileExt = $v.fileExt;
      _modifiedDate = $v.modifiedDate;
      _createAt = $v.createAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MediaAudioModel other) {
    _$v = other as _$MediaAudioModel;
  }

  @override
  void update(void Function(MediaAudioModelBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MediaAudioModel build() => _build();

  _$MediaAudioModel _build() {
    final _$result =
        _$v ??
        _$MediaAudioModel._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'MediaAudioModel',
            'id',
          ),
          title: BuiltValueNullFieldError.checkNotNull(
            title,
            r'MediaAudioModel',
            'title',
          ),
          summary: summary,
          url: url,
          filePath: filePath,
          fileName: fileName,
          fileExt: fileExt,
          modifiedDate: modifiedDate,
          createAt: createAt,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
