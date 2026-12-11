package com.example.user_feedback_app

import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterFragmentActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "user_feedback_app/storage")
            .setMethodCallHandler { call, result ->
                if (call.method == "getExternalMediaDirectory") {
                    val mediaDirectory = getExternalMediaDirs().firstOrNull()
                    if (mediaDirectory == null) {
                        result.error("MEDIA_DIRECTORY_UNAVAILABLE", "External media directory is unavailable", null)
                    } else {
                        result.success(mediaDirectory.absolutePath)
                    }
                } else {
                    result.notImplemented()
                }
            }
    }
}
