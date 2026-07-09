package com.example.ovulyn

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetProvider

class OvulynWidgetProvider : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        for (appWidgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.widget_layout).apply {
                val cycleDay = widgetData.getString("cycle_day", "1")
                val message = widgetData.getString("widget_message", "Have a great day!")
                
                setTextViewText(R.id.widget_day, cycleDay)
                setTextViewText(R.id.widget_message, message)
            }
            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}
