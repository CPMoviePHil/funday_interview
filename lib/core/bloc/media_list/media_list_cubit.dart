import 'dart:async';
import 'dart:developer';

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
  StreamSubscription<MediaAudioModel>? _updateSubscription;
  Timer? _debounce;
  int _page = 1;

  Future<void> getPageData() async {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 800), () async {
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

  void listen() {
    if (_updateSubscription != null) _updateSubscription!.cancel();
    _updateSubscription = _repository.stream.listen((data) {
      log("[MediaListCubit] new data $data");
      if (state is MediaListDataState) {
        final currentState = state as MediaListDataState;
        final List<int> mediaIds = currentState.values.map((e) => e.id).toList();

        if (mediaIds.contains(data.id)) {
          final int index = mediaIds.indexOf(data.id);
          final List<MediaAudioModel> values = List<MediaAudioModel>.from(currentState.values);
          final temp = data;
          values.remove(values[index]);
          values.insert(index, temp);

          emit(MediaListDataState(values));
        }
      }
    });
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    _updateSubscription?.cancel();
    _repository.close();
    return super.close();
  }
}