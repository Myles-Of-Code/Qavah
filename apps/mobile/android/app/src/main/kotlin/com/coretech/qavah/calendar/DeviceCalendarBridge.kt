package com.coretech.qavah.calendar

import android.Manifest
import android.content.ContentUris
import android.content.ContentValues
import android.content.Context
import android.content.pm.PackageManager
import android.provider.CalendarContract
import androidx.core.content.ContextCompat
import java.util.TimeZone

/**
 * Native Android CalendarContract bridge for listing writable device calendars
 * and upserting/deleting Qavah-managed events without creating duplicates.
 */
class DeviceCalendarBridge(private val context: Context) {

    private fun hasCalendarPermission(): Boolean {
        val read = ContextCompat.checkSelfPermission(
            context,
            Manifest.permission.READ_CALENDAR,
        ) == PackageManager.PERMISSION_GRANTED
        val write = ContextCompat.checkSelfPermission(
            context,
            Manifest.permission.WRITE_CALENDAR,
        ) == PackageManager.PERMISSION_GRANTED
        return read && write
    }

    fun listWritableCalendars(): List<Map<String, Any?>> {
        if (!hasCalendarPermission()) return emptyList()

        val projection = arrayOf(
            CalendarContract.Calendars._ID,
            CalendarContract.Calendars.CALENDAR_DISPLAY_NAME,
            CalendarContract.Calendars.ACCOUNT_NAME,
            CalendarContract.Calendars.CALENDAR_ACCESS_LEVEL,
            CalendarContract.Calendars.IS_PRIMARY,
        )
        val selection = "${CalendarContract.Calendars.CALENDAR_ACCESS_LEVEL} >= ?"
        val selectionArgs = arrayOf(CalendarContract.Calendars.CAL_ACCESS_CONTRIBUTOR.toString())

        val results = mutableListOf<Map<String, Any?>>()
        context.contentResolver.query(
            CalendarContract.Calendars.CONTENT_URI,
            projection,
            selection,
            selectionArgs,
            "${CalendarContract.Calendars.IS_PRIMARY} DESC, ${CalendarContract.Calendars.CALENDAR_DISPLAY_NAME} ASC",
        )?.use { cursor ->
            val idIdx = cursor.getColumnIndexOrThrow(CalendarContract.Calendars._ID)
            val nameIdx = cursor.getColumnIndexOrThrow(CalendarContract.Calendars.CALENDAR_DISPLAY_NAME)
            val accIdx = cursor.getColumnIndexOrThrow(CalendarContract.Calendars.ACCOUNT_NAME)
            val primaryIdx = cursor.getColumnIndexOrThrow(CalendarContract.Calendars.IS_PRIMARY)

            while (cursor.moveToNext()) {
                results.add(
                    mapOf(
                        "id" to cursor.getLong(idIdx).toString(),
                        "name" to (cursor.getString(nameIdx) ?: "Device Calendar"),
                        "accountName" to (cursor.getString(accIdx) ?: ""),
                        "isPrimary" to (cursor.getInt(primaryIdx) == 1),
                    ),
                )
            }
        }
        return results
    }

    fun upsertEvent(
        calendarId: Long,
        existingEventId: Long?,
        title: String,
        description: String,
        startEpochMs: Long,
        endEpochMs: Long,
        allDay: Boolean,
    ): String? {
        if (!hasCalendarPermission()) return null

        val values = ContentValues().apply {
            put(CalendarContract.Events.CALENDAR_ID, calendarId)
            put(CalendarContract.Events.TITLE, title)
            put(CalendarContract.Events.DESCRIPTION, description)
            put(CalendarContract.Events.DTSTART, startEpochMs)
            put(CalendarContract.Events.DTEND, maxOf(endEpochMs, startEpochMs + 60_000L))
            put(CalendarContract.Events.ALL_DAY, if (allDay) 1 else 0)
            put(CalendarContract.Events.EVENT_TIMEZONE, TimeZone.getDefault().id)
        }

        if (existingEventId != null && existingEventId > 0L) {
            val updateUri = ContentUris.withAppendedId(
                CalendarContract.Events.CONTENT_URI,
                existingEventId,
            )
            val updated = context.contentResolver.update(updateUri, values, null, null)
            if (updated > 0) {
                return existingEventId.toString()
            }
        }

        val insertedUri = context.contentResolver.insert(
            CalendarContract.Events.CONTENT_URI,
            values,
        ) ?: return null
        return insertedUri.lastPathSegment
    }

    fun deleteEvent(eventId: Long): Boolean {
        if (!hasCalendarPermission() || eventId <= 0L) return false
        val deleteUri = ContentUris.withAppendedId(
            CalendarContract.Events.CONTENT_URI,
            eventId,
        )
        return context.contentResolver.delete(deleteUri, null, null) > 0
    }
}
