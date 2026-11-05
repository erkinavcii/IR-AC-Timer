package com.example.ir_ac_timer.ir_ac_timer

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.widget.Toast

/**
 * Fired by the widget's "AC OFF" button: sends the selected profile's OFF
 * signal immediately (3× burst) without opening the app.
 */
class TransmitNowReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        // goAsync keeps the receiver alive while the ~1.2s burst runs off
        // the main thread.
        val pending = goAsync()
        Thread {
            try {
                val result = QuickTransmit.sendSelectedProfile(context, "manual_widget")
                if (result == QuickTransmit.Result.NO_IR) {
                    android.os.Handler(android.os.Looper.getMainLooper()).post {
                        val loc = AppConstants.localizedContext(context)
                        Toast.makeText(context, loc.getString(R.string.widget_no_ir), Toast.LENGTH_SHORT).show()
                    }
                }
            } finally {
                pending.finish()
            }
        }.start()
    }
}
