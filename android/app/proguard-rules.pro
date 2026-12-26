# Keep Capacitor bridge and MainActivity intact
-keep class com.cheeserush.game.MainActivity { *; }
-keep class com.getcapacitor.** { *; }
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}
