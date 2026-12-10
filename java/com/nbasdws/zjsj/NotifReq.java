package com.nbasdws.zjsj;

import android.app.Activity;

/** 在主线程里请求 POST_NOTIFICATIONS。 */
final class NotifReq implements Runnable {

    private final Activity act;

    NotifReq(Activity a) {
        act = a;
    }

    public void run() {
        try {
            act.requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, 1907);
        } catch (Throwable t) {
        }
    }
}
