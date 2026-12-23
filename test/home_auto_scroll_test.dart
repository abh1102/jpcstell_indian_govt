import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:jpcstell/app/services/storage_service.dart';
import 'package:jpcstell/Screens/home/controller/home_controller.dart';
import 'package:jpcstell/Screens/home/model/key_indicator.dart';
import 'package:jpcstell/Screens/home/model/latest_news.dart';
import 'package:jpcstell/Screens/home/view/home_screen.dart';

class _TestHomeController extends HomeController {
  @override
  Future<void> fetchKeyIndicators() async {
    isLoadingIndicators.value = false;
  }

  @override
  Future<void> fetchLatestNews() async {
    isLoadingNews.value = false;
  }

  @override
  Future<void> fetchReports() async {}
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await StorageService().init();
    Get.testMode = true;
  });

  tearDown(() {
    Get.reset();
  });

  Finder listWith(ScrollController controller) => find.byWidgetPredicate(
    (widget) => widget is ListView && widget.controller == controller,
  );

  testWidgets(
    'Key indicators scroll right to left and Latest News scrolls down, both stopping at their end',
    (tester) async {
      final controller = Get.put<HomeController>(_TestHomeController());

      await tester.pumpWidget(const GetMaterialApp(home: HomeScreen()));

      // Let the API calls fail (no network in tests) so both sections reach
      // their empty state before content is injected.
      await tester.pump();
      await tester.pump();

      for (
        var i = 0;
        i < 100 &&
            (controller.isLoadingIndicators.value ||
                controller.isLoadingNews.value);
        i++
      ) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(controller.isLoadingIndicators.value, isFalse);
      expect(controller.isLoadingNews.value, isFalse);

      // Inject content so both lists become scrollable.
      controller.indicators.value = List.generate(
        12,
        (i) => KeyIndicator(
          dataType: 'price',
          title: 'Indicator $i',
          subTitle: 'sub $i',
          icon: '',
          value: i.toDouble(),
        ),
      );
      controller.latestNews.value = List.generate(
        12,
        (i) => LatestNews(
          id: i,
          title: 'News $i',
          description: 'description $i',
          date: '01/01/2026',
          image: '',
        ),
      );

      await tester.pump();
      await tester.pump();

      final indicatorsFinder = listWith(controller.indicatorsScrollController);
      final newsFinder = listWith(controller.newsScrollController);
      expect(indicatorsFinder, findsOneWidget);
      expect(newsFinder, findsOneWidget);

      // ---------------------------------------------------------------
      // Direction: indicator content moves left, news content moves up.
      // ---------------------------------------------------------------
      final firstIndicatorLeft = tester.getTopLeft(find.text('Indicator 0')).dx;
      final firstNewsTop = tester.getTopLeft(find.text('News 0')).dy;

      await tester.pump(const Duration(seconds: 1));

      expect(
        tester.getTopLeft(find.text('Indicator 0')).dx,
        lessThan(firstIndicatorLeft),
        reason: 'Key indicators must auto scroll right to left',
      );
      expect(
        tester.getTopLeft(find.text('News 0')).dy,
        lessThan(firstNewsTop),
        reason: 'Latest news must auto scroll downwards',
      );
      expect(controller.indicatorsScrollController.offset, greaterThan(0));
      expect(controller.newsScrollController.offset, greaterThan(0));

      // ---------------------------------------------------------------
      // Dragging pauses that list's auto scroll, but not the other one.
      // ---------------------------------------------------------------
      final gesture = await tester.startGesture(
        tester.getCenter(indicatorsFinder),
      );
      await gesture.moveBy(const Offset(-40, 0));
      await tester.pump();

      final heldIndicatorOffset = controller.indicatorsScrollController.offset;
      final heldNewsOffset = controller.newsScrollController.offset;

      await tester.pump(const Duration(milliseconds: 500));

      expect(
        controller.indicatorsScrollController.offset,
        heldIndicatorOffset,
        reason: 'Auto scroll must pause while the user drags the list',
      );
      expect(
        controller.newsScrollController.offset,
        greaterThan(heldNewsOffset),
        reason:
            'The news list must keep scrolling while the indicators are dragged',
      );

      await gesture.up();
      await tester.pump(const Duration(milliseconds: 300));

      expect(
        controller.indicatorsScrollController.offset,
        greaterThan(heldIndicatorOffset),
        reason: 'Auto scroll must resume after the drag ends',
      );

      // ---------------------------------------------------------------
      // Both lists stop exactly at their end and stay there.
      // ---------------------------------------------------------------
      for (var i = 0; i < 400; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }

      final indicatorsPosition = controller.indicatorsScrollController.position;
      final newsPosition = controller.newsScrollController.position;

      expect(indicatorsPosition.maxScrollExtent, greaterThan(0));
      expect(newsPosition.maxScrollExtent, greaterThan(0));
      expect(
        controller.indicatorsScrollController.offset,
        moreOrLessEquals(indicatorsPosition.maxScrollExtent, epsilon: 0.5),
        reason: 'Key indicators must stop at the last item',
      );
      expect(
        controller.newsScrollController.offset,
        moreOrLessEquals(newsPosition.maxScrollExtent, epsilon: 0.5),
        reason: 'Latest news must stop at the last card',
      );

      final settledIndicatorOffset =
          controller.indicatorsScrollController.offset;
      final settledNewsOffset = controller.newsScrollController.offset;

      for (var i = 0; i < 50; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }

      expect(
        controller.indicatorsScrollController.offset,
        settledIndicatorOffset,
      );
      expect(controller.newsScrollController.offset, settledNewsOffset);

      // Cancel the auto scroll and carousel timers before the test ends.
      Get.delete<HomeController>(force: true);
    },
  );
}
