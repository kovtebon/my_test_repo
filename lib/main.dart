import 'features/ads/bloc/ads_bloc.dart';   // ← Добавьте
import 'features/ads/bloc/ads_state.dart'; // ← Добавьте


void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (context) => AdsBloc(),
        child: AdsScreen(),
      ),
    );
  }
}

class AdsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AdsBloc, AdsState>(
      builder: (context, state) {
        return Center(
          child: Text(state.ads.isEmpty ? 'Нет объявлений' : state.ads.first),
        );
      },
    );
  }
}
