package com.app.dajajati

import android.annotation.SuppressLint
import android.content.ComponentName
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import android.os.Bundle
import androidx.annotation.RequiresApi
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.Locale
import androidx.core.content.edit

open class MainActivity : FlutterActivity() {

    private val channel = "order_notification_channel"
    private val iconChannel = "dynamic_icon_channel"

    private val langChannel = "app_language"

    private var launchOrderId: Int? = null

    @SuppressLint("ObsoleteSdkInt")
    @RequiresApi(Build.VERSION_CODES.O)
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            channel
        ).setMethodCallHandler { call, result ->

            when (call.method) {

                "showOrderNotification" -> {
                    val title = call.argument<String>("title")!!
                    val progress = call.argument<Int>("progress")!!
                    val id = call.argument<Int>("id")!!
                    val title1 = call.argument<String>("title1")!!
                    val isPickup = call.argument<Boolean>("isPickup")!!

                    val intent =
                        Intent(this, OrderForegroundService::class.java)
                    intent.putExtra("title", title)
                    intent.putExtra("progress", progress)
                    intent.putExtra("id", id)
                    intent.putExtra("title1", title1)
                    intent.putExtra("isPickup", isPickup)



                    startForegroundService(intent)
                    result.success(null)
                }

                "updateOrderNotification" -> {
                    val id = call.argument<Int>("id") ?: 0
                    val title = call.argument<String>("title")
                    val progress = call.argument<Int>("progress")
                    val title1 = call.argument<String>("title1")
                    val isPickup = call.argument<Boolean>("isPickup")

                    val intent = Intent(this, OrderForegroundService::class.java)

                    intent.putExtra("id", id)

                    title?.let { intent.putExtra("title", it) }
                    progress?.let { intent.putExtra("progress", it) }
                    title1?.let { intent.putExtra("title1", it) }
                    isPickup?.let { intent.putExtra("isPickup", it) }

                    startForegroundService(intent)

                    result.success(null)
                }

                "cancelOrderNotification" -> {
                    val id = call.argument<Int>("id") ?: 0
                    val intent = Intent(this, OrderForegroundService::class.java)
                    intent.putExtra("cancel_id", id)
                    startService(intent) // نرسل intent لإلغاء الطلب
                    result.success(null)
                }

                "getLaunchOrderId" -> {
                    result.success(launchOrderId)
                    launchOrderId = null
                }

                else -> result.notImplemented()
            }
        }

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            iconChannel
        ).setMethodCallHandler { call, result ->

            if (call.method == "changeIcon") {

                val iconName = call.argument<String>("icon")
                val icons = call.argument<List<String>>("icons") // كل الأيقونات

                if (iconName == null || icons == null) {
                    result.error("INVALID_ARGS", "icon or icons is null", null)
                    return@setMethodCallHandler
                }

                changeAppIcon(iconName, icons)

                result.success(true)

            } else {
                result.notImplemented()
            }
        }

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            langChannel
        ).setMethodCallHandler { call, result ->

            if (call.method == "setLanguage") {
                val lang = call.arguments as String
                println("Flutter language: $lang")

                val prefs = getSharedPreferences("app_prefs", MODE_PRIVATE)
                prefs.edit { putString("lang", lang) } // store for later use

                result.success(null)
            }
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        launchOrderId = intent?.getIntExtra("order_id", -1)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)

        val orderId = intent.getIntExtra("order_id", -1)

        MethodChannel(
            flutterEngine!!.dartExecutor.binaryMessenger,
            channel
        ).invokeMethod("onNotificationTap", orderId)
    }

    fun changeAppIcon(iconName: String, icons: List<String>) {
        val pm = applicationContext.packageManager
        val packageName = applicationContext.packageName

        // 1️⃣ إعادة كل aliases + MainActivity إلى DEFAULT
        icons.forEach { name ->
            val component = ComponentName(
                packageName,
                "$packageName.$name"
            )
            pm.setComponentEnabledSetting(
                component,
                PackageManager.COMPONENT_ENABLED_STATE_DEFAULT,
                PackageManager.DONT_KILL_APP
            )

            pm.setComponentEnabledSetting(
                ComponentName(
                    packageName,
                    "$packageName.MainActivity"
                ),
                PackageManager.COMPONENT_ENABLED_STATE_DISABLED,
                PackageManager.DONT_KILL_APP
            )
        }

        // 2️⃣ تفعيل الـ icon الجديد
        val newComponent = ComponentName(
            packageName,
            "$packageName.$iconName"
        )

        pm.setComponentEnabledSetting(
            newComponent,
            PackageManager.COMPONENT_ENABLED_STATE_ENABLED,
            PackageManager.DONT_KILL_APP
        )
    }
}
