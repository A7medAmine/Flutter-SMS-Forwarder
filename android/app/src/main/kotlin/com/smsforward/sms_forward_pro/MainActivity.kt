package com.smsforward.sms_forward_pro

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.os.Build
import android.os.Bundle
import android.app.ActivityManager
import android.util.Log
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    companion object {
        const val CHANNEL = "com.smsforward.sms_receiver"
        const val TAG = "MainActivity"
    }

    private var smsReceiver: SmsBroadcastReceiver? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            CHANNEL
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "startService" -> {
                    val intent = Intent(this, SmsForwardService::class.java)
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                        startForegroundService(intent)
                    } else {
                        startService(intent)
                    }
                    result.success(true)
                }
                "stopService" -> {
                    val intent = Intent(this, SmsForwardService::class.java)
                    stopService(intent)
                    result.success(true)
                }
                "isServiceRunning" -> {
                    result.success(isServiceRunning())
                }
                else -> result.notImplemented()
            }
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        registerSmsBroadcastReceiver()
    }

    override fun onDestroy() {
        unregisterSmsBroadcastReceiver()
        super.onDestroy()
    }

    private fun isServiceRunning(): Boolean {
        val manager = getSystemService(Context.ACTIVITY_SERVICE) as android.app.ActivityManager
        for (service in manager.getRunningServices(Integer.MAX_VALUE)) {
            if (SmsForwardService::class.java.name == service.service.className) {
                return true
            }
        }
        return false
    }

    private fun registerSmsBroadcastReceiver() {
        if (smsReceiver == null) {
            smsReceiver = SmsBroadcastReceiver()
            val filter = IntentFilter(SmsReceiver.ACTION_SMS_RECEIVED)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                registerReceiver(smsReceiver, filter, RECEIVER_NOT_EXPORTED)
            } else {
                registerReceiver(smsReceiver, filter)
            }
            Log.d(TAG, "SMS broadcast receiver registered")
        }
    }

    private fun unregisterSmsBroadcastReceiver() {
        smsReceiver?.let {
            try {
                unregisterReceiver(it)
            } catch (_: Exception) {}
            smsReceiver = null
        }
    }

    private inner class SmsBroadcastReceiver : BroadcastReceiver() {
        override fun onReceive(context: Context, intent: Intent) {
            if (intent.action == SmsReceiver.ACTION_SMS_RECEIVED) {
                val sender = intent.getStringExtra(SmsReceiver.EXTRA_SENDER) ?: ""
                val body = intent.getStringExtra(SmsReceiver.EXTRA_BODY) ?: ""
                val simSlot = intent.getStringExtra(SmsReceiver.EXTRA_SIM_SLOT) ?: ""
                val timestamp = intent.getLongExtra(SmsReceiver.EXTRA_TIMESTAMP, 0L)

                // Relay to Flutter via MethodChannel
                flutterEngine?.dartExecutor?.binaryMessenger?.let { messenger ->
                    MethodChannel(messenger, CHANNEL).invokeMethod("onSmsReceived", mapOf(
                        "sender" to sender,
                        "body" to body,
                        "simSlot" to simSlot,
                        "timestamp" to timestamp
                    ))
                }
            }
        }
    }
}
