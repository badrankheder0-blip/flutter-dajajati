package com.app.dajajati

import android.annotation.SuppressLint
import com.google.firebase.messaging.FirebaseMessagingService
import com.google.firebase.messaging.RemoteMessage
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import org.json.JSONObject
import java.util.Locale


@SuppressLint("MissingFirebaseInstanceTokenRefresh")
class MyFirebaseMessagingService : FirebaseMessagingService() {

    companion object {
        // هذه الـ iconList ثابتة لكل instances
        val iconList = listOf(
            "AppIcon",
            "AppIconAngry",
            "AppIconBroken",
            "AppIconSad",
            "AppIconFire",
        )
    }

    override fun onMessageReceived(remoteMessage: RemoteMessage) {
        super.onMessageReceived(remoteMessage)
        val contextWithLocale = getLocalizedContext()

        val data = remoteMessage.data

        val type = data["type"]?.lowercase()

        try {


            val data = remoteMessage.data


            if (type == "order") {
                val json = data["data"] ?: return
                val obj = JSONObject(json)

                val id = obj.getInt("id")
                val statusString = obj.getString("status").lowercase()
                val status = try {
                    OrderStatus.valueOf(statusString)
                } catch (e: IllegalArgumentException) {
                    null
                }
                val messageString = try {
                    OrderStatus.valueOf(statusString)
                } catch (e: IllegalArgumentException) {
                    null
                }

                if (status == OrderStatus.pendingfromcustomercare) {
                    return
                }

                val intent = Intent(this, OrderForegroundService::class.java)

                if (status == OrderStatus.delivered) {
                    intent.putExtra("id", id)
                    status.let {
                        intent.putExtra("progress", it.progress)
                    }
                    messageString?.let {
                        intent.putExtra("title2", contextWithLocale.resources.getString(it.message))
                    }
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                        startForegroundService(intent)
                    } else {
                        startService(intent)
                    }
                    // cancel notification
                    android.os.Handler(android.os.Looper.getMainLooper()).postDelayed({
                        val cancelIntent = Intent(this, OrderForegroundService::class.java)
                        cancelIntent.putExtra("cancel_id", id)
                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                            startForegroundService(cancelIntent)
                        } else {
                            startService(cancelIntent)
                        }
                    }, 6000)
                } else {
                    intent.putExtra("id", id)
                    status?.let {
                        intent.putExtra("progress", it.progress)
                    }
                    messageString?.let {
                        intent.putExtra("title2", contextWithLocale.resources.getString(it.message))
                    }
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                        startForegroundService(intent)
                    } else {
                        startService(intent)
                    }
                }


            }

            if (type == "app_icon") {
                val json = data["data"] ?: return
                val obj = JSONObject(json)
                // example for icon change
                val iconName = obj.getString("name")
                if (iconName != null) {
                    changeAppIcon(iconName)
                }
            }

        } catch (e: Exception) {
            println("error: $e")
        }
    }

    private fun changeAppIcon(iconName: String) {
        if (iconName.isEmpty()) return

        val pm = applicationContext.packageManager
        val packageName = applicationContext.packageName
        // 1️⃣ إعادة كل aliases + MainActivity إلى DEFAULT
        iconList.forEach { name ->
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

    fun getLocalizedContext(): Context {
        val prefs = getSharedPreferences("app_prefs", MODE_PRIVATE)
        val lang = prefs.getString("lang", "en") ?: "en"

        val locale = Locale.Builder().setLanguage(lang).build()
        Locale.setDefault(locale)

        val config = resources.configuration
        config.setLocale(locale)

        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
            createConfigurationContext(config)
        } else {
            @Suppress("DEPRECATION")
            resources.updateConfiguration(config, resources.displayMetrics)
            this
        }
    }
}

enum class OrderStatus(val progress: Int, val message: Int) {
    pendingfromcashier(50, R.string.order_approved),
    pendingfromcustomercare(25, R.string.order_pending_customer_care),
    rejected(0, R.string.order_rejected),
    approved(50, R.string.order_approved),
    inkitchen(50, R.string.order_in_kitchen),
    outfordelivery(75, R.string.order_out_for_delivery),
    delivered(100, R.string.order_delivered),
    readytopickup(75, R.string.ready_to_pickUp)
}