package com.example.mani_plugin

import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.os.BatteryManager
import androidx.annotation.NonNull
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result

class ManiPluginPlugin : FlutterPlugin, MethodCallHandler {

    private lateinit var channel: MethodChannel
    private lateinit var context: Context

    override fun onAttachedToEngine(@NonNull flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        context = flutterPluginBinding.applicationContext
        channel = MethodChannel(flutterPluginBinding.binaryMessenger, "mani_plugin")
        channel.setMethodCallHandler(this)
    }

    override fun onMethodCall(@NonNull call: MethodCall, @NonNull result: Result) {
        when (call.method) {
            "getBatteryLevel"       -> result.success(getBatteryLevel())
            "getChargingStatus"     -> result.success(getChargingStatus())
            "getBatteryTemperature" -> result.success(getBatteryTemperature())
            "getBatteryHealth"      -> result.success(getBatteryHealth())
            "getAllBatteryInfo"      -> result.success(getAllBatteryInfo())
            else                    -> result.notImplemented()
        }
    }

    private fun getBatteryIntent(): Intent? {
        val filter = IntentFilter(Intent.ACTION_BATTERY_CHANGED)
        return context.registerReceiver(null, filter)
    }

    private fun getBatteryLevel(): Int {
        val intent = getBatteryIntent()
        val level = intent?.getIntExtra(BatteryManager.EXTRA_LEVEL, -1) ?: -1
        val scale = intent?.getIntExtra(BatteryManager.EXTRA_SCALE, -1) ?: -1
        return if (level == -1 || scale == -1) -1
        else (level * 100 / scale.toFloat()).toInt()
    }

    private fun getChargingStatus(): String {
        val intent = getBatteryIntent()
        return when (intent?.getIntExtra(BatteryManager.EXTRA_STATUS, -1)) {
            BatteryManager.BATTERY_STATUS_CHARGING     -> "charging"
            BatteryManager.BATTERY_STATUS_DISCHARGING  -> "discharging"
            BatteryManager.BATTERY_STATUS_FULL         -> "full"
            BatteryManager.BATTERY_STATUS_NOT_CHARGING -> "not_charging"
            else                                       -> "unknown"
        }
    }

    private fun getBatteryTemperature(): Double {
        val intent = getBatteryIntent()
        val temp = intent?.getIntExtra(BatteryManager.EXTRA_TEMPERATURE, 0) ?: 0
        return temp / 10.0
    }

    private fun getBatteryHealth(): String {
        val intent = getBatteryIntent()
        return when (intent?.getIntExtra(BatteryManager.EXTRA_HEALTH, -1)) {
            BatteryManager.BATTERY_HEALTH_GOOD          -> "good"
            BatteryManager.BATTERY_HEALTH_OVERHEAT      -> "overheat"
            BatteryManager.BATTERY_HEALTH_DEAD          -> "dead"
            BatteryManager.BATTERY_HEALTH_OVER_VOLTAGE  -> "over_voltage"
            BatteryManager.BATTERY_HEALTH_COLD          -> "cold"
            else                                        -> "unknown"
        }
    }

    private fun getAllBatteryInfo(): Map<String, Any?> {
        return mapOf(
            "level"          to getBatteryLevel(),
            "chargingStatus" to getChargingStatus(),
            "temperature"    to getBatteryTemperature(),
            "health"         to getBatteryHealth()
        )
    }

    override fun onDetachedFromEngine(@NonNull binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
    }
}