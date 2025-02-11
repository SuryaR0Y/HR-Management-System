import 'package:flutter/material.dart';
import 'package:hrmware/core/constants/app_constants.dart';
import 'package:hrmware/core/utils/extensions.dart';

class AnimatedSearchBar extends StatefulWidget {
  const AnimatedSearchBar({
    super.key,
    this.hintText = 'Search...',
    this.onSearch,
  });

  final String hintText;
  final Function(String)? onSearch;

  @override
  State<AnimatedSearchBar> createState() => _AnimatedSearchBarState();
}

class _AnimatedSearchBarState extends State<AnimatedSearchBar> {
  final FocusNode _focusNode = FocusNode();
  final TextEditingController _controller = TextEditingController();
  double _width = 40;
  double _height = 40;
  bool _showSearchBar = false;

  void _onTap() {
    setState(() {
      _showSearchBar = !_showSearchBar;
      if (_showSearchBar) {
        _width = context.width * 0.45; // Expand to 45% of the screen width
        _height = 50;
        _focusNode.requestFocus(); // Focus on the TextField
      } else {
        _width = 40;
        _height = 40;
        _focusNode.unfocus(); // Unfocus the TextField
        _controller.clear(); // Clear the search input
        if (widget.onSearch != null) {
          widget.onSearch!(''); // Notify that the search is cleared
        }
      }
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _onTap,
      borderRadius: BorderRadius.circular(AppConstants.spacingSmall),
      child: AnimatedContainer(
        width: _width,
        height: _height,
        duration: const Duration(milliseconds: 500),
        curve: Curves.fastOutSlowIn,
        decoration: BoxDecoration(
          border: Border.all(color: context.colorScheme.surfaceDim),
          borderRadius: BorderRadius.circular(AppConstants.spacingSmall),
        ),
        child: _showSearchBar
            ? Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_rounded,
                        size: AppConstants.iconSizeMedium),
                    onPressed: _onTap,
                  ),
                  Expanded(
                    child: TextField(
                      focusNode: _focusNode,
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: widget.hintText,
                        border: InputBorder.none,
                      ),
                      onChanged: widget.onSearch,
                    ),
                  ),
                  if (_controller.text.isNotEmpty)
                    IconButton(
                      icon: const Icon(Icons.clear,
                          size: AppConstants.iconSizeSmall),
                      onPressed: () {
                        _controller.clear();
                        if (widget.onSearch != null) {
                          widget.onSearch!('');
                        }
                      },
                    ),
                ],
              )
            : const Icon(Icons.search),
      ),
    );
  }
}
