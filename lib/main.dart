// level1
// import 'package:flutter/material.dart';
// import 'bai1_counter_cubit.dart';

// void main() {
//   runApp(const MaterialApp(
//     debugShowCheckedModeBanner: false,
//     home: CounterPage(),
//   ));
// }
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// import 'cubits/theme_cubit.dart';
// import 'bai2_theme_cubit.dart';
// void main() {
//   runApp(
//     BlocProvider(
//       create: (_) => ThemeCubit(),
//       child: const MyApp(),
//     ),
//   );
// }
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<ThemeCubit, ThemeData>(
//       builder: (context, theme) {
//         return MaterialApp(
//           debugShowCheckedModeBanner: false,
//           theme: theme,
//           home: const ThemePage(),
//         );
//       },
//     );
//   }
// }
// level 3

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// import 'cubits/cart_cubit.dart';
// import 'bai3_cart_cubit.dart';

// void main() {
//   runApp(
//     BlocProvider(
//       create: (_) => CartCubit(),
//       child: const MyApp(),
//     ),
//   );
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: CartView(),
//     );
//   }
// }
// level 4
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubits/counter_cubit.dart';
import 'cubits/theme_cubit.dart';
import 'cubits/cart_cubit.dart';

import 'bai3_cart_cubit.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CounterCubit()),
        BlocProvider(create: (_) => ThemeCubit()),
        BlocProvider(create: (_) => CartCubit()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeData>(
      builder: (context, theme) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: theme,
          home: const CartView(),
        );
      },
    );
  }
}

