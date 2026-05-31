import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app/di/injector.dart';
import 'bloc/gif_details_bloc.dart';
import 'bloc/gif_details_event.dart';
import 'pages/gif_details_page.dart';

class GifDetailsNavigation {
  GifDetailsNavigation._();

  static void open(BuildContext context, String gifId) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => getIt<GifDetailsBloc>()..add(LoadGifDetails(gifId)),
          child: GifDetailsPage(gifId: gifId),
        ),
      ),
    );
  }
}
