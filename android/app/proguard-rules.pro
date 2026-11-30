# Flutter engine & plugin registrant
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }
-dontwarn io.flutter.embedding.**

# Play Core (referenced by Flutter deferred components; not used by this app)
-dontwarn com.google.android.play.core.**

# audioplayers
-keep class xyz.luan.audioplayers.** { *; }

# Strip Android log calls from release builds
-assumenosideeffects class android.util.Log {
    public static *** d(...);
    public static *** v(...);
    public static *** i(...);
}
