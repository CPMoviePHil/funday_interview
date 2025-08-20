import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../model/media_audio_model.dart';
import '../../repositories/media_list_repository.dart';

part 'media_list_state.dart';

class MediaListCubit extends Cubit<MediaListState> {

  MediaListCubit(MediaListRepository repository)
      : _repository = repository,
        super(const MediaListInitialState());

  final MediaListRepository _repository;
  Timer? _debounce;
  int _page = 1;

  Future<void> getPageData() async {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(seconds: 2), () async {
      final List<MediaAudioModel> models = await _repository.getPageData(_page);
      if (state is MediaListInitialState) {
        emit(MediaListDataState(models));
      } else if (state is MediaListDataState) {
        final currentState = state as MediaListDataState;
        emit(MediaListDataState(List<MediaAudioModel>.from(currentState.values)..addAll(models)));
      }
      _page++;
    });
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    _repository.close();
    return super.close();
  }
}