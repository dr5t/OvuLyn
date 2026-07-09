import 'package:home_widget/home_widget.dart';

class NativeWidgetService {
  static const String appGroupId = 'group.com.example.ovulyn'; // iOS App Group ID
  static const String androidWidgetName = 'CycleWidgetProvider';
  static const String iosWidgetName = 'CycleWidget';

  static Future<void> initialize() async {
    await HomeWidget.setAppGroupId(appGroupId);
  }

  /// Syncs the current cycle day and phase to the native OS widgets.
  /// Example: syncCycleData("Day 14", "Ovulation")
  static Future<void> syncCycleData(String cycleData, String cyclePhase) async {
    // 1. Save data to the shared container (SharedPreferences on Android, UserDefaults on iOS)
    await HomeWidget.saveWidgetData<String>('cycleData', cycleData);
    await HomeWidget.saveWidgetData<String>('cyclePhase', cyclePhase);

    // 2. Tell the OS to update the widgets
    await HomeWidget.updateWidget(
      name: androidWidgetName,
      iOSName: iosWidgetName,
    );
  }
}
