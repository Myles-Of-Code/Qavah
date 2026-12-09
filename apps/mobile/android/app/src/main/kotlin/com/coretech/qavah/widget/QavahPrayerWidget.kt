package com.coretech.qavah.widget

import android.content.Context
import android.content.Intent
import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.glance.GlanceId
import androidx.glance.GlanceModifier
import androidx.glance.Image
import androidx.glance.ImageProvider
import androidx.glance.action.clickable
import androidx.glance.appwidget.GlanceAppWidget
import androidx.glance.appwidget.action.actionStartActivity
import androidx.glance.appwidget.cornerRadius
import androidx.glance.appwidget.provideContent
import androidx.glance.background
import androidx.glance.color.ColorProvider
import androidx.glance.layout.Alignment
import androidx.glance.layout.Box
import androidx.glance.layout.Column
import androidx.glance.layout.Row
import androidx.glance.layout.Spacer
import androidx.glance.layout.fillMaxSize
import androidx.glance.layout.fillMaxWidth
import androidx.glance.layout.height
import androidx.glance.layout.padding
import androidx.glance.layout.size
import androidx.glance.layout.width
import androidx.glance.text.FontWeight
import androidx.glance.text.Text
import androidx.glance.text.TextStyle
import com.coretech.qavah.MainActivity
import com.coretech.qavah.R

/**
 * Native Jetpack Glance Prayer Times Home-Screen Widget faithfully matching
 * `prayer_times_widget/code.html` in the Qavah Monochrome Editorial palette.
 */
class QavahPrayerWidget : GlanceAppWidget() {

    override suspend fun provideGlance(context: Context, id: GlanceId) {
        val prefs = context.getSharedPreferences(
            WidgetSnapshotParser.PREFS_NAME,
            Context.MODE_PRIVATE,
        )
        val snapshot = WidgetSnapshotParser.parse(
            prefs.getString(WidgetSnapshotParser.KEY_SNAPSHOT_JSON, null),
        )
        val nowMs = System.currentTimeMillis()
        val launchIntent = Intent(context, MainActivity::class.java).apply {
            action = Intent.ACTION_MAIN
            addCategory(Intent.CATEGORY_LAUNCHER)
            putExtra(
                MainActivity.EXTRA_QAVAH_ROUTE,
                if (snapshot.isSignedIn) "/prayer" else "/home",
            )
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or
                Intent.FLAG_ACTIVITY_CLEAR_TOP or
                Intent.FLAG_ACTIVITY_SINGLE_TOP
        }

        provideContent {
            QavahWidgetContent(
                snapshot = snapshot,
                countdownText = WidgetSnapshotParser.formatCountdown(
                    snapshot.nextTriggerEpochMs,
                    nowMs,
                ),
                launchIntent = launchIntent,
            )
        }
    }
}

private val surfaceBg = ColorProvider(day = Color(0xFFFFFFFF), night = Color(0xFF141416))
private val containerLowBg = ColorProvider(day = Color(0xFFF5F5F7), night = Color(0xFF1C1C1E))
private val primaryInk = ColorProvider(day = Color(0xFF0A0A0C), night = Color(0xFFFFFFFF))
private val onPrimaryInk = ColorProvider(day = Color(0xFFFFFFFF), night = Color(0xFF0A0A0C))
private val textPrimary = ColorProvider(day = Color(0xFF0A0A0C), night = Color(0xFFFFFFFF))
private val textSecondary = ColorProvider(day = Color(0xFF55555A), night = Color(0xFFAEAEB2))

