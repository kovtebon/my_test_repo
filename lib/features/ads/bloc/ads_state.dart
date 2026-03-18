// lib/features/ads/bloc/ads_state.dart
import 'package:equatable/equatable.dart';

class AdsState extends Equatable {
  final List<String> ads;
  final String error;

  const AdsState({this.ads = const [], this.error = ''});

  @override
  List<Object?> get props => [ads, error];
}
