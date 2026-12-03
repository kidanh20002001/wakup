package com.example.telewake;

import android.os.PowerManager;
import android.service.notification.NotificationListenerService;
import android.service.notification.StatusBarNotification;

public class WakeService extends NotificationListenerService {
    @Override
    @SuppressWarnings("deprecation")
    public void onNotificationPosted(StatusBarNotification sbn) {
        String app = sbn.getPackageName();
        // Chỉ kiểm tra tên ứng dụng, không đọc nội dung thông báo
        if (!app.equals("org.telegram.messenger")
                && !app.equals("org.telegram.messenger.web")
                && !app.equals("org.thunderdog.challegram")) return;
        if (sbn.isOngoing()) return;

        PowerManager pm = (PowerManager) getSystemService(POWER_SERVICE);
        if (pm.isInteractive()) return;
        PowerManager.WakeLock lock = pm.newWakeLock(
            PowerManager.SCREEN_BRIGHT_WAKE_LOCK | PowerManager.ACQUIRE_CAUSES_WAKEUP,
            "telewake:screen");
        lock.acquire(5000);
    }
}