@Composable
private fun QavahWidgetContent(
    snapshot: WidgetSnapshot,
    countdownText: String,
    launchIntent: Intent,
) {
    Column(
        modifier = GlanceModifier
            .fillMaxSize()
            .cornerRadius(20.dp)
            .background(surfaceBg)
            .clickable(actionStartActivity(launchIntent))
            .padding(14.dp),
        verticalAlignment = Alignment.Vertical.CenterVertically,
    ) {
        // Header row: Monochrome Qavah mark + Next Prayer + Time/Countdown
        Row(
            modifier = GlanceModifier.fillMaxWidth(),
            verticalAlignment = Alignment.Vertical.CenterVertically,
        ) {
            Box(
                modifier = GlanceModifier
                    .size(40.dp)
                    .cornerRadius(12.dp)
                    .background(Color(0xFF0A0A0C)),
                contentAlignment = Alignment.Center,
            ) {
                Image(
                    provider = ImageProvider(R.drawable.ic_qavah_widget_mark),
                    contentDescription = "Qavah",
                    modifier = GlanceModifier.size(22.dp),
                )
            }

            Spacer(modifier = GlanceModifier.width(10.dp))

            Column(modifier = GlanceModifier.defaultWeight()) {
                Text(
                    text = if (snapshot.isSignedIn) "Qavah · Next prayer" else "Qavah",
                    style = TextStyle(
                        color = textSecondary,
                        fontSize = 11.sp,
                        fontWeight = FontWeight.Medium,
                    ),
                    maxLines = 1,
                )
                Text(
                    text = when {
                        !snapshot.isSignedIn -> "Sign in to view prayers"
                        snapshot.nextTitle.isBlank() -> "No prayers scheduled yet"
                        else -> snapshot.nextTitle
                    },
                    style = TextStyle(
                        color = textPrimary,
                        fontSize = 15.sp,
                        fontWeight = FontWeight.Bold,
                    ),
                    maxLines = 1,
                )
            }

            if (snapshot.isSignedIn && snapshot.nextTimeLabel.isNotBlank()) {
                Column(horizontalAlignment = Alignment.Horizontal.End) {
                    Text(
                        text = snapshot.nextTimeLabel,
                        style = TextStyle(
                            color = textPrimary,
                            fontSize = 16.sp,
                            fontWeight = FontWeight.Bold,
                        ),
                        maxLines = 1,
                    )
                    if (countdownText.isNotBlank()) {
                        Text(
                            text = countdownText,
                            style = TextStyle(
                                color = textSecondary,
                                fontSize = 11.sp,
                                fontWeight = FontWeight.Medium,
                            ),
                            maxLines = 1,
                        )
                    }
                }
            }
        }

        // 3-Watch Daily Schedule Strip when signed in and slots are available
        if (snapshot.isSignedIn && snapshot.slots.isNotEmpty()) {
            Spacer(modifier = GlanceModifier.height(10.dp))
            Row(
                modifier = GlanceModifier
                    .fillMaxWidth()
                    .cornerRadius(14.dp)
                    .background(containerLowBg)
                    .padding(4.dp),
                verticalAlignment = Alignment.Vertical.CenterVertically,
            ) {
                snapshot.slots.forEachIndexed { index, slot ->
                    val isNext = slot.status == "next"
                    val isCompleted = slot.status == "completed"
                    val slotBg = if (isNext) primaryInk else surfaceBg
                    val labelColor = if (isNext) onPrimaryInk else textSecondary
                    val timeColor = if (isNext) onPrimaryInk else textPrimary
                    val glyph = when {
                        isCompleted -> "✓"
                        isNext -> "●"
                        else -> "○"
                    }

                    Row(
                        modifier = GlanceModifier
                            .defaultWeight()
                            .cornerRadius(10.dp)
                            .background(slotBg)
                            .padding(horizontal = 8.dp, vertical = 6.dp),
                        verticalAlignment = Alignment.Vertical.CenterVertically,
                    ) {
                        Column(modifier = GlanceModifier.defaultWeight()) {
                            Text(
                                text = slot.label,
                                style = TextStyle(
                                    color = labelColor,
                                    fontSize = 10.sp,
                                    fontWeight = FontWeight.Medium,
                                ),
                                maxLines = 1,
                            )
                            Text(
                                text = slot.timeLabel,
                                style = TextStyle(
                                    color = timeColor,
                                    fontSize = 12.sp,
                                    fontWeight = FontWeight.Bold,
                                ),
                                maxLines = 1,
                            )
                        }
                        Text(
                            text = glyph,
                            style = TextStyle(
                                color = if (isNext) onPrimaryInk else textPrimary,
                                fontSize = 12.sp,
                                fontWeight = FontWeight.Bold,
                            ),
                        )
                    }
                    if (index < snapshot.slots.lastIndex) {
                        Spacer(modifier = GlanceModifier.width(4.dp))
                    }
                }
            }
        }
    }
}
