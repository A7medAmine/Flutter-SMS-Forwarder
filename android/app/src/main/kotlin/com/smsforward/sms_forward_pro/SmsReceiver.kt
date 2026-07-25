package com.smsforward.sms_forward_pro

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.telephony.SmsMessage
import android.os.Bundle
import android.util.Log

class SmsReceiver : BroadcastReceiver() {

    companion object {
        const val TAG = "SmsReceiver"
        const val ACTION_SMS_RECEIVED = "com.smsforward.SMS_RECEIVED"
        const val EXTRA_SENDER = "sender"
        const val EXTRA_BODY = "body"
        const val EXTRA_SIM_SLOT = "sim_slot"
        const val EXTRA_TIMESTAMP = "timestamp"
    }

    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action != "android.provider.Telephony.SMS_RECEIVED") return

        val bundle: Bundle? = intent.extras
        val pdus = bundle?.get("pdus") as? Array<*>
            ?: return

        val messages = mutableListOf<SmsMessage>()
        for (pdu in pdus) {
            val format = bundle.getString("format")
            val message = SmsMessage.createFromPdu(pdu as ByteArray, format)
            messages.add(message)
        }

        if (messages.isEmpty()) return

        val firstMessage = messages.first()
        val sender = firstMessage.displayOriginatingAddress ?: "Unknown"
        val body = combineMessages(messages)
        val timestamp = System.currentTimeMillis()
        val simSlot = extractSimSlot(intent)

        Log.d(TAG, "SMS received from $sender: ${body.length} chars (SIM: $simSlot)")

        // Relay to foreground service for processing
        val serviceIntent = Intent(context, SmsForwardService::class.java).apply {
            action = ACTION_SMS_RECEIVED
            putExtra(EXTRA_SENDER, sender)
            putExtra(EXTRA_BODY, body)
            putExtra(EXTRA_SIM_SLOT, simSlot)
            putExtra(EXTRA_TIMESTAMP, timestamp)
        }
        context.startForegroundService(serviceIntent)

        // Also broadcast to any active Flutter method channel listeners
        val localIntent = Intent(ACTION_SMS_RECEIVED).apply {
            putExtra(EXTRA_SENDER, sender)
            putExtra(EXTRA_BODY, body)
            putExtra(EXTRA_SIM_SLOT, simSlot)
            putExtra(EXTRA_TIMESTAMP, timestamp)
        }
        context.sendBroadcast(localIntent)
    }

    private fun combineMessages(messages: List<SmsMessage>): String {
        val sb = StringBuilder()
        for (msg in messages) {
            sb.append(msg.displayMessageBody ?: "")
        }
        return sb.toString()
    }

    private fun extractSimSlot(intent: Intent): String {
        // subscription_id is available on dual-SIM devices (API 22+)
        val subId = intent.getIntExtra("subscription_id", -1)
        return when {
            subId == 0 -> "SIM 1"
            subId == 1 -> "SIM 2"
            subId >= 0 -> "SIM ${subId + 1}"
            else -> "Default"
        }
    }
}
