package com.nbasdws.zjsj;

import java.io.File;
import java.io.FileInputStream;
import java.io.InputStreamReader;
import java.io.BufferedReader;

/** 给 WebView 用的文件访问小工具：列目录 / 读文本文件，全部返回 JSON 字符串。
 *  刻意不用匿名内部类与集合框架，保持 dex 干净（老版本 d8 对内部类会崩）。 */
public final class FileApi {

    private FileApi() {
    }

    private static String esc(String s) {
        if (s == null) return "";
        StringBuffer b = new StringBuffer(s.length() + 16);
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c == '"') b.append("\\\"");
            else if (c == '\\') b.append("\\\\");
            else if (c == '\n') b.append("\\n");
            else if (c == '\r') b.append("\\r");
            else if (c == '\t') b.append("\\t");
            else if (c < 0x20 || c == 0x7f) b.append(' ');
            else b.append(c);
        }
        return b.toString();
    }

    /** 目录优先、名字不区分大小写的简单插入排序 */
    private static File[] sortFiles(File[] in) {
        File[] a = new File[in.length];
        for (int i = 0; i < in.length; i++) a[i] = in[i];
        for (int i = 1; i < a.length; i++) {
            File key = a[i];
            int j = i - 1;
            while (j >= 0 && before(key, a[j])) {
                a[j + 1] = a[j];
                j--;
            }
            a[j + 1] = key;
        }
        return a;
    }

    private static boolean before(File x, File y) {
        boolean dx = x.isDirectory(), dy = y.isDirectory();
        if (dx != dy) return dx;
        return x.getName().compareToIgnoreCase(y.getName()) < 0;
    }

    /** {"ok":true,"path":"/sdcard","count":12,"total":40,"dirs":3,"entries":[{"n":"a.txt","d":false,"s":123},...]} */
    public static String listDir(String path) {
        try {
            String p = (path == null || path.length() == 0) ? "/sdcard" : path.trim();
            File d = new File(p);
            if (!d.exists()) return "{\"ok\":false,\"err\":\"不存在\"}";
            if (!d.isDirectory()) {
                File pf = d.getParentFile();
                if (pf == null) return "{\"ok\":false,\"err\":\"不是目录\"}";
                d = pf;
            }
            File[] raw = d.listFiles();
            if (raw == null) return "{\"ok\":false,\"err\":\"无权限或不可读\"}";
            File[] arr = sortFiles(raw);
            int dirs = 0;
            for (int i = 0; i < arr.length; i++) if (arr[i].isDirectory()) dirs++;
            StringBuffer items = new StringBuffer(4096);
            int n = 0;
            for (int i = 0; i < arr.length; i++) {
                File f = arr[i];
                if (n >= 300) break;
                if (n > 0) items.append(',');
                items.append("{\"n\":\"").append(esc(f.getName())).append("\",\"d\":")
                        .append(f.isDirectory()).append(",\"s\":").append(f.length()).append('}');
                n++;
            }
            return "{\"ok\":true,\"path\":\"" + esc(d.getAbsolutePath()) + "\",\"count\":" + n
                    + ",\"total\":" + arr.length + ",\"dirs\":" + dirs + ",\"entries\":[" + items + "]}";
        } catch (Throwable t) {
            return "{\"ok\":false,\"err\":\"" + esc(String.valueOf(t.getMessage())) + "\"}";
        }
    }

    /** {"ok":true,"name":"a.txt","size":123,"text":"..."} 超过 256KB 或疑似二进制时 ok:false */
    public static String readFile(String path) {
        try {
            if (path == null) return "{\"ok\":false,\"err\":\"路径为空\"}";
            File f = new File(path.trim());
            if (!f.exists()) return "{\"ok\":false,\"err\":\"不存在\"}";
            if (f.isDirectory()) return listDir(path);
            long len = f.length();
            if (len > 262144L) return "{\"ok\":false,\"err\":\"文件过大\",\"size\":" + len + "}";
            BufferedReader r = new BufferedReader(new InputStreamReader(new FileInputStream(f), "UTF-8"));
            StringBuffer sb = new StringBuffer((int) Math.min(len + 16, 262144));
            char[] buf = new char[4096];
            int k;
            int bad = 0;
            while ((k = r.read(buf)) > 0) {
                for (int i = 0; i < k; i++) {
                    char c = buf[i];
                    if (c == '\u0000' || (c < 0x09) || (c > 0x0d && c < 0x20)) bad++;
                }
                sb.append(buf, 0, k);
            }
            r.close();
            if (bad > 8) return "{\"ok\":false,\"err\":\"看起来是二进制文件\",\"size\":" + len + "}";
            return "{\"ok\":true,\"name\":\"" + esc(f.getName()) + "\",\"size\":" + len
                    + ",\"text\":\"" + esc(sb.toString()) + "\"}";
        } catch (Throwable t) {
            return "{\"ok\":false,\"err\":\"" + esc(String.valueOf(t.getMessage())) + "\"}";
        }
    }
}
