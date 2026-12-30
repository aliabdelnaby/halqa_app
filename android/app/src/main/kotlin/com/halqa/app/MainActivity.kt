package com.halqa.app

import android.app.Activity
import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel

// كشف لقطة الشاشة لشات الجلسة: يُرسل حدثاً لـ Flutter عبر قناة
// halqa/screen_capture ما دام الشات يستمع والتطبيق ظاهر. واجهة أندرويد
// متاحة من الإصدار 14 (API 34) فقط، والأقدم لا يُرسل شيئاً.
class MainActivity : FlutterActivity() {
    private var sink: EventChannel.EventSink? = null
    private var callback: Any? = null
    private var started = false

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        EventChannel(flutterEngine.dartExecutor.binaryMessenger, "halqa/screen_capture")
            .setStreamHandler(object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink) {
                    sink = events
                    if (started) register()
                }

                override fun onCancel(arguments: Any?) {
                    unregister()
                    sink = null
                }
            })
    }

    override fun onStart() {
        super.onStart()
        started = true
        if (sink != null) register()
    }

    override fun onStop() {
        unregister()
        started = false
        super.onStop()
    }

    private fun register() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.UPSIDE_DOWN_CAKE || callback != null) return
        val cb = Activity.ScreenCaptureCallback { sink?.success(null) }
        registerScreenCaptureCallback(mainExecutor, cb)
        callback = cb
    }

    private fun unregister() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.UPSIDE_DOWN_CAKE) return
        val cb = callback as? Activity.ScreenCaptureCallback ?: return
        unregisterScreenCaptureCallback(cb)
        callback = null
    }
}
