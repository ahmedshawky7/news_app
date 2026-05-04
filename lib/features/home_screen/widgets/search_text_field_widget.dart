import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/routing/app_routes.dart';
import 'package:news_app/core/widgets/custom_text_field.dart';

class SearchTextFieldWidget extends StatefulWidget {
  const SearchTextFieldWidget({super.key});

  @override
  State<SearchTextFieldWidget> createState() => _SearchTextFieldWidgetState();
}

class _SearchTextFieldWidgetState extends State<SearchTextFieldWidget> {
  bool _isSearchOpen = false;
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  void _handleSearch() {
    if (!_isSearchOpen) {
      setState(() => _isSearchOpen = true);
      Future.delayed(const Duration(milliseconds: 150), () {
        if (mounted) _focusNode.requestFocus();
      });
      return;
    }

    final value = _controller.text.trim();
    if (value.isNotEmpty) {
      GoRouter.of(context).pushNamed(
        AppRoutes.searchResultScreen,
        extra: value,
      );
      _closeSearch();
    } else {
      _closeSearch();
    }
  }

  void _closeSearch() {
    setState(() {
      _isSearchOpen = false;
      _controller.clear();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeInOut,
          width: _isSearchOpen ? 220.w : 0,
          child: _isSearchOpen
              ? CustomTextField(
            controller: _controller,
            focusNode: _focusNode,
            hintText: 'search'.tr(),
            width: 220.w,
            onFieldSubmitted: (value) {
              if (value.trim().isNotEmpty) {
                GoRouter.of(context).pushNamed(
                  AppRoutes.searchResultScreen,
                  extra: value.trim(),
                );
                _closeSearch();
              }
            },
          )
              : const SizedBox.shrink(),
        ),
        IconButton(
          onPressed: _handleSearch,
          icon: Icon(
            _isSearchOpen ? Icons.send : Icons.search,
            color: Colors.black87,
          ),
          splashRadius: 24,
        ),
      ],
    );
  }
}