# ==============================================================================
# Qavah — Android R8 / ProGuard Release Rules
# ==============================================================================

# Preserve line numbers and source file names for Firebase Crashlytics stack traces
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute SourceFile

# Preserve Qavah Kotlin Activity, MethodChannels, Calendar bridge, and Glance Widget
-keep class com.coretech.qavah.MainActivity { *; }
-keep class com.coretech.qavah.calendar.** { *; }
-keep class com.coretech.qavah.widget.** { *; }

# Keep AndroidX WorkManager worker constructor used by QavahWidgetWorker
-keepclassmembers class * extends androidx.work.ListenableWorker {
    public <init>(android.content.Context, androidx.work.WorkerParameters);
}

# Keep Jetpack Glance widget receivers & Compose entrypoints
-keep class * extends androidx.glance.appwidget.GlanceAppWidgetReceiver { *; }
-keep class * extends androidx.glance.appwidget.GlanceAppWidget { *; }

# Keep flutter_local_notifications scheduled receivers & GSON/serialized notification payloads
-keep class com.dexterous.flutterlocalnotifications.** { *; }

# Keep SQLite3 / Drift JNI native bindings
-keep class org.sqlite.** { *; }
-keep class com.google.errorprone.annotations.** { *; }
-dontwarn com.google.errorprone.annotations.**
-dontwarn javax.annotation.**
