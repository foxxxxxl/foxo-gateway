package com.nbasdws.zjsj;

import android.app.AppOpsManager;
import android.app.NotificationManager;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.location.LocationManager;
import android.net.Uri;
import android.os.Build;
import android.os.PowerManager;
import android.os.Process;
import android.provider.Settings;

import java.io.File;

/**
 * 权限体检：状态查询 + 跳转系统页（对标 Eta PermissionHealthStore 的 12 项）。
 * 不含匿名内部类，避免 d8 崩溃。
 */
public final class PermApi {

    private PermApi() {
    }

    /* ---------------- 状态 ---------------- */

    public static String status(Context c) {
        StringBuffer sb = new StringBuffer();
        sb.append("{\"ok\":true");
        sb.append(",\"background\":").append(flag(battery(c)));
        sb.append(",\"overlay\":").append(flag(overlay(c)));
        sb.append(",\"app_list\":").append(flag(appList(c)));
        sb.append(",\"calendar\":").append(flag(perm(c, "android.permission.READ_CALENDAR")));
        sb.append(",\"notification_policy\":").append(flag(dnd(c)));
        sb.append(",\"location\":").append(level(location(c)));
        sb.append(",\"notification_history\":").append(flag(notifListener(c)));
        sb.append(",\"usage_access\":").append(flag(usage(c)));
        sb.append(",\"accessibility\":").append(flag(accessibility(c)));
        sb.append(",\"notifications\":").append(flag(notifications(c)));
        sb.append(",\"root\":").append(flag(root()));
        sb.append(",\"all_files\":").append(flag(allFiles(c)));
        sb.append(",\"local_network\":-1");
        sb.append("}");
        return sb.toString();
    }

    private static int flag(boolean b) {
        return b ? 1 : 0;
    }

    private static int level(int v) {
        return v;
    }

    public static boolean allFiles(Context c) {
        try {
            if (Build.VERSION.SDK_INT < 30) return true;
            return android.os.Environment.isExternalStorageManager();
        } catch (Throwable t) {
            return false;
        }
    }

    public static boolean battery(Context c) {
        try {
            if (Build.VERSION.SDK_INT < 23) return true;
            PowerManager pm = (PowerManager) c.getSystemService(Context.POWER_SERVICE);
            return pm != null && pm.isIgnoringBatteryOptimizations(c.getPackageName());
        } catch (Throwable t) {
            return false;
        }
    }

    public static boolean overlay(Context c) {
        try {
            if (Build.VERSION.SDK_INT < 23) return true;
            return Settings.canDrawOverlays(c);
        } catch (Throwable t) {
            return false;
        }
    }

    public static boolean appList(Context c) {
        try {
            return c.getPackageManager().getInstalledPackages(0).size() > 10;
        } catch (Throwable t) {
            return false;
        }
    }

    private static boolean perm(Context c, String name) {
        try {
            return c.checkSelfPermission(name) == PackageManager.PERMISSION_GRANTED;
        } catch (Throwable t) {
            return false;
        }
    }

    public static boolean dnd(Context c) {
        try {
            NotificationManager nm = (NotificationManager) c.getSystemService(Context.NOTIFICATION_SERVICE);
            return nm != null && nm.isNotificationPolicyAccessGranted();
        } catch (Throwable t) {
            return false;
        }
    }

    /** 0 未授权 / 1 可用 / 2 仅前台或定位关闭 */
    public static int location(Context c) {
        try {
            boolean fine = perm(c, "android.permission.ACCESS_FINE_LOCATION");
            boolean coarse = perm(c, "android.permission.ACCESS_COARSE_LOCATION");
            if (!fine && !coarse) return 0;
            LocationManager lm = (LocationManager) c.getSystemService(Context.LOCATION_SERVICE);
            boolean on = lm != null && lm.isProviderEnabled(LocationManager.GPS_PROVIDER);
            return on ? 1 : 2;
        } catch (Throwable t) {
            return 0;
        }
    }

