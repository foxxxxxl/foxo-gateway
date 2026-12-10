.class public final Lcom/nbasdws/zjsj/FileApi;
.super Ljava/lang/Object;
.source "FileApi.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    return-void
.end method

.method private static before(Ljava/io/File;Ljava/io/File;)Z
    .registers 4

    .line 48
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    .line 49
    if-eq v0, v1, :cond_b

    return v0

    .line 50
    :cond_b
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    if-gez p0, :cond_1b

    const/4 p0, 0x1

    goto :goto_1c

    :cond_1b
    const/4 p0, 0x0

    :goto_1c
    return p0
.end method

.method private static esc(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 16
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 17
    :cond_5
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x10

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 18
    const/4 v1, 0x0

    :goto_11
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_60

    .line 19
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 20
    const/16 v3, 0x22

    if-ne v2, v3, :cond_25

    const-string v2, "\\\""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_5d

    .line 21
    :cond_25
    const/16 v3, 0x5c

    if-ne v2, v3, :cond_2f

    const-string v2, "\\\\"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_5d

    .line 22
    :cond_2f
    const/16 v3, 0xa

    if-ne v2, v3, :cond_39

    const-string v2, "\\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_5d

    .line 23
    :cond_39
    const/16 v3, 0xd

    if-ne v2, v3, :cond_43

    const-string v2, "\\r"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_5d

    .line 24
    :cond_43
    const/16 v3, 0x9

    if-ne v2, v3, :cond_4d

    const-string v2, "\\t"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_5d

    .line 25
    :cond_4d
    const/16 v3, 0x20

    if-lt v2, v3, :cond_5a

    const/16 v4, 0x7f

    if-ne v2, v4, :cond_56

    goto :goto_5a

    .line 26
    :cond_56
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_5d

    .line 25
    :cond_5a
    :goto_5a
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 18
    :goto_5d
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 28
    :cond_60
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static listDir(Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 56
    if-eqz p0, :cond_e

    :try_start_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_e

    :cond_9
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    goto :goto_10

    :cond_e
    :goto_e
    const-string p0, "/sdcard"

    .line 57
    :goto_10
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 58
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_1e

    const-string p0, "{\"ok\":false,\"err\":\"\u4e0d\u5b58\u5728\"}"

    return-object p0

    .line 59
    :cond_1e
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_2e

    .line 60
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 61
    if-nez v0, :cond_2d

    const-string p0, "{\"ok\":false,\"err\":\"\u4e0d\u662f\u76ee\u5f55\"}"

    return-object p0

    .line 62
    :cond_2d
    nop

    .line 64
    :cond_2e
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 65
    if-nez p0, :cond_37

    const-string p0, "{\"ok\":false,\"err\":\"\u65e0\u6743\u9650\u6216\u4e0d\u53ef\u8bfb\"}"

    return-object p0

    .line 66
    :cond_37
    invoke-static {p0}, Lcom/nbasdws/zjsj/FileApi;->sortFiles([Ljava/io/File;)[Ljava/io/File;

    move-result-object p0

    .line 67
    nop

    .line 68
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_3f
    array-length v4, p0

    if-ge v2, v4, :cond_4f

    aget-object v4, p0, v2

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_4c

    add-int/lit8 v3, v3, 0x1

    :cond_4c
    add-int/lit8 v2, v2, 0x1

    goto :goto_3f

    .line 69
    :cond_4f
    new-instance v2, Ljava/lang/StringBuffer;

    const/16 v4, 0x1000

    invoke-direct {v2, v4}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 70
    nop

    .line 71
    const/4 v4, 0x0

    :goto_58
    array-length v5, p0

    if-ge v1, v5, :cond_a1

    .line 72
    aget-object v5, p0, v1

    .line 73
    const/16 v6, 0x12c

    if-lt v4, v6, :cond_62

    goto :goto_a1

    .line 74
    :cond_62
    if-lez v4, :cond_69

    const/16 v6, 0x2c

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 75
    :cond_69
    const-string v6, "{\"n\":\""

    invoke-virtual {v2, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/nbasdws/zjsj/FileApi;->esc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    const-string v7, "\",\"d\":"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    .line 76
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Z)Ljava/lang/StringBuffer;

    move-result-object v6

    const-string v7, ",\"s\":"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    move-result-object v5

    const/16 v6, 0x7d

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 77
    add-int/lit8 v4, v4, 0x1

    .line 71
    add-int/lit8 v1, v1, 0x1

    goto :goto_58

    .line 79
    :cond_a1
    :goto_a1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "{\"ok\":true,\"path\":\""

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/nbasdws/zjsj/FileApi;->esc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\",\"count\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\"total\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length p0, p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ",\"dirs\":"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ",\"entries\":["

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "]}"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_eb
    .catchall {:try_start_2 .. :try_end_eb} :catchall_ec

    return-object p0

    .line 81
    :catchall_ec
    move-exception p0

    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{\"ok\":false,\"err\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/nbasdws/zjsj/FileApi;->esc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\"}"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static readFile(Ljava/lang/String;)Ljava/lang/String;
    .registers 14

    .line 89
    const-string v0, "\"}"

    if-nez p0, :cond_7

    :try_start_4
    const-string p0, "{\"ok\":false,\"err\":\"\u8def\u5f84\u4e3a\u7a7a\"}"

    return-object p0

    .line 90
    :cond_7
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 91
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_19

    const-string p0, "{\"ok\":false,\"err\":\"\u4e0d\u5b58\u5728\"}"

    return-object p0

    .line 92
    :cond_19
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_24

    invoke-static {p0}, Lcom/nbasdws/zjsj/FileApi;->listDir(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 93
    :cond_24
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2
    :try_end_28
    .catchall {:try_start_4 .. :try_end_28} :catchall_ea

    .line 94
    const-string p0, "}"

    const-wide/32 v4, 0x40000

    cmp-long v6, v2, v4

    if-lez v6, :cond_49

    :try_start_31
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "{\"ok\":false,\"err\":\"\u6587\u4ef6\u8fc7\u5927\",\"size\":"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 95
    :cond_49
    new-instance v6, Ljava/io/BufferedReader;

    new-instance v7, Ljava/io/InputStreamReader;

    new-instance v8, Ljava/io/FileInputStream;

    invoke-direct {v8, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string v9, "UTF-8"

    invoke-direct {v7, v8, v9}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v6, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 96
    new-instance v7, Ljava/lang/StringBuffer;

    const-wide/16 v8, 0x10

    add-long/2addr v8, v2

    invoke-static {v8, v9, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v5, v4

    invoke-direct {v7, v5}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 97
    const/16 v4, 0x1000

    new-array v4, v4, [C

    .line 99
    const/4 v5, 0x0

    const/4 v8, 0x0

    .line 100
    :goto_6d
    invoke-virtual {v6, v4}, Ljava/io/BufferedReader;->read([C)I

    move-result v9

    if-lez v9, :cond_8f

    .line 101
    const/4 v10, 0x0

    :goto_74
    if-ge v10, v9, :cond_8b

    .line 102
    aget-char v11, v4, v10

    .line 103
    if-eqz v11, :cond_86

    const/16 v12, 0x9

    if-lt v11, v12, :cond_86

    const/16 v12, 0xd

    if-le v11, v12, :cond_88

    const/16 v12, 0x20

    if-ge v11, v12, :cond_88

    :cond_86
    add-int/lit8 v8, v8, 0x1

    .line 101
    :cond_88
    add-int/lit8 v10, v10, 0x1

    goto :goto_74

    .line 105
    :cond_8b
    invoke-virtual {v7, v4, v5, v9}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;

    goto :goto_6d

    .line 107
    :cond_8f
    invoke-virtual {v6}, Ljava/io/BufferedReader;->close()V

    .line 108
    const/16 v4, 0x8

    if-le v8, v4, :cond_ae

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "{\"ok\":false,\"err\":\"\u770b\u8d77\u6765\u662f\u4e8c\u8fdb\u5236\u6587\u4ef6\",\"size\":"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 109
    :cond_ae
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "{\"ok\":true,\"name\":\""

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/nbasdws/zjsj/FileApi;->esc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\",\"size\":"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ",\"text\":\""

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 110
    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/nbasdws/zjsj/FileApi;->esc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_e9
    .catchall {:try_start_31 .. :try_end_e9} :catchall_ea

    .line 109
    return-object p0

    .line 111
    :catchall_ea
    move-exception p0

    .line 112
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "{\"ok\":false,\"err\":\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/nbasdws/zjsj/FileApi;->esc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static sortFiles([Ljava/io/File;)[Ljava/io/File;
    .registers 7

    .line 33
    array-length v0, p0

    new-array v1, v0, [Ljava/io/File;

    .line 34
    const/4 v2, 0x0

    :goto_4
    array-length v3, p0

    if-ge v2, v3, :cond_e

    aget-object v3, p0, v2

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 35
    :cond_e
    const/4 p0, 0x1

    :goto_f
    if-ge p0, v0, :cond_2f

    .line 36
    aget-object v2, v1, p0

    .line 37
    add-int/lit8 v3, p0, -0x1

    .line 38
    :goto_15
    if-ltz v3, :cond_28

    aget-object v4, v1, v3

    invoke-static {v2, v4}, Lcom/nbasdws/zjsj/FileApi;->before(Ljava/io/File;Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_28

    .line 39
    add-int/lit8 v4, v3, 0x1

    aget-object v5, v1, v3

    aput-object v5, v1, v4

    .line 40
    add-int/lit8 v3, v3, -0x1

    goto :goto_15

    .line 42
    :cond_28
    add-int/lit8 v3, v3, 0x1

    aput-object v2, v1, v3

    .line 35
    add-int/lit8 p0, p0, 0x1

    goto :goto_f

    .line 44
    :cond_2f
    return-object v1
.end method
