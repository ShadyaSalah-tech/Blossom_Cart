import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home_page.dart';
import 'app_colors.dart';
import 'cart_cubit.dart';
import 'auth_cubit.dart';
import 'auth_repository.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authRepository = AuthRepository();

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthCubit(authRepository)),
        BlocProvider(create: (context) => CartCubit()),
      ],
      child: MaterialApp(
        title: 'Blossom Cart',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          primaryColor: AppColor.primaryColor,
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColor.primaryColor,
            primary: AppColor.primaryColor,
            surface: AppColor.backgroundColor,
          ),
          textTheme: GoogleFonts.poppinsTextTheme(),
          scaffoldBackgroundColor: AppColor.backgroundColor,
          appBarTheme: const AppBarTheme(
            backgroundColor: AppColor.backgroundColor,
            foregroundColor: AppColor.black,
            elevation: 0,
          )
        ),
        home: const HomePage(),
      ),
    );
  }
}
