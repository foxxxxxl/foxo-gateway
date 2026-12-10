package com.nbasdws.zjsj;

import android.content.Context;
import android.net.wifi.WifiManager;
import android.util.Log;

/**
 * 网关运行期间保持 Wi-Fi 常连。
 *
 * 唤醒锁（PARTIAL_WAKE_LOCK，tag "zjsj:gw"）由 GatewayService 自己维持；
 * 这里只补一个 WIFI_MODE_FULL_HIGH_PERF 的 WifiLock，避免灭屏后 Wi-Fi 进入省电模式
 * 导致上游请求卡住。
 */
public final class KeepAwake {

    private static WifiManager.WifiLock wifi;

    private KeepAwake() {
    }

    public static void acquire(Context c) {
        try {
            if (wifi == null) {
                WifiManager wm = (WifiManager) c.getApplicationContext()
                        .getSystemService(Context.WIFI_SERVICE);
                if (wm == null) {
                    return;
                }
                wifi = wm.createWifiLock(WifiManager.WIFI_MODE_FULL_HIGH_PERF, "zjsj:wifi");
                wifi.setReferenceCounted(false);
            }
            if (!wifi.isHeld()) {
                wifi.acquire();
            }
        } catch (Throwable t) {
            Log.e("ZJSJGW", "wifi lock fail: " + Log.getStackTraceString(t));
        }
    }

    public static void release() {
        try {
            if (wifi != null && wifi.isHeld()) {
                wifi.release();
            }
        } catch (Throwable t) {
            Log.e("ZJSJGW", "wifi unlock fail: " + Log.getStackTraceString(t));
        }
    }
}
