package com.nbasdws.zjsj;

import android.util.Log;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 中樂FOXO自动模型：按用户设定的顺序逐个尝试候选上游，失败自动换下一个。
 * 候选来自页面下发的路由条目 entry[6] 里的 cands 数组（JS 已解析好 url/key/model），
 * 顺序就是用户在「选模型」页里排好的轮询顺序；只有正在失败冷却中的候选会被暂时挪到队尾。
 */
public final class AutoRoute {

    /** 旧调用 id，保留兼容旧客户端 */
    public static final String ID = "foxo-auto";
    /** 现在对外暴露的模型 id 就是中文名本身 */
    public static final String ID_CN = "中樂FOXO自动模型";
    /** 轮询模式：order=顺序轮询（默认），speed=测速轮询 */
    private static String MODE = "order";
    private static final String TAG = "FOXOAuto";

    /** 每个候选的当前评分（毫秒，越小越快；失败会被罚分） */
    private static final Map<String, long[]> SCORE = new HashMap<String, long[]>();

    /** 首轮经验值（越小越先试）：kilo ~1.0s 可用，pollinations ~3.4s，openrouter ~2.6s，blockrun 当前 400 */
    private static final Map<String, Long> SEED = new HashMap<String, Long>();

    static {
        // 首次排序用的经验值；实测 blockrun 的 nemotron-3.5-lightning 目前直接 400，故排后面
        SEED.put("nvidia/nemotron-3.5-lightning:free", 5000L);
        SEED.put("openai-fast", 3400L);
        SEED.put("openrouter/free", 2600L);
        SEED.put("kilo-auto/free", 1900L);
    }

    /** 失败冷却：到期前该候选被挪到队尾；用户设定的顺序本身不变，冷却结束自动回到原位 */
    private static final String KILO_BASE = "https://api.kilo.ai/api/gateway/v1";
    private static final String POLLI_BASE = "https://text.pollinations.ai/openai";
    private static final Map<String, Long> COOL = new HashMap<String, Long>();
    private static final long COOL_MS = 120000L;

    private AutoRoute() {
    }
    public static boolean isAuto(String m) {
        if (m == null) return false;
        String t = m.trim();
        return ID_CN.equals(t) || ID.equals(t);
    }

    /** 处理 model=foxo-auto 的请求；始终返回 true 表示已处理。 */
    public static boolean handle(java.net.Socket sock, JSONObject body, OutputStream out) {
        List<String[]> cs = candidates();
        if (cs.isEmpty()) {
            err(out, 503, "没有可用的候选模型：请在网关页启用 BlockRun / Pollinations / OpenRouter / Kilo");
            return true;
        }
        if ("speed".equals(MODE)) {
            sortByScore(cs);
        } else {
            orderByUser(cs);
        }
        StringBuilder tried = new StringBuilder();
        long started = System.currentTimeMillis();
        for (int i = 0; i < cs.size(); i++) {
            String[] c = cs.get(i);
            if (i > 0) {
                tried.append(", ");
                if (System.currentTimeMillis() - started > 70000L) {
                    Log.e(TAG, "总耗时超预算，停止轮替");
                    break;
                }
            }
            tried.append(c[2]);
            Log.e(TAG, "try " + c[2] + " -> " + c[0]);
            int r = attempt(c, body, out);
            if (r != 0) {
                return true;
            }
            Log.e(TAG, "candidate failed: " + c[2]);
        }
        err(out, 502, "候选全部失败：" + tried);
        return true;
    }

