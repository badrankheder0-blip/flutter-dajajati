package com.app.dajajati

import android.app.*
import android.content.Context
import android.content.Intent
import android.os.Build
import android.os.IBinder
import androidx.core.app.NotificationCompat
import android.widget.RemoteViews
import java.util.Locale

data class OrderData(
    val id: Int,
    val title: String?,      // nullable
    val title1: String?,     // nullable
    val progress: Int?,      // nullable
    val isPickup: Boolean?   // nullable
)

class OrderForegroundService : Service() {

    companion object {
        const val CHANNEL_ID = "order_channel"
        val activeOrders = mutableMapOf<Int, OrderData>()
    }

    override fun onCreate() {
        super.onCreate()
        createNotificationChannel()
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        // 1️⃣ Immediate minimal notification
        if (activeOrders.isEmpty()) {
            val intent = Intent(this, MainActivity::class.java)
            val pendingIntent = PendingIntent.getActivity(
                this, 0, intent, PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
            )

            val dummyNotification = NotificationCompat.Builder(this, CHANNEL_ID)
                .setContentTitle("Orders")
                .setContentText("Tracking orders...")
                .setSmallIcon(R.drawable.ic_notification)
                .setContentIntent(pendingIntent)
                .build()
            startForeground(1, dummyNotification)
        }

        // 2️⃣ Then process the intent safely
        intent?.let {
            val cancelId = it.getIntExtra("cancel_id", -1)
            if (cancelId != -1) {
                cancelOrder(cancelId)
                return START_STICKY
            }

            val id = it.getIntExtra(
                "id",
                0
            ) // usually id should stay non-null, but can be nullable if needed
            val title: String? = it.getStringExtra("title")
            val title1: String? = it.getStringExtra("title1")
            val progress: Int? =
                if (it.hasExtra("progress")) it.getIntExtra("progress", 0) else null
            val isPickup: Boolean? =
                if (it.hasExtra("isPickup")) it.getBooleanExtra("isPickup", false) else null

            val updatedOrder = activeOrders[id]?.copy(
                title = title ?: activeOrders[id]?.title,
                title1 = title1 ?: activeOrders[id]?.title1,
                progress = progress ?: activeOrders[id]?.progress,
                isPickup = isPickup ?: activeOrders[id]?.isPickup
            ) ?: OrderData(id, title, title1, progress ?: 0, isPickup ?: false)

            activeOrders[id] = updatedOrder
            updateNotification(id, updatedOrder)
        }

        return START_STICKY
    }

    private fun buildNotification(id: Int, order: OrderData): Notification {
        val remoteViews = RemoteViews(packageName, R.layout.order_notification)
        remoteViews.setTextViewText(R.id.title, order.title)
        remoteViews.setTextViewText(R.id.title1, order.title1)
        remoteViews.setImageViewResource(
            R.id.icon3,
            if (order.isPickup!!) R.drawable.ic_pickup else R.drawable.ic_driver
        )

        val activeColor = android.graphics.Color.parseColor("#FF6347")
        val inactiveColor = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            resources.getColor(R.color.divider_color, null) // API 23+
        } else {
            @Suppress("DEPRECATION")
            resources.getColor(R.color.divider_color)      // older APIs
        }

        val step = when {
            order.progress!! <= 25 -> 1
            order.progress <= 50 -> 2
            order.progress <= 75 -> 3
            else -> 4
        }

        val contextWithLocale = getLocalizedContext()

        if (step == 1)
            remoteViews.setTextViewText(
                R.id.title2,
                contextWithLocale.resources.getString(R.string.order_pending_cashier)
            )
        else if (step == 2)
            remoteViews.setTextViewText(
                R.id.title2,
                contextWithLocale.resources.getString(R.string.order_approved)
            )
        else if (step == 3)
            if (order.isPickup)
                remoteViews.setTextViewText(
                    R.id.title2,
                    contextWithLocale.resources.getString(R.string.ready_to_pickUp)
                )
            else remoteViews.setTextViewText(
                R.id.title2,
                contextWithLocale.resources.getString(R.string.order_out_for_delivery)
            )
        else remoteViews.setTextViewText(
            R.id.title2,
            contextWithLocale.resources.getString(R.string.order_delivered)
        )





        remoteViews.setInt(
            R.id.icon1,
            "setColorFilter",
            activeColor
        )
        remoteViews.setInt(
            R.id.icon1,
            "setBackgroundResource",
            R.drawable.circle_bg_active
        )
        remoteViews.setInt(
            R.id.icon2,
            "setColorFilter",
            if (step >= 2) activeColor else inactiveColor
        )
        remoteViews.setInt(
            R.id.icon2,
            "setBackgroundResource",
            if (step >= 2)
                R.drawable.circle_bg_active
            else
                R.drawable.circle_bg_inactive
        )
        remoteViews.setInt(
            R.id.icon3,
            "setColorFilter",
            if (step >= 3) activeColor else inactiveColor
        )
        remoteViews.setInt(
            R.id.icon3,
            "setBackgroundResource",
            if (step >= 3)
                R.drawable.circle_bg_active
            else
                R.drawable.circle_bg_inactive
        )
        remoteViews.setInt(
            R.id.icon4,
            "setColorFilter",
            if (step >= 4) activeColor else inactiveColor
        )
        remoteViews.setInt(
            R.id.icon4,
            "setBackgroundResource",
            if (step >= 4)
                R.drawable.circle_bg_active
            else
                R.drawable.circle_bg_inactive
        )
        remoteViews.setInt(
            R.id.divider1,
            "setBackgroundColor",
            if (step >= 2) activeColor else inactiveColor
        )
        remoteViews.setInt(
            R.id.divider2,
            "setBackgroundColor",
            if (step >= 3) activeColor else inactiveColor
        )
        remoteViews.setInt(
            R.id.divider3,
            "setBackgroundColor",
            if (step >= 4) activeColor else inactiveColor
        )

        val intent = Intent(this, MainActivity::class.java)
        intent.putExtra("order_id", id)
        val pendingIntent = PendingIntent.getActivity(
            this, id, intent, PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )

        return NotificationCompat.Builder(this, CHANNEL_ID)
            .setSmallIcon(R.drawable.ic_notification)
            .setCustomContentView(remoteViews)
            .setStyle(NotificationCompat.DecoratedCustomViewStyle())
            .setOngoing(true)
            .setPriority(NotificationCompat.PRIORITY_HIGH)
            .setVisibility(NotificationCompat.VISIBILITY_PUBLIC)
            .setContentIntent(pendingIntent)
            .build()
    }

    private fun updateNotification(id: Int, order: OrderData) {
        val notification = buildNotification(id, order)
        val nm = getSystemService(NotificationManager::class.java)
        nm.notify(id, notification)
    }

    fun cancelOrder(id: Int) {
        activeOrders.remove(id)
        val nm = getSystemService(NotificationManager::class.java) as NotificationManager
        nm.cancel(id)

        if (activeOrders.isEmpty()) {
            stopForeground(true)
            stopSelf()
        } else {
            // Update remaining notifications
            activeOrders.forEach { (orderId, orderData) ->
                updateNotification(orderId, orderData)
            }
        }
    }

    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                CHANNEL_ID,
                "Order Tracking",
                NotificationManager.IMPORTANCE_HIGH
            )
            val nm = getSystemService(NotificationManager::class.java)
            nm.createNotificationChannel(channel)
        }
    }

    override fun onBind(intent: Intent?): IBinder? = null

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