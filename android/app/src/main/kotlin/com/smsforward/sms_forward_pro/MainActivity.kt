import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.os.Build
import android.os.Bundle
import android.telephony.SmsManager
import android.util.Log
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    companion object {
        const val CHANNEL = "com.smsforward.sms_receiver"
        const val SMS_SEND_CHANNEL = "com.smsforward.sms_sender"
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
                "updateNotification" -> {
                    val received = call.argument<Int>("received") ?: 0
                    val forwarded = call.argument<Int>("forwarded") ?: 0
                    val pending = call.argument<Int>("pending") ?: 0
                    updateServiceNotification(received, forwarded, pending)
                    result.success(true)
                }
                else -> result.notImplemented()
            }
        }

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            SMS_SEND_CHANNEL
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "sendSms" -> {
                    val phone = call.argument<String>("phone") ?: ""
                    val message = call.argument<String>("message") ?: ""
                    if (phone.isEmpty()) {
                        result.error("INVALID_ARGS", "Phone number is required", null)
                        return@setMethodCallHandler
                    }
                    try {
                        sendSms(phone, message)
                        result.success(true)
                    } catch (e: Exception) {
                        Log.e(TAG, "Failed to send SMS: ${e.message}", e)
                        result.error("SEND_FAILED", e.message, null)
                    }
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

    private fun updateServiceNotification(received: Int, forwarded: Int, pending: Int) {
        val intent = Intent(this, SmsForwardService::class.java).apply {
            action = "UPDATE_NOTIFICATION"
            putExtra("received", received)
            putExtra("forwarded", forwarded)
            putExtra("pending", pending)
        }
        try {
            startService(intent)
        } catch (_: Exception) {}
    }

    private fun sendSms(phone: String, message: String) {
        val smsManager: SmsManager = SmsManager.getDefault()

        if (message.length <= 160) {
            smsManager.sendTextMessage(phone, null, message, null, null)
        } else {
            val parts = smsManager.divideMessage(message)
            val sentIntents = arrayListOf<PendingIntent>()
            val deliveryIntents = arrayListOf<PendingIntent>()

            for (i in parts.indices) {
                sentIntents.add(
                    PendingIntent.getBroadcast(
                        this, i,
                        Intent("SMS_SENT_$i"),
                        PendingIntent.FLAG_IMMUTABLE
                    )
                )
                deliveryIntents.add(
                    PendingIntent.getBroadcast(
                        this, i,
                        Intent("SMS_DELIVERED_$i"),
                        PendingIntent.FLAG_IMMUTABLE
                    )
                )
            }

            smsManager.sendMultipartTextMessage(phone, null, parts, sentIntents, deliveryIntents)
        }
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
