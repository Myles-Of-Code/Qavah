package com.coretech.qavah.widget

import org.json.JSONObject

data class WidgetPrayerSlot(
    val label: String,
    val timeLabel: String,
    val status: String, // completed | next | upcoming
)

data class WidgetSnapshot(
    val isSignedIn: Boolean,
    val nextTitle: String,
    val nextTimeLabel: String,
    val nextTriggerEpochMs: Long?,
    val slots: List<WidgetPrayerSlot>,
) {
    companion object {
        val SIGNED_OUT = WidgetSnapshot(
            isSignedIn = false,
            nextTitle = "",
            nextTimeLabel = "",
            nextTriggerEpochMs = null,
            slots = emptyList(),
        )
    }
}

object WidgetSnapshotParser {
    const val PREFS_NAME = "qavah_widget_prefs"
    const val KEY_SNAPSHOT_JSON = "prayer_widget_snapshot_json"

    fun parse(rawJson: String?): WidgetSnapshot {
        if (rawJson.isNullOrBlank()) return WidgetSnapshot.SIGNED_OUT
        return try {
            val obj = JSONObject(rawJson)
            val isSignedIn = obj.optBoolean("isSignedIn", false)
            if (!isSignedIn) return WidgetSnapshot.SIGNED_OUT

            val nextTitle = obj.optString("nextTitle", "")
            val nextTimeLabel = obj.optString("nextTimeLabel", "")
            val triggerMs = if (obj.has("nextTriggerEpochMs") && !obj.isNull("nextTriggerEpochMs")) {
                obj.optLong("nextTriggerEpochMs", 0L).takeIf { it > 0L }
            } else {
                null
            }

            val slotsJson = obj.optJSONArray("slots")
            val slots = mutableListOf<WidgetPrayerSlot>()
            if (slotsJson != null) {
                for (i in 0 until minOf(slotsJson.length(), 3)) {
                    val item = slotsJson.optJSONObject(i) ?: continue
                    slots.add(
                        WidgetPrayerSlot(
                            label = item.optString("label", "Watch"),
                            timeLabel = item.optString("timeLabel", "--:--"),
                            status = item.optString("status", "upcoming"),
                        ),
                    )
                }
            }

            WidgetSnapshot(
                isSignedIn = true,
                nextTitle = nextTitle,
                nextTimeLabel = nextTimeLabel,
                nextTriggerEpochMs = triggerMs,
                slots = slots,
            )
        } catch (_: Exception) {
            WidgetSnapshot.SIGNED_OUT
        }
    }

    fun formatCountdown(triggerEpochMs: Long?, nowEpochMs: Long): String {
        if (triggerEpochMs == null) return ""
        val deltaMinutes = ((triggerEpochMs - nowEpochMs) / 60_000L)
        if (deltaMinutes <= 0L) return "Now"
        if (deltaMinutes < 60L) return "in $deltaMinutes min"
        val hours = deltaMinutes / 60L
        val mins = deltaMinutes % 60L
        if (hours < 24L) {
            return if (mins == 0L) "in ${hours}h" else "in ${hours}h ${mins}m"
        }
        val days = hours / 24L
        return if (days == 1L) "Tomorrow" else "in ${days}d"
    }
}
