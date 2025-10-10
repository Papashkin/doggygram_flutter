import 'package:doggygram_flutter/core/presentation/constant_components.dart';
import 'package:doggygram_flutter/generated/l10n.dart';
import 'package:doggygram_flutter/presentation/features/breedimages/cubit/breed_images_cubit.dart';
import 'package:doggygram_flutter/presentation/features/breedimages/widget/breed_images_grid.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/locator.dart';
import '../../../../core/presentation/error_view.dart';
import '../breed_images_state.dart';

class BreedImages2Screen extends StatelessWidget {
  final String? breedName;

  const BreedImages2Screen(this.breedName, {super.key});

  static final _local = getIt<AppLocalizations>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(breedName ?? _local.breed_images_unknown_title),
        centerTitle: true,
      ),
      body: Center(
        child: BlocBuilder<BreedImagesCubit, BreedImagesState>(
          builder: (context, state) {
            switch (state) {
              case Loading():
                return loadingView;
              case Content():
                return breedImagesGrid(
                  context,
                  state.breedImages,
                  (item) =>
                      context.read<BreedImagesCubit>().onFavouriteIconTap(item),
                );
              case Error():
                return ErrorView(state.type.toMessage());
            }
          },
        ),
      ),
    );
  }
}
