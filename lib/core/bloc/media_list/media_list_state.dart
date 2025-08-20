part of 'media_list_cubit.dart';

sealed class MediaListState extends Equatable {
  const MediaListState();
  @override
  List<Object> get props => [];
}

class MediaListInitialState extends MediaListState {
  const MediaListInitialState();
}

class MediaListDataState extends MediaListState {

  final List<MediaAudioModel> values;

  const MediaListDataState(this.values);
  @override
  List<Object> get props => [values];
}