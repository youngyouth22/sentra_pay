import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sentra_pay/common/app_themes.dart';
// import 'package:sentry_flutter/sentry_flutter.dart';
import 'di/injection_container.dart' as di;
import 'core/routing/app_router.dart';
import 'features/payment/presentation/bloc/payment_bloc.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  
  // await SentryFlutter.init(
  //   (options) {
  //     options.dsn = 'https://example@sentry.io/add-your-dsn-here';
  //     // Set tracesSampleRate to 1.0 to capture 100% of transactions for performance monitoring.
  //     // We recommend adjusting this value in production.
  //     options.tracesSampleRate = 1.0;
  //   },
  //   appRunner: () => runApp(const MyApp()),
  // );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => di.sl<PaymentBloc>()),
        BlocProvider(create: (context) => di.sl<AuthBloc>()),
      ],
      child: MaterialApp.router(
        title: 'Sentra Pay',
        debugShowCheckedModeBanner: false,
        theme: AppThemes.lightTheme,
        darkTheme: AppThemes.darkTheme,
        // themeMode: ThemeMode.system,
        routerConfig: AppRouter.router,
      ),
    );
  }
}
