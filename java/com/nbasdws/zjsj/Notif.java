package com.nbasdws.zjsj;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.provider.Settings;

/** 常驻通知：网关状态 + 开启/关闭网关按钮。 */
public final class Notif {

    public static final int ID = 1;
    public static final String CH = "zjsj_gateway";

    private static final int ICON = 0x108007c;

    private Notif() {
    }

    private static Context ac(Context c) {
        Context x = c.getApplicationContext();
        return x == null ? c : x;
    }

    private static NotificationManager nm(Context c) {
        return (NotificationManager) ac(c).getSystemService("notification");
    }

    private static int piFlags() {
        int f = PendingIntent.FLAG_UPDATE_CURRENT;
        if (Build.VERSION.SDK_INT >= 23) {
            f |= PendingIntent.FLAG_IMMUTABLE;
        }
        return f;
    }

    private static PendingIntent svcPi(Context c, String action, int code) {
        Intent i = new Intent(ac(c), GatewayService.class);
        i.setAction(action);
        return PendingIntent.getService(ac(c), code, i, piFlags());
    }

    private static PendingIntent appPi(Context c) {
        Intent i = new Intent(ac(c), MainActivity.class);
        i.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_SINGLE_TOP);
        return PendingIntent.getActivity(ac(c), 9, i, piFlags());
    }

    /** Android 13+ 弹出系统通知授权（必须在主线程，故转 UI 线程执行）。 */
    public static void request(android.app.Activity a) {
        try {
            if (Build.VERSION.SDK_INT < 33) {
                openSettings(a);
                return;
            }
            if (allowed(a)) {
                return;
            }
            a.runOnUiThread(new NotifReq(a));
        } catch (Throwable t) {
        }
    }

    /** 通知权限是否已开启（Android 13+ 需用户授权）。 */
    public static boolean allowed(Context c) {
        try {
            NotificationManager m = nm(c);
            return m == null || m.areNotificationsEnabled();
        } catch (Throwable t) {
            return true;
        }
    }

    private static void ensureChannel(Context c) {
        if (Build.VERSION.SDK_INT < 26) {
            return;
        }
        NotificationManager m = nm(c);
        if (m == null) {
            return;
        }
        NotificationChannel ch = new NotificationChannel(CH, "本地网关", NotificationManager.IMPORTANCE_LOW);
        ch.setShowBadge(false);
        ch.setSound(null, null);
        m.createNotificationChannel(ch);
    }

    public static Notification build(Context c, boolean running) {
        ensureChannel(c);
        Notification.Builder b;
        if (Build.VERSION.SDK_INT >= 26) {
            b = new Notification.Builder(ac(c), CH);
        } else {
            b = new Notification.Builder(ac(c));
        }
        b.setSmallIcon(ICON);
        b.setOngoing(true);
        b.setOnlyAlertOnce(true);
        b.setShowWhen(false);
        if (running) {
            b.setContentTitle("FOXO 网关 · 运行中");
            b.setContentText("转发中: http://127.0.0.1:" + GatewayService.port + "/v1");
        } else {
            b.setContentTitle("FOXO 网关 · 未启动");
            b.setContentText("点「开启网关」启动本地转发");
        }
        b.setContentIntent(appPi(c));
        b.addAction(ICON, "开启网关", svcPi(c, GatewayService.ACTION_START, 1));
        b.addAction(ICON, "关闭网关", svcPi(c, GatewayService.ACTION_STOP, 2));
        return b.build();
    }

    public static void show(Context c, boolean running) {
        try {
            NotificationManager m = nm(c);
            if (m == null) {
                return;
            }
            m.notify(ID, build(c, running));
        } catch (Throwable t) {
        }
    }

    public static void hide(Context c) {
        try {
            NotificationManager m = nm(c);
            if (m != null) {
                m.cancel(ID);
            }
        } catch (Throwable t) {
        }
    }

    public static void openSettings(Context c) {
        try {
            Intent i = new Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS);
            i.putExtra(Settings.EXTRA_APP_PACKAGE, ac(c).getPackageName());
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            c.startActivity(i);
            return;
        } catch (Throwable t) {
        }
        try {
            Intent i = new Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS);
            i.setData(Uri.parse("package:" + ac(c).getPackageName()));
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            c.startActivity(i);
        } catch (Throwable t) {
        }
    }
}
