package com.example.ovulyn

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetProvider

class CycleWidgetProvider : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        for (appWidgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.widget_cycle).apply {
                // Get the 'cycleData' and 'cyclePhase' strings saved from Flutter
                val cycleData = widgetData.getString("cycleData", "Day 1")
                val cyclePhase = widgetData.getString("cyclePhase", "Open app to log data")

                setTextViewText(R.id.widget_data, cycleData)
                setTextViewText(R.id.widget_subtitle, cyclePhase)
            }
            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}
