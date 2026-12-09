package com.coretech.qavah

import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.provider.Settings
import androidx.glance.appwidget.updateAll
import com.coretech.qavah.calendar.DeviceCalendarBridge
import com.coretech.qavah.widget.QavahPrayerWidget
import com.coretech.qavah.widget.QavahWidgetWorker
import com.coretech.qavah.widget.WidgetSnapshotParser
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch

/**
 * Main Qavah Android Activity extending [FlutterFragmentActivity] so Android
 * BiometricPrompt (`local_auth`) works natively alongside our Kotlin MethodChannels
 * for the Jetpack Glance widget, CalendarContract sync, and deep links.
 */
class MainActivity : FlutterFragmentActivity() {

    companion object {
        const val EXTRA_QAVAH_ROUTE = "qavah_route"
    }

    private var pendingDeepLinkRoute: String? = null
    private var systemChannel: MethodChannel? = null

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        val route = extractRoute(intent)
        if (route != null) {
            pendingDeepLinkRoute = route
            systemChannel?.invokeMethod("onDeepLink", route)
        }
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        pendingDeepLinkRoute = extractRoute(intent)

        // 1. Jetpack Glance Home-Screen Widget Channel
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "com.coretech.qavah/widget",
        ).setMethodCallHandler { call, result ->
            val prefs = getSharedPreferences(
                WidgetSnapshotParser.PREFS_NAME,
                Context.MODE_PRIVATE,
            )
            when (call.method) {
                "updateSnapshot" -> {
                    val json = call.argument<String>("json") ?: ""
                    prefs.edit()
                        .putString(WidgetSnapshotParser.KEY_SNAPSHOT_JSON, json)
                        .apply()
                    QavahWidgetWorker.schedulePeriodic(applicationContext)
                    CoroutineScope(Dispatchers.IO).launch {
                        try {
                            QavahPrayerWidget().updateAll(applicationContext)
                        } catch (_: Exception) {
                            // Widget may not be pinned on home screen yet; snapshot is stored.
                        }
                    }
                    result.success(true)
                }

                "clearSnapshot" -> {
                    prefs.edit()
                        .remove(WidgetSnapshotParser.KEY_SNAPSHOT_JSON)
                        .apply()
                    CoroutineScope(Dispatchers.IO).launch {
                        try {
                            QavahPrayerWidget().updateAll(applicationContext)
                        } catch (_: Exception) {
                        }
                    }
                    result.success(true)
                }

                else -> result.notImplemented()
            }
        }

        // 2. Native Android Device Calendar (CalendarContract) Channel
        val calendarBridge = DeviceCalendarBridge(applicationContext)
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "com.coretech.qavah/device_calendar",
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "listCalendars" -> result.success(calendarBridge.listWritableCalendars())
                "upsertEvent" -> {
                    val calId = call.argument<String>("calendarId")?.toLongOrNull()
                    val existingId = call.argument<String>("existingEventId")?.toLongOrNull()
                    val title = call.argument<String>("title") ?: ""
                    val description = call.argument<String>("description") ?: ""
                    val startMs = call.argument<Number>("startEpochMs")?.toLong() ?: 0L
                    val endMs = call.argument<Number>("endEpochMs")?.toLong() ?: 0L
                    val allDay = call.argument<Boolean>("allDay") ?: false
                    if (calId == null || title.isBlank() || startMs <= 0L) {
                        result.success(null)
                    } else {
                        result.success(
                            calendarBridge.upsertEvent(
                                calendarId = calId,
                                existingEventId = existingId,
                                title = title,
                                description = description,
                                startEpochMs = startMs,
                                endEpochMs = endMs,
                                allDay = allDay,
                            ),
                        )
                    }
                }

                "deleteEvent" -> {
                    val eventId = call.argument<String>("eventId")?.toLongOrNull() ?: 0L
                    result.success(calendarBridge.deleteEvent(eventId))
                }

                else -> result.notImplemented()
            }
        }

        // 3. System / Deep-link / Exact Alarm Settings Channel
        systemChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "com.coretech.qavah/system",
        ).also { channel ->
            channel.setMethodCallHandler { call, result ->
                when (call.method) {
                    "consumeInitialRoute" -> {
                        val route = pendingDeepLinkRoute
                        pendingDeepLinkRoute = null
                        result.success(route)
                    }

                    "openExactAlarmSettings" -> {
                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                            val alarmIntent = Intent(
                                Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM,
                                Uri.parse("package:$packageName"),
                            ).apply {
                                flags = Intent.FLAG_ACTIVITY_NEW_TASK
                            }
                            startActivity(alarmIntent)
                            result.success(true)
                        } else {
                            result.success(false)
                        }
                    }

                    else -> result.notImplemented()
                }
            }
        }
    }

    private fun extractRoute(intent: Intent?): String? {
        val extraRoute = intent?.getStringExtra(EXTRA_QAVAH_ROUTE)
        if (!extraRoute.isNullOrBlank() && extraRoute.startsWith("/")) {
            return extraRoute
        }
        val data = intent?.data ?: return null
        if (data.scheme != "qavah") return null
        return when (data.host) {
            "prayer" -> "/prayer"
            "bible" -> "/bible"
            "journal" -> "/journal"
            "notifications" -> "/notifications"
            "home" -> "/home"
            else -> "/home"
        }
    }
}
