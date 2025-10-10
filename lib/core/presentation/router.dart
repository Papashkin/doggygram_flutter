import 'package:doggygram_flutter/core/di/locator.dart';
import 'package:doggygram_flutter/core/presentation/bottom_navigation_view.dart';
import 'package:doggygram_flutter/core/presentation/route_paths.dart';
import 'package:doggygram_flutter/presentation/features/breedimages/widget/breed_images_screen.dart';
import 'package:doggygram_flutter/presentation/features/favourites/widget/favourites_screen.dart';
import 'package:doggygram_flutter/presentation/features/home/widget/home_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/features/about/widget/about_screen.dart';
import '../../presentation/features/breedimages/cubit/breed_images_cubit.dart';

final mainRouter = GoRouter(
  initialLocation: RoutePaths.Home,
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return BottomNavigationView(child: child);
      },
      routes: [
        GoRoute(
          path: RoutePaths.Home,
          builder: (context, state) => HomeScreen(),
          routes: <RouteBase>[
            GoRoute(
              path: RoutePaths.BreedImages,
              builder: (context, state) {
                final breedName = state.pathParameters['breedName'];
                return BlocProvider(
                  key: ValueKey(breedName),
                  create: (_) => getIt.get<BreedImagesCubit>()..init(breedName),
                  child: BreedImages2Screen(
                    breedName,
                    key: ValueKey(breedName),
                  ),
                );
              },
            ),
          ],
        ),
        GoRoute(
          path: RoutePaths.Favourites,
          builder: (context, state) => FavouritesScreen(),
        ),
        GoRoute(
          path: RoutePaths.About,
          builder: (context, state) => AboutScreen(),
        ),
      ],
    ),
  ],
);
