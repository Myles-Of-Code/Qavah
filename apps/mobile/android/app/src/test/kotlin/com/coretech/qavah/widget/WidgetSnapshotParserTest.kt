package com.coretech.qavah.widget

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class WidgetSnapshotParserTest {

    @Test
    fun returnsSignedOutOnEmptyOrMalformedJson() {
        assertFalse(WidgetSnapshotParser.parse(null).isSignedIn)
        assertFalse(WidgetSnapshotParser.parse("").isSignedIn)
        assertFalse(WidgetSnapshotParser.parse("{bad-json").isSignedIn)
    }

    @Test
    fun parsesSignedInSnapshotWithThreeSlots() {
        val json = """
            {
              "isSignedIn": true,
              "nextTitle": "Midday Intercession",
              "nextTimeLabel": "12:00 PM",
              "nextTriggerEpochMs": 1760000000000,
              "slots": [
                {"label": "Dawn", "timeLabel": "05:30", "status": "completed"},
                {"label": "Midday", "timeLabel": "12:00", "status": "next"},
                {"label": "Evening", "timeLabel": "21:30", "status": "upcoming"}
              ]
            }
        """.trimIndent()

        val parsed = WidgetSnapshotParser.parse(json)
        assertTrue(parsed.isSignedIn)
        assertEquals("Midday Intercession", parsed.nextTitle)
        assertEquals("12:00 PM", parsed.nextTimeLabel)
        assertEquals(3, parsed.slots.size)
        assertEquals("completed", parsed.slots[0].status)
        assertEquals("next", parsed.slots[1].status)
        assertEquals("upcoming", parsed.slots[2].status)
    }

    @Test
    fun formatsCountdownCleanlyAcrossRanges() {
        val base = 1_760_000_000_000L
        assertEquals("Now", WidgetSnapshotParser.formatCountdown(base - 1_000L, base))
        assertEquals("in 25 min", WidgetSnapshotParser.formatCountdown(base + 25 * 60_000L, base))
        assertEquals("in 2h 15m", WidgetSnapshotParser.formatCountdown(base + 135 * 60_000L, base))
        assertEquals("Tomorrow", WidgetSnapshotParser.formatCountdown(base + 26 * 3_600_000L, base))
    }
}
