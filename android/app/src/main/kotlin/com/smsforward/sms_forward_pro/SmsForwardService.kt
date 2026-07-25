package com.smsforward.sms_forward_pro

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.os.Build
import android.os.IBinder
import android.util.Log
import androidx.core.app.NotificationCompat

class SmsForwardService : Service() {

    companion object {
        const val TAG = "SmsForwardService"
        const val CHANNEL_ID = "sms_forward_service"
        const val NOTIFICATION_ID = 1001
        const val PREF_SERVICE_RUNNING = "service_running"
    }

    override fun onCreate() {
        super.onCreate()
        createNotificationChannel()
        startForeground(NOTIFICATION_ID, createNotification(0, 0, 0))
        Log.d(TAG, "Foreground service created")
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        when (intent?.action) {
            SmsReceiver.ACTION_SMS_RECEIVED -> {
                val sender = intent.getStringExtra(SmsReceiver.EXTRA_SENDER) ?: "Unknown"
                val body = intent.getStringExtra(SmsReceiver.EXTRA_BODY) ?: ""
                val simSlot = intent.getStringExtra(SmsReceiver.EXTRA_SIM_SLOT) ?: "Default"
                val timestamp = intent.getLongExtra(SmsReceiver.EXTRA_TIMESTAMP, System.currentTimeMillis())

                Log.d(TAG, "Processing SMS from $sender")
                updateNotification()
            }
            Intent.ACTION_BOOT_COMPLETED -> {
                Log.d(TAG, "Service restarted after boot")
                updateNotification()
            }
            "UPDATE_NOTIFICATION" -> {
                val received = intent.getIntExtra("received", 0)
                val forwarded = intent.getIntExtra("forwarded", 0)
                val pending = intent.getIntExtra("pending", 0)
                updateNotification(received, forwarded, pending)
            }
        }

        return START_STICKY
    }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onDestroy() {
        saveServiceRunningState(false)
        Log.d(TAG, "Foreground service destroyed")
        super.onDestroy()
    }

    private fun createNotificationChannel() {
        val channel = NotificationChannel(
            CHANNEL_ID,
            "SMS Forward Service",
            NotificationManager.IMPORTANCE_LOW
        ).apply {
            description = "Foreground service notification for SMS Forward Pro"
            setShowBadge(false)
        }
        val manager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        manager.createNotificationChannel(channel)
    }

    private fun createNotification(
        received: Int,
        forwarded: Int,
        pending: Int
    ): Notification {
        val tapIntent = Intent(this, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_CLEAR_TOP
        }
        val pendingIntent = PendingIntent.getActivity(
            this, 0, tapIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )

        return NotificationCompat.Builder(this, CHANNEL_ID)
            .setContentTitle("SMS Forward Pro")
            .setContentText("Received $received · Forwarded $forwarded · Queue $pending")
            .setSmallIcon(android.R.drawable.ic_dialog_email)
            .setOngoing(true)
            .setContentIntent(pendingIntent)
            .setSilent(true)
            .build()
    }

    private fun updateNotification(received: Int = 0, forwarded: Int = 0, pending: Int = 0) {
        val manager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        manager.notify(NOTIFICATION_ID, createNotification(received, forwarded, pending))
    }

    private fun saveServiceRunningState(running: Boolean) {
        getSharedPreferences("sms_forward_prefs", Context.MODE_PRIVATE)
            .edit()
            .putBoolean(PREF_SERVICE_RUNNING, running)
            .apply()
    }
}
