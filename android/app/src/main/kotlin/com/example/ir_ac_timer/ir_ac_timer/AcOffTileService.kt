package com.example.ir_ac_timer.ir_ac_timer

import android.annotation.TargetApi
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.service.quicksettings.Tile
import android.service.quicksettings.TileService
import android.widget.Toast

/**
 * Quick Settings tile: one tap from the notification shade sends the
 * selected profile's OFF signal (3× burst), same as the widget button.
 * TileService exists from API 24; on older devices the manifest entry is
 * simply ignored.
 */
@TargetApi(Build.VERSION_CODES.N)
class AcOffTileService : TileService() {

    override fun onStartListening() {
        super.onStartListening()
        qsTile?.apply {
            state = Tile.STATE_INACTIVE
            label = AppConstants.localizedContext(this@AcOffTileService).getString(R.string.tile_label)
            updateTile()
        }
    }

    override fun onClick() {
        super.onClick()
        val tile = qsTile
        tile?.apply { state = Tile.STATE_ACTIVE; updateTile() }

        // The burst blocks for ~1.2s; keep it off the main thread.
        Thread {
            val result = QuickTransmit.sendSelectedProfile(applicationContext, "manual_tile")
            Handler(Looper.getMainLooper()).post {
                val msg = when (result) {
                    QuickTransmit.Result.SENT -> R.string.tile_sent
                    QuickTransmit.Result.NO_IR -> R.string.widget_no_ir
                    QuickTransmit.Result.NO_PROFILE -> R.string.tile_no_profile
                    QuickTransmit.Result.FAILED -> R.string.tile_failed
                }
                val loc = AppConstants.localizedContext(applicationContext)
                Toast.makeText(applicationContext, loc.getString(msg), Toast.LENGTH_SHORT).show()
                tile?.apply { state = Tile.STATE_INACTIVE; updateTile() }
            }
        }.start()
    }
}
