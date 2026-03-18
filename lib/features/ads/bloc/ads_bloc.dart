// lib/features/ads/bloc/ads_bloc.dart
import 'dart:async';
import 'package:bloc/bloc.dart';
import 'ads_event.dart';
import 'ads_state.dart';

class AdsBloc extends Bloc<AdsEvent, AdsState> {
  AdsBloc() : super(AdsState());  // Инициализация начального состояния

  @override
  Stream<AdsState> mapEventToState(AdsEvent event) async* {
    if (event is LoadAdsEvent) {
      yield AdsState(ads: ['Объявление 1', 'Объявление 2']);
    }
  }
}
