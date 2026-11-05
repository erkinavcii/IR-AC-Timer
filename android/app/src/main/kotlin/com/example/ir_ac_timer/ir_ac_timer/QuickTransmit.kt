package com.example.ir_ac_timer.ir_ac_timer

import android.content.Context
import android.hardware.ConsumerIrManager
import android.util.Log
import org.json.JSONArray

/**
 * "Send the selected profile's OFF signal right now" — shared by the
 * home-screen widget and the Quick Settings tile. Reads the profile
 * straight from prefs because neither entry point has an Activity or a
 * Flutter engine running.
 */
object QuickTransmit {
    private const val TAG = "QuickTransmit"

    enum class Result { SENT, NO_PROFILE, NO_IR, FAILED }

    /**
     * Blocking: a 3× burst takes ~1.2s, so call it off the main thread
     * where possible. Records a stat with [statMode] only on success.
     */
    fun sendSelectedProfile(context: Context, statMode: String): Result {
        val profile = selectedProfile(context) ?: return Result.NO_PROFILE
        if (!hasIrEmitter(context)) return Result.NO_IR
        val (pattern, frequency) = profile
        return if (IrTransmitter.transmitBurst(context, pattern, frequency)) {
            StatsStore.record(context, statMode)
            Result.SENT
        } else {
            Result.FAILED
        }
    }

    private fun hasIrEmitter(context: Context): Boolean {
        val ir = context.getSystemService(Context.CONSUMER_IR_SERVICE) as? ConsumerIrManager
        return ir != null && ir.hasIrEmitter()
    }

    /** (pattern, frequency) of the selected profile — or the first one — or null. */
    private fun selectedProfile(context: Context): Pair<IntArray, Int>? {
        val prefs = AppConstants.prefs(context)
        val profilesJson = prefs.getString(AppConstants.KEY_DEVICE_PROFILES, null) ?: return null
        val selectedName = prefs.getString(AppConstants.KEY_SELECTED_PROFILE, null)
        return try {
            val arr = JSONArray(profilesJson)
            if (arr.length() == 0) return null
            var chosen = arr.getJSONObject(0)
            if (selectedName != null) {
                for (i in 0 until arr.length()) {
                    val p = arr.getJSONObject(i)
                    if (p.optString("name") == selectedName) {
                        chosen = p
                        break
                    }
                }
            }
            val patternArr = chosen.optJSONArray("pattern") ?: return null
            val pattern = IntArray(patternArr.length()) { patternArr.getInt(it) }
            if (pattern.isEmpty()) return null
            pattern to chosen.optInt("frequency", AppConstants.DEFAULT_CARRIER_HZ)
        } catch (e: Exception) {
            Log.e(TAG, "Failed to read selected profile: ${e.message}")
            null
        }
    }
}
