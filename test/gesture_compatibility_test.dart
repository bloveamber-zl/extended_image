import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _wrapGestureWidget(
  ExtendedImageGestureState state,
  Widget child,
) {
  return state.wrapGestureWidget(child);
}

void main() {
  test('exposes extended_image 8.3 gesture compatibility APIs', () {
    final ImageBuilderForGesture builder = (
      Widget image, {
      ExtendedImageGestureState? imageGestureState,
    }) {
      return image;
    };

    expect(builder(const SizedBox()), isA<Widget>());
    expect(GestureWidgetDelegateFromState, isNotNull);
    expect(
        _wrapGestureWidget,
        isA<
            Widget Function(
              ExtendedImageGestureState,
              Widget,
            )>());
  });
}