    /**
     * 0 = 未向客户端写出任何字节，可以换下一个；
     * 1 = 已经成功转发（或已开始写，无法再换）。
     */
    private static int attempt(String[] c, JSONObject body, OutputStream out) {
        String base = c[0];
        String key = c[1] == null ? "" : c[1];
        String model = c[2];
        String cookie = c.length > 3 && c[3] != null ? c[3] : "";
        HttpURLConnection conn = null;
        boolean started = false;
        long t0 = System.currentTimeMillis();
        try {
            JSONObject b = new JSONObject(body.toString());
            b.put("model", model);
            String url = base.replaceAll("/+$", "") + "/chat/completions";
            conn = (HttpURLConnection) new URL(url).openConnection();
            conn.setRequestMethod("POST");
            conn.setConnectTimeout(6000);
            conn.setReadTimeout(45000);
            conn.setDoOutput(true);
            conn.setRequestProperty("Content-Type", "application/json");
            conn.setRequestProperty("Accept", "text/event-stream, application/json");
            if (key.length() > 0) conn.setRequestProperty("Authorization", "Bearer " + key);
            if (cookie.length() > 0) conn.setRequestProperty("Cookie", cookie);

            byte[] data = b.toString().getBytes("UTF-8");
            conn.setFixedLengthStreamingMode(data.length);
            OutputStream os = conn.getOutputStream();
            os.write(data);
            os.flush();
            os.close();

            int code = conn.getResponseCode();
            long ttfb = System.currentTimeMillis() - t0;
            if (code >= 400) {
                Log.e(TAG, "http " + code + " " + model + " " + ttfb + "ms");
                try {
                    drain(conn.getErrorStream());
                } catch (Throwable ignore) {
                }
                try {
                    conn.disconnect();
                } catch (Throwable ignore) {
                }
                fail(model);
                return 0;
            }

            InputStream in = conn.getInputStream();
            int b0 = in.read();
            if (b0 < 0) {
                Log.e(TAG, "empty body " + model + " " + ttfb + "ms");
                try {
                    in.close();
                } catch (Throwable ignore) {
                }
                try {
                    conn.disconnect();
                } catch (Throwable ignore) {
                }
                fail(model);
                return 0;
            }
            writeHead(out, 200, "text/event-stream");
            started = true;
            out.write(b0);
            out.flush();
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) >= 0) {
                if (n <= 0) continue;
                out.write(buf, 0, n);
                out.flush();
            }
            try {
                in.close();
            } catch (Throwable ignore) {
            }
            try {
                conn.disconnect();
            } catch (Throwable ignore) {
            }
            ok(model, ttfb);
            return 1;
        } catch (Throwable t) {
            Log.e(TAG, "attempt " + model + " -> " + t, t);
            try {
                if (conn != null) conn.disconnect();
            } catch (Throwable ignore) {
            }
            fail(model);
            return started ? 1 : 0;
        }
    }

    /** 从 ROUTES 里读候选；没有 cands 时按已知后缀兜底。 */
    private static List<String[]> candidates() {
        List<String[]> out = new ArrayList<String[]>();
        try {
            Map<String, List<String[]>> routes = CustomRoute.ROUTES;
            if (routes == null) return out;
            List<String[]> lst = routes.get(ID_CN);
            if (lst == null || lst.isEmpty()) lst = routes.get(ID);
            if (lst != null && !lst.isEmpty()) {
                for (int i = 0; i < lst.size(); i++) {
                    String[] e = lst.get(i);
                    if (e == null || e.length < 7 || e[6] == null) continue;
                    try {
                        JSONObject ej = new JSONObject(e[6]);
                        MODE = ej.optString("mode", "order");
                        JSONArray cs = ej.optJSONArray("cands");
                        if (cs == null) continue;
                        for (int j = 0; j < cs.length(); j++) {
                            JSONObject c = cs.optJSONObject(j);
                            if (c == null) continue;
                            String u = c.optString("url", "");
                            String k = c.optString("key", "");
                            String m = c.optString("model", "");
                            if (u.length() == 0 || m.length() == 0) continue;
                            out.add(new String[]{u, k, m, ""});
                        }
                    } catch (Throwable t) {
                        Log.e(TAG, "bad cands", t);
                    }
                    break;
                }
            }
            if (out.isEmpty()) {
                // 页面还没把路由推上来（或用户列表为空）时，用内置四家兜底：
                // openrouter/free、kilo-auto/free、nvidia/nemotron-3.5-lightning:free 都在 Kilo，
                // openai-fast 在 Pollinations。
                String[][] fix = {
                        {KILO_BASE, "openrouter/free"},
                        {KILO_BASE, "kilo-auto/free"},
                        {KILO_BASE, "nvidia/nemotron-3.5-lightning:free"},
                        {POLLI_BASE, "openai-fast"}
                };
                for (int i = 0; i < fix.length; i++) {
                    out.add(new String[]{fix[i][0], "", fix[i][1], ""});
                }
                Log.e(TAG, "no cands from page, use builtin 4");
            }
        } catch (Throwable t) {
            Log.e(TAG, "candidates", t);
        }
        return out;
    }

    private static long scoreOf(String model) {
        long[] v = SCORE.get(model);
        if (v != null) return v[0];
        Long s = SEED.get(model);
        return s == null ? 2000L : s.longValue();
    }

    private static void ok(String model, long ms) {
        COOL.remove(model);
        if (ms < 1) ms = 1;
        if (ms > 60000) ms = 60000;
        long[] v = SCORE.get(model);
        if (v == null) {
            SCORE.put(model, new long[]{ms, 1});
        } else {
            v[0] = (v[0] * 3 + ms) / 4;
            v[1] = 1;
        }
    }

    private static void fail(String model) {
        COOL.put(model, Long.valueOf(System.currentTimeMillis() + COOL_MS));
        long[] v = SCORE.get(model);
        if (v == null) {
            SCORE.put(model, new long[]{30000L, 0});
        } else {
            v[0] = v[0] + 15000L;
        }
    }

    /** 顺序完全听用户设置：只把正在冷却的候选挪到队尾，其余保持下发顺序。 */
    /** 测速轮询：当前最快（EWMA 首字节耗时最小）的先发 */
    private static void sortByScore(List<String[]> cs) {
        try {
            java.util.Collections.sort(cs, new java.util.Comparator<String[]>() {
                public int compare(String[] a, String[] b) {
                    long x = scoreOf(a[2]);
                    long y = scoreOf(b[2]);
                    if (x < y) return -1;
                    if (x > y) return 1;
                    return 0;
                }
            });
            StringBuilder sb = new StringBuilder("speed order:");
            for (int i = 0; i < cs.size(); i++) sb.append(' ').append(cs.get(i)[2]).append('/').append(scoreOf(cs.get(i)[2]));
            Log.e(TAG, sb.toString());
        } catch (Throwable t) {
            Log.e(TAG, "sortByScore", t);
        }
    }

    private static void orderByUser(List<String[]> cs) {
        long now = System.currentTimeMillis();
        List<String[]> hot = new ArrayList<String[]>();
        List<String[]> cold = new ArrayList<String[]>();
        for (int i = 0; i < cs.size(); i++) {
            String[] c = cs.get(i);
            Long until = COOL.get(c[2]);
            boolean cooling = until != null && until.longValue() > now;
            if (cooling) cold.add(c); else hot.add(c);
        }
        cs.clear();
        cs.addAll(hot);
        cs.addAll(cold);
        if (!cold.isEmpty()) {
            Log.e(TAG, "cooling: " + cold.size() + " 个候选上次失败，本轮排到队尾");
        }
    }

    private static void drain(InputStream in) {
        if (in == null) return;
        try {
            byte[] buf = new byte[4096];
            int guard = 0;
            while (in.read(buf) >= 0) {
                if (++guard > 64) break;
            }
            in.close();
        } catch (Throwable ignore) {
        }
    }

    private static String reason(int code) {
        if (code == 200) return "OK";
        if (code == 400) return "Bad Request";
        if (code == 401) return "Unauthorized";
        if (code == 404) return "Not Found";
        if (code == 503) return "Service Unavailable";
        if (code == 502) return "Bad Gateway";
        return "Error";
    }

    private static void writeHead(OutputStream out, int code, String type) throws Exception {
        StringBuilder sb = new StringBuilder();
        sb.append("HTTP/1.1 ").append(code).append(' ').append(reason(code)).append("\r\n");
        sb.append("Content-Type: ").append(type).append("\r\n");
        sb.append("Cache-Control: no-cache\r\n");
        sb.append("Access-Control-Allow-Origin: *\r\n");
        sb.append("Connection: close\r\n");
        sb.append("\r\n");
        out.write(sb.toString().getBytes("UTF-8"));
        out.flush();
    }

    private static void err(OutputStream out, int code, String msg) {
        try {
            JSONObject o = new JSONObject();
            JSONObject e = new JSONObject();
            e.put("message", msg);
            e.put("type", "foxo_auto");
            o.put("error", e);
            byte[] d = o.toString().getBytes("UTF-8");
            writeHead(out, code, "application/json");
            out.write(d);
            out.flush();
        } catch (Throwable t) {
            Log.e(TAG, "err", t);
        }
    }
}
