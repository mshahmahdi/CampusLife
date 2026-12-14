package ir.sharif.mp.campuslife

import android.Manifest
import android.app.AlarmManager
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

private const val CHANNEL_ID = "academic_reminders"
private fun alarmIntent(context: Context, id: Int, title: String = ""): PendingIntent =
    PendingIntent.getBroadcast(context, id, Intent(context, ReminderReceiver::class.java).putExtra("id", id).putExtra("title", title), PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE)

class MainActivity : FlutterActivity() {
    private var pending: Triple<Int, String, Long>? = null
    private var pendingResult: MethodChannel.Result? = null
    private fun notificationsAllowed(): Boolean = (Build.VERSION.SDK_INT < 33 || checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) == PackageManager.PERMISSION_GRANTED) && (getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager).areNotificationsEnabled()
    private fun schedule(id: Int, title: String, time: Long): Boolean {
        if (time <= System.currentTimeMillis() || !notificationsAllowed()) return false
        val alarm = getSystemService(Context.ALARM_SERVICE) as AlarmManager
        alarm.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, time, alarmIntent(this, id, title))
        return true
    }
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "campuslife/reminders").setMethodCallHandler { call, result ->
            val id = call.argument<Int>("id")
            if (id == null) { result.error("INVALID_ID", "Missing id", null); return@setMethodCallHandler }
            when (call.method) {
                "cancel" -> {
                    (getSystemService(Context.ALARM_SERVICE) as AlarmManager).cancel(alarmIntent(this, id))
                    (getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager).cancel(id)
                    result.success(null)
                }
                "schedule" -> {
                    val title = call.argument<String>("title") ?: "CampusLife"
                    val time = call.argument<Number>("time")?.toLong() ?: 0L
                    if (time <= System.currentTimeMillis()) { result.success(false); return@setMethodCallHandler }
                    if (Build.VERSION.SDK_INT >= 33 && checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED) {
                        if (pendingResult != null) { result.success(false); return@setMethodCallHandler }
                        pending = Triple(id, title, time); pendingResult = result
                        requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), 70)
                    } else { result.success(schedule(id, title, time)) }
                }
                else -> result.notImplemented()
            }
        }
    }
    override fun onRequestPermissionsResult(requestCode: Int, permissions: Array<out String>, grantResults: IntArray) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == 70) {
            val job = pending; val response = pendingResult
            pending = null; pendingResult = null
            response?.success(job != null && schedule(job.first, job.second, job.third))
        }
    }
}
class ReminderReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        if (Build.VERSION.SDK_INT >= 33 && context.checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED) return
        val manager = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        if (!manager.areNotificationsEnabled()) return
        val id = intent.getIntExtra("id", 0)
        val title = intent.getStringExtra("title") ?: "CampusLife"
        if (Build.VERSION.SDK_INT >= 26) manager.createNotificationChannel(NotificationChannel(CHANNEL_ID, "یادآوری تحصیلی", NotificationManager.IMPORTANCE_DEFAULT))
        val launch = PendingIntent.getActivity(context, id, Intent(context, MainActivity::class.java), PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE)
        val builder = if (Build.VERSION.SDK_INT >= 26) Notification.Builder(context, CHANNEL_ID) else @Suppress("DEPRECATION") Notification.Builder(context)
        manager.notify(id, builder.setSmallIcon(android.R.drawable.ic_dialog_info).setContentTitle("یادآوری CampusLife").setContentText(title).setContentIntent(launch).setAutoCancel(true).build())
    }
}
