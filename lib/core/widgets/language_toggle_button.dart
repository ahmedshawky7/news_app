import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/constants/constants.dart';
import 'package:news_app/features/home_screen/cubit/home_cubit.dart';

class LanguageToggleButton extends StatelessWidget {
  const LanguageToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () async {
        final currentLang = context.locale.languageCode;
        final newLang = currentLang == 'en' ? 'ar' : 'en';

        await context.setLocale(Locale(newLang));
        AppConstants.language = newLang;


        if (context.mounted) {
          try {
            context.read<HomeCubit>().getTopHeadlines(newLang);
          } catch (_) {
            // Cubit مش موجود في الـ context (مثل Search Screen) - عادي
          }
        }
      },
      icon: const Icon(Icons.language),
    );
  }
}