    public static boolean notifListener(Context c) {
        try {
            String s = Settings.Secure.getString(c.getContentResolver(),
                    "enabled_notification_listeners");
            return s != null && s.toLowerCase().contains(c.getPackageName().toLowerCase());
        } catch (Throwable t) {
            return false;
        }
    }

    public static boolean usage(Context c) {
        try {
            if (Build.VERSION.SDK_INT < 21) return false;
            AppOpsManager aom = (AppOpsManager) c.getSystemService(Context.APP_OPS_SERVICE);
            if (aom == null) return false;
            int mode = aom.checkOpNoThrow(AppOpsManager.OPSTR_GET_USAGE_STATS,
                    Process.myUid(), c.getPackageName());
            return mode == AppOpsManager.MODE_ALLOWED;
        } catch (Throwable t) {
            return false;
        }
    }

    public static boolean accessibility(Context c) {
        try {
            if (Settings.Secure.getInt(c.getContentResolver(),
                    Settings.Secure.ACCESSIBILITY_ENABLED) != 1) return false;
            String s = Settings.Secure.getString(c.getContentResolver(),
                    Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES);
            if (s == null) return false;
            return s.toLowerCase().contains(c.getPackageName().toLowerCase());
        } catch (Throwable t) {
            return false;
        }
    }

    public static boolean notifications(Context c) {
        try {
            NotificationManager nm = (NotificationManager) c.getSystemService(Context.NOTIFICATION_SERVICE);
            if (nm == null) return false;
            if (Build.VERSION.SDK_INT >= 24) return nm.areNotificationsEnabled();
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    public static boolean root() {
        String[] p = {"/system/bin/su", "/system/xbin/su", "/sbin/su", "/su/bin/su"};
        for (int i = 0; i < p.length; i++) {
            try {
                if (new File(p[i]).exists()) return true;
            } catch (Throwable t) {
            }
        }
        return false;
    }

    /* ---------------- 跳转 ---------------- */

    public static void open(Context c, String id) {
        String s = id == null ? "" : id;
        try {
            if ("background".equals(s)) {
                go(c, new Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS));
            } else if ("overlay".equals(s)) {
                Intent i = new Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                        Uri.parse("package:" + c.getPackageName()));
                go(c, i);
            } else if ("all_files".equals(s)) {
                try {
                    Intent i = new Intent(Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION,
                            Uri.parse("package:" + c.getPackageName()));
                    go(c, i);
                } catch (Throwable t) {
                    go(c, new Intent(Settings.ACTION_MANAGE_ALL_FILES_ACCESS_PERMISSION));
                }
            } else if ("app_list".equals(s) || "calendar".equals(s) || "root".equals(s)
                    || "local_network".equals(s)) {
                goAppDetail(c);
            } else if ("notification_policy".equals(s)) {
                go(c, new Intent(Settings.ACTION_NOTIFICATION_POLICY_ACCESS_SETTINGS));
            } else if ("location".equals(s)) {
                go(c, new Intent(Settings.ACTION_LOCATION_SOURCE_SETTINGS));
            } else if ("notification_history".equals(s)) {
                go(c, new Intent(Settings.ACTION_NOTIFICATION_LISTENER_SETTINGS));
            } else if ("usage_access".equals(s)) {
                go(c, new Intent(Settings.ACTION_USAGE_ACCESS_SETTINGS));
            } else if ("accessibility".equals(s)) {
                go(c, new Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS));
            } else if ("notifications".equals(s)) {
                Intent i = new Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS);
                i.putExtra(Settings.EXTRA_APP_PACKAGE, c.getPackageName());
                go(c, i);
            } else {
                goAppDetail(c);
            }
        } catch (Throwable t) {
            try {
                goAppDetail(c);
            } catch (Throwable t2) {
            }
        }
    }

    private static void goAppDetail(Context c) {
        Intent i = new Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS,
                Uri.parse("package:" + c.getPackageName()));
        go(c, i);
    }

    private static void go(Context c, Intent i) {
        i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        c.startActivity(i);
    }
}
