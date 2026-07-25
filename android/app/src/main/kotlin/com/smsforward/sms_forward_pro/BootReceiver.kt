package com.smsforward.sms_forward_pro

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.util.Log

class BootReceiver : BroadcastReceiver() {

    companion object {
        const val TAG = "BootReceiver"
    }

    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action == Intent.ACTION_BOOT_COMPLETED) {
            Log.d(TAG, "Device boot completed - restarting foreground service if was active")

            // The service manager will check shared preferences to see if service
            // was running before reboot and restart accordingly
            val serviceIntent = Intent(context, SmsForwardService::class.java).apply {
                action = Intent.ACTION_BOOT_COMPLETED
            }
            context.startForegroundService(serviceIntent)
        }
    }
}
