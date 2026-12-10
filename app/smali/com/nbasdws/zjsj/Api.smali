.class public final Lcom/nbasdws/zjsj/Api;
.super Ljava/lang/Object;
.source "Api.java"


# static fields
.field private static final BASE62:Ljava/lang/String; = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"

.field private static final LOCK:Ljava/lang/Object;

.field private static final REQUIRED:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final SEQ:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static final SESSIONS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final TOOL_DESCRIPTIONS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final TOOL_SCHEMAS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private static lastStamp:J


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 19
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/nbasdws/zjsj/Api;->LOCK:Ljava/lang/Object;

    .line 21
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/nbasdws/zjsj/Api;->SEQ:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 22
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/nbasdws/zjsj/Api;->SESSIONS:Ljava/util/Map;

    .line 92
    invoke-static {}, Lcom/nbasdws/zjsj/Api;->buildToolDescriptions()Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/nbasdws/zjsj/Api;->TOOL_DESCRIPTIONS:Ljava/util/Map;

    .line 94
    invoke-static {}, Lcom/nbasdws/zjsj/Api;->buildToolSchemas()Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/nbasdws/zjsj/Api;->TOOL_SCHEMAS:Ljava/util/Map;

    .line 179
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "read"

    const-string v2, "shell"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 180
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/nbasdws/zjsj/Api;->REQUIRED:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static aggregateChatJson(Ljava/lang/String;I)Ljava/lang/String;
    .registers 32

    const-string v0, "reasoning"

    const-string v1, "gw-"

    .line 239
    :try_start_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 240
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 241
    new-instance v4, Ljava/util/TreeMap;

    invoke-direct {v4}, Ljava/util/TreeMap;-><init>()V

    .line 242
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v5, "\n"

    move-object/from16 v6, p0

    .line 246
    invoke-virtual {v6, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 247
    array-length v6, v5
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_31} :catch_41a

    const/4 v7, 0x0

    const-string v9, ""

    move-object v10, v7

    move-object v12, v9

    const/4 v11, 0x0

    :goto_37
    const-string v13, "message"

    const-string v14, "index"

    const-string v15, "choices"

    const-string v8, "model"

    move-object/from16 p1, v10

    const-string v10, "function"

    move-object/from16 v16, v7

    const-string v7, "type"

    move-object/from16 v17, v13

    const-string v13, "tool_calls"

    move-object/from16 v18, v10

    const-string v10, "finish_reason"

    move-object/from16 v19, v7

    const-string v7, "usage"

    move-object/from16 v20, v4

    const-string v4, "reasoning_content"

    move-object/from16 v21, v14

    const-string v14, "content"

    move-object/from16 v22, v13

    const-string v13, "name"

    move-object/from16 v23, v13

    const-string v13, "arguments"

    move-object/from16 v24, v13

    const-string v13, "id"

    if-ge v11, v6, :cond_2de

    :try_start_69
    aget-object v25, v5, v11

    move-object/from16 v26, v5

    .line 248
    invoke-virtual/range {v25 .. v25}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    move/from16 v25, v6

    const-string v6, "data:"

    .line 249
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_81

    :cond_7b
    :goto_7b
    move-object/from16 v22, v0

    move-object/from16 v7, v20

    goto/16 :goto_2cf

    :cond_81
    const/4 v6, 0x5

    .line 250
    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 251
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_7b

    const-string v6, "[DONE]"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_96
    .catch Ljava/lang/Exception; {:try_start_69 .. :try_end_96} :catch_41a

    if-eqz v6, :cond_99

    goto :goto_7b

    .line 253
    :cond_99
    :try_start_99
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 254
    invoke-virtual {v6, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5
    :try_end_a2
    .catch Ljava/lang/Exception; {:try_start_99 .. :try_end_a2} :catch_2c4

    if-eqz v5, :cond_b3

    :try_start_a4
    invoke-virtual {v6, v13, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_a8
    .catch Ljava/lang/Exception; {:try_start_a4 .. :try_end_a8} :catch_a9

    goto :goto_b3

    :catch_a9
    move-object/from16 v10, p1

    move-object/from16 v22, v0

    :goto_ad
    move-object/from16 v27, v16

    :goto_af
    move-object/from16 v7, v20

    goto/16 :goto_2cc

    .line 255
    :cond_b3
    :goto_b3
    :try_start_b3
    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5
    :try_end_b7
    .catch Ljava/lang/Exception; {:try_start_b3 .. :try_end_b7} :catch_2bf

    if-eqz v5, :cond_be

    :try_start_b9
    invoke-virtual {v6, v8, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_bd
    .catch Ljava/lang/Exception; {:try_start_b9 .. :try_end_bd} :catch_a9

    move-object v12, v5

    .line 256
    :cond_be
    :try_start_be
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5
    :try_end_c2
    .catch Ljava/lang/Exception; {:try_start_be .. :try_end_c2} :catch_2b8

    if-eqz v5, :cond_cf

    :try_start_c4
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_cf

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5
    :try_end_ce
    .catch Ljava/lang/Exception; {:try_start_c4 .. :try_end_ce} :catch_a9

    goto :goto_d1

    :cond_cf
    move-object/from16 v5, p1

    .line 257
    :goto_d1
    :try_start_d1
    invoke-virtual {v6, v15}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    if-eqz v6, :cond_2a0

    .line 258
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-lez v7, :cond_2a0

    const/4 v7, 0x0

    .line 259
    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 260
    invoke-virtual {v6, v10}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 261
    instance-of v8, v7, Ljava/lang/String;
    :try_end_e8
    .catch Ljava/lang/Exception; {:try_start_d1 .. :try_end_e8} :catch_2b1

    if-eqz v8, :cond_f1

    :try_start_ea
    check-cast v7, Ljava/lang/String;
    :try_end_ec
    .catch Ljava/lang/Exception; {:try_start_ea .. :try_end_ec} :catch_ed

    goto :goto_f3

    :catch_ed
    move-object/from16 v22, v0

    move-object v10, v5

    goto :goto_ad

    :cond_f1
    move-object/from16 v7, v16

    :goto_f3
    :try_start_f3
    const-string v8, "delta"

    .line 262
    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v8, :cond_234

    .line 264
    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v10
    :try_end_ff
    .catch Ljava/lang/Exception; {:try_start_f3 .. :try_end_ff} :catch_291

    if-nez v10, :cond_10f

    :try_start_101
    invoke-virtual {v8, v4, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_108
    .catch Ljava/lang/Exception; {:try_start_101 .. :try_end_108} :catch_109

    goto :goto_10f

    :catch_109
    move-object/from16 v22, v0

    move-object v10, v5

    move-object/from16 v27, v7

    goto :goto_af

    .line 265
    :cond_10f
    :goto_10f
    :try_start_10f
    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v10
    :try_end_113
    .catch Ljava/lang/Exception; {:try_start_10f .. :try_end_113} :catch_291

    if-nez v10, :cond_11c

    :try_start_115
    invoke-virtual {v8, v0, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_11c
    .catch Ljava/lang/Exception; {:try_start_115 .. :try_end_11c} :catch_109

    .line 266
    :cond_11c
    :try_start_11c
    invoke-virtual {v8, v14}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v10
    :try_end_120
    .catch Ljava/lang/Exception; {:try_start_11c .. :try_end_120} :catch_291

    if-nez v10, :cond_129

    :try_start_122
    invoke-virtual {v8, v14, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_129
    .catch Ljava/lang/Exception; {:try_start_122 .. :try_end_129} :catch_109

    :cond_129
    move-object/from16 v10, v22

    .line 267
    :try_start_12b
    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8
    :try_end_12f
    .catch Ljava/lang/Exception; {:try_start_12b .. :try_end_12f} :catch_291

    move-object/from16 v22, v0

    if-eqz v8, :cond_229

    const/4 v15, 0x0

    .line 269
    :goto_134
    :try_start_134
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v15, v0, :cond_229

    .line 270
    invoke-virtual {v8, v15}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_13e
    .catch Ljava/lang/Exception; {:try_start_134 .. :try_end_13e} :catch_293

    if-nez v0, :cond_156

    move-object/from16 p1, v5

    move-object/from16 v27, v7

    move-object/from16 v16, v19

    move-object/from16 v7, v20

    move-object/from16 v19, v21

    move-object/from16 v21, v1

    move-object/from16 v20, v8

    move-object/from16 v8, v24

    move-object/from16 v24, v18

    move-object/from16 v18, v12

    goto/16 :goto_204

    :cond_156
    move-object/from16 p1, v5

    move-object/from16 v5, v21

    move-object/from16 v21, v1

    const/4 v1, 0x0

    .line 272
    :try_start_15d
    invoke-virtual {v0, v5, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v16

    .line 273
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1
    :try_end_165
    .catch Ljava/lang/Exception; {:try_start_15d .. :try_end_165} :catch_21f

    move-object/from16 v27, v7

    move-object/from16 v7, v20

    :try_start_169
    invoke-interface {v7, v1}, Ljava/util/SortedMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;
    :try_end_16f
    .catch Ljava/lang/Exception; {:try_start_169 .. :try_end_16f} :catch_21c

    if-nez v1, :cond_180

    .line 274
    :try_start_171
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v20, v8

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8, v1}, Ljava/util/SortedMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_17f
    .catch Ljava/lang/Exception; {:try_start_171 .. :try_end_17f} :catch_225

    goto :goto_182

    :cond_180
    move-object/from16 v20, v8

    .line 275
    :goto_182
    :try_start_182
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8
    :try_end_186
    .catch Ljava/lang/Exception; {:try_start_182 .. :try_end_186} :catch_21c

    if-eqz v8, :cond_195

    :try_start_188
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_195

    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v13, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_195
    .catch Ljava/lang/Exception; {:try_start_188 .. :try_end_195} :catch_225

    :cond_195
    move-object/from16 v8, v19

    .line 276
    :try_start_197
    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v16
    :try_end_19b
    .catch Ljava/lang/Exception; {:try_start_197 .. :try_end_19b} :catch_21c

    move-object/from16 v19, v5

    move-object/from16 v5, v18

    move-object/from16 v18, v12

    if-nez v16, :cond_1aa

    :try_start_1a3
    invoke-virtual {v0, v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v8, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 277
    :cond_1aa
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_1fe

    move-object/from16 v12, v23

    .line 279
    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_1c8

    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v16

    if-nez v16, :cond_1c8

    move-object/from16 v16, v8

    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v12, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1ca

    :cond_1c8
    move-object/from16 v16, v8

    :goto_1ca
    move-object/from16 v8, v24

    .line 280
    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v23

    if-eqz v23, :cond_1f9

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v23

    if-nez v23, :cond_1f9

    move-object/from16 v23, v12

    .line 281
    invoke-virtual {v1, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    move-object/from16 v24, v5

    .line 282
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_204

    :cond_1f9
    move-object/from16 v24, v5

    move-object/from16 v23, v12

    goto :goto_204

    :cond_1fe
    move-object/from16 v16, v8

    move-object/from16 v8, v24

    move-object/from16 v24, v5

    :goto_204
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v5, p1

    move-object/from16 v12, v18

    move-object/from16 v1, v21

    move-object/from16 v18, v24

    move-object/from16 v24, v8

    move-object/from16 v21, v19

    move-object/from16 v8, v20

    move-object/from16 v20, v7

    move-object/from16 v19, v16

    move-object/from16 v7, v27

    goto/16 :goto_134

    :catch_21c
    move-object/from16 v18, v12

    goto :goto_225

    :catch_21f
    move-object/from16 v27, v7

    move-object/from16 v18, v12

    move-object/from16 v7, v20

    :catch_225
    :goto_225
    move-object/from16 v10, p1

    goto/16 :goto_28e

    :cond_229
    move-object/from16 v21, v1

    move-object/from16 p1, v5

    move-object/from16 v27, v7

    move-object/from16 v18, v12

    move-object/from16 v7, v20

    goto :goto_242

    :cond_234
    move-object/from16 v21, v1

    move-object/from16 p1, v5

    move-object/from16 v27, v7

    move-object/from16 v18, v12

    move-object/from16 v7, v20

    move-object/from16 v10, v22

    move-object/from16 v22, v0

    :goto_242
    move-object/from16 v0, v17

    .line 288
    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_287

    .line 290
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_257

    invoke-virtual {v0, v4, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 291
    :cond_257
    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_264

    invoke-virtual {v0, v14, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 292
    :cond_264
    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_287

    .line 293
    invoke-interface {v7}, Ljava/util/SortedMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_287

    const/4 v1, 0x0

    .line 294
    :goto_271
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v1, v4, :cond_287

    .line 295
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_284

    .line 296
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v7, v5, v4}, Ljava/util/SortedMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_284
    .catch Ljava/lang/Exception; {:try_start_1a3 .. :try_end_284} :catch_28a

    :cond_284
    add-int/lit8 v1, v1, 0x1

    goto :goto_271

    :cond_287
    move-object/from16 v16, v27

    goto :goto_2aa

    :catch_28a
    move-object/from16 v10, p1

    move-object/from16 v12, v18

    :goto_28e
    move-object/from16 v1, v21

    goto :goto_2cc

    :catch_291
    move-object/from16 v22, v0

    :catch_293
    move-object/from16 v21, v1

    move-object/from16 p1, v5

    move-object/from16 v27, v7

    move-object/from16 v18, v12

    move-object/from16 v7, v20

    move-object/from16 v10, p1

    goto :goto_2cc

    :cond_2a0
    move-object/from16 v22, v0

    move-object/from16 v21, v1

    move-object/from16 p1, v5

    move-object/from16 v18, v12

    move-object/from16 v7, v20

    :goto_2aa
    move-object/from16 v10, p1

    move-object/from16 v12, v18

    move-object/from16 v1, v21

    goto :goto_2d1

    :catch_2b1
    move-object/from16 v22, v0

    move-object/from16 v21, v1

    move-object/from16 p1, v5

    goto :goto_2bc

    :catch_2b8
    move-object/from16 v22, v0

    move-object/from16 v21, v1

    :goto_2bc
    move-object/from16 v18, v12

    goto :goto_2c6

    :catch_2bf
    move-object/from16 v22, v0

    move-object/from16 v21, v1

    goto :goto_2c6

    :catch_2c4
    move-object/from16 v22, v0

    :goto_2c6
    move-object/from16 v7, v20

    move-object/from16 v10, p1

    move-object/from16 v27, v16

    :goto_2cc
    move-object/from16 v16, v27

    goto :goto_2d1

    :goto_2cf
    move-object/from16 v10, p1

    :goto_2d1
    add-int/lit8 v11, v11, 0x1

    move-object v4, v7

    move-object/from16 v7, v16

    move-object/from16 v0, v22

    move/from16 v6, v25

    move-object/from16 v5, v26

    goto/16 :goto_37

    :cond_2de
    move-object/from16 v5, v19

    move-object/from16 v19, v21

    move-object/from16 v6, v22

    move-object/from16 v11, v23

    move-object/from16 v28, v17

    move-object/from16 v17, v7

    move-object/from16 v7, v20

    move-object/from16 v20, v28

    move-object/from16 v29, v18

    move-object/from16 v18, v15

    move-object/from16 v15, v24

    move-object/from16 v24, v29

    .line 303
    :try_start_2f6
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 304
    invoke-virtual {v0, v13, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "object"

    move-object/from16 v21, v10

    const-string v10, "chat.completion"

    .line 305
    invoke-virtual {v0, v1, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "created"

    .line 306
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v22

    const-wide/16 v25, 0x3e8

    move-object v10, v5

    move-object/from16 v27, v6

    div-long v5, v22, v25

    invoke-virtual {v0, v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 307
    invoke-virtual {v0, v8, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 308
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "role"

    const-string v6, "assistant"

    .line 309
    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 310
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_331

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_333

    :cond_331
    sget-object v2, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :goto_333
    invoke-virtual {v1, v14, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 311
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_343

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 312
    :cond_343
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 313
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v4, v19

    const/4 v5, 0x0

    .line 314
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 315
    invoke-interface {v7}, Ljava/util/SortedMap;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3ea

    .line 316
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 317
    invoke-interface {v7}, Ljava/util/SortedMap;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_366
    :goto_366
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3d1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 318
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/json/JSONObject;

    .line 319
    invoke-virtual {v7, v11, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 320
    invoke-virtual {v7, v15, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/nbasdws/zjsj/Api;->repairJsonArgs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 321
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v14

    if-eqz v14, :cond_366

    if-nez v12, :cond_38d

    goto :goto_366

    .line 322
    :cond_38d
    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 p0, v5

    .line 323
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v19, v9

    const-string v9, "call_"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v13, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v14, v13, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v5, v24

    .line 324
    invoke-virtual {v14, v10, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 325
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 326
    invoke-virtual {v6, v11, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 327
    invoke-virtual {v6, v15, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 328
    invoke-virtual {v14, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 329
    invoke-virtual {v4, v14}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-object/from16 v24, v5

    move-object/from16 v9, v19

    move-object/from16 v5, p0

    goto :goto_366

    .line 331
    :cond_3d1
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-lez v5, :cond_3e2

    move-object/from16 v5, v27

    .line 332
    invoke-virtual {v1, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v4, v21

    .line 333
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_3f6

    :cond_3e2
    move-object/from16 v4, v21

    const-string v5, "length"

    .line 335
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_3f6

    :cond_3ea
    move-object/from16 v4, v21

    if-nez v16, :cond_3f1

    const-string v7, "stop"

    goto :goto_3f3

    :cond_3f1
    move-object/from16 v7, v16

    .line 338
    :goto_3f3
    invoke-virtual {v3, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :goto_3f6
    move-object/from16 v4, v20

    .line 340
    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 341
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-object/from16 v1, v18

    .line 342
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p1, :cond_40a

    move-object/from16 v10, p1

    :goto_407
    move-object/from16 v1, v17

    goto :goto_412

    .line 343
    :cond_40a
    new-instance v10, Lorg/json/JSONObject;

    const-string v1, "{\"prompt_tokens\":0,\"completion_tokens\":0,\"total_tokens\":0}"

    invoke-direct {v10, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    goto :goto_407

    :goto_412
    invoke-virtual {v0, v1, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 344
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_419
    .catch Ljava/lang/Exception; {:try_start_2f6 .. :try_end_419} :catch_41a

    return-object v0

    :catch_41a
    move-exception v0

    .line 346
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "{\"error\":{\"message\":"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static base62From([B)Ljava/lang/String;
    .registers 6

    .line 28
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 29
    array-length v1, p0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_1b

    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    rem-int/lit8 v3, v3, 0x3e

    const-string v4, "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"

    invoke-virtual {v4, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 30
    :cond_1b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static buildToolDescriptions()Ljava/util/Map;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 97
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "read"

    const-string v2, "Read the contents of a file or directory. Supports text files, images, and PDFs. Images and PDFs are presented directly to the model. Each text line is prefixed by its 1-based line number as <line>: <content>. The prefix is for reference and is not part of the file content. Directory entries are returned one per line. Use offset and limit to read large files or directories in sections."

    .line 98
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "shell"

    const-string v2, "Execute a shell command and return its output. Commands run on Linux using bash. Quote file paths containing spaces or special characters. Prefer dedicated tools over shell commands when possible. When output is large, the full result is saved to a file and a truncated preview is returned. Rely on automatic truncation unless filtering the output is more useful. Commands accept an optional timeout (default 120000 ms; 0 disables), an optional working directory (default is the current working directory), and an optional background flag. Run the command in the background and return immediately (useful for dev servers and long-running builds). You do not need to use \'&\' at the end of the command when using this parameter. You will be notified when it completes. DO NOT poll for completion."

    .line 103
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private static buildToolSchemas()Ljava/util/Map;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    const-string v0, "command"

    const-string v1, "additionalProperties"

    const-string v2, "required"

    const-string v3, "properties"

    const-string v4, "object"

    const-string v5, "path"

    const-string v6, "minimum"

    const-string v7, "integer"

    const-string v8, "string"

    const-string v9, "description"

    const-string v10, "type"

    .line 116
    new-instance v11, Ljava/util/HashMap;

    invoke-direct {v11}, Ljava/util/HashMap;-><init>()V

    .line 119
    :try_start_1b
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    .line 120
    invoke-virtual {v12, v10, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v13, "File or directory to read"

    .line 121
    invoke-virtual {v12, v9, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 122
    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V

    .line 123
    invoke-virtual {v13, v10, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 v14, 0x0

    .line 124
    invoke-virtual {v13, v6, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v15, "The line or directory entry to start reading from (1-based)"

    .line 125
    invoke-virtual {v13, v9, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 126
    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    .line 127
    invoke-virtual {v15, v10, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 128
    invoke-virtual {v15, v6, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v14, "The maximum number of lines or directory entries to read (defaults to and capped at 2000)"

    .line 129
    invoke-virtual {v15, v9, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 131
    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14}, Lorg/json/JSONObject;-><init>()V

    .line 132
    invoke-virtual {v14, v5, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v12, "offset"

    .line 133
    invoke-virtual {v14, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v12, "limit"

    .line 134
    invoke-virtual {v14, v12, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 135
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    .line 136
    invoke-virtual {v12, v10, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 137
    invoke-virtual {v12, v3, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 138
    new-instance v13, Lorg/json/JSONArray;

    invoke-direct {v13}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v13, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v5

    invoke-virtual {v12, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 v5, 0x0

    .line 139
    invoke-virtual {v12, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v5, "read"

    .line 140
    invoke-interface {v11, v5, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 143
    invoke-virtual {v5, v10, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v12, "Shell command string to execute"

    .line 144
    invoke-virtual {v5, v9, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 145
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    .line 146
    invoke-virtual {v12, v10, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v8, "Working directory to execute the command in. Defaults to the current working directory. When possible, avoid changing directories in the command and set the working directory here instead."

    .line 147
    invoke-virtual {v12, v9, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 150
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 151
    invoke-virtual {v8, v10, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 v7, 0x0

    .line 152
    invoke-virtual {v8, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v6, "Timeout in milliseconds. Set to 0 to disable the timeout. Defaults to 120000 for foreground commands. Background commands have no timeout by default."

    .line 153
    invoke-virtual {v8, v9, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 155
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "boolean"

    .line 156
    invoke-virtual {v6, v10, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "Run the command in the background and return immediately (useful for dev servers and long-running builds). You do not need to use \'&\' at the end of the command when using this parameter. You will be notified when it completes. DO NOT poll for completion."

    .line 157
    invoke-virtual {v6, v9, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 161
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 162
    invoke-virtual {v7, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "workdir"

    .line 163
    invoke-virtual {v7, v5, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "timeout"

    .line 164
    invoke-virtual {v7, v5, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "background"

    .line 165
    invoke-virtual {v7, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 166
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 167
    invoke-virtual {v5, v10, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 168
    invoke-virtual {v5, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 169
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v3, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v5, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 v0, 0x0

    .line 170
    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v0, "shell"

    .line 171
    invoke-interface {v11, v0, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_ec
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_ec} :catch_ed

    return-object v11

    :catch_ed
    move-exception v0

    .line 173
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static detectUpstreamError(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    const-string v0, "error"

    const/4 v1, 0x0

    if-nez p0, :cond_6

    return-object v1

    :cond_6
    const-string v2, "\n"

    .line 356
    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    const/4 v3, 0x0

    :goto_e
    if-ge v3, v2, :cond_6f

    aget-object v4, p0, v3

    .line 357
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const-string v5, "data:"

    .line 358
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1f

    goto :goto_6c

    :cond_1f
    const/4 v5, 0x5

    .line 359
    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 360
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_6c

    const-string v5, "[DONE]"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_37

    goto :goto_6c

    .line 362
    :cond_37
    :try_start_37
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v4, "type"

    const-string v6, ""

    .line 364
    invoke-virtual {v5, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4f

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    goto :goto_61

    .line 365
    :cond_4f
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_60

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_60

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    goto :goto_61

    :cond_60
    move-object v4, v1

    :goto_61
    if-eqz v4, :cond_6c

    const-string v5, "message"

    const-string v6, "upstream error"

    .line 366
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_6b
    .catchall {:try_start_37 .. :try_end_6b} :catchall_6c

    return-object p0

    :catchall_6c
    :cond_6c
    :goto_6c
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    :cond_6f
    return-object v1
.end method

.method public static fingerprintTools()Lorg/json/JSONArray;
    .registers 9

    const-string v0, "function"

    .line 73
    :try_start_2
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "read"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "shell"

    const/4 v6, 0x1

    aput-object v4, v3, v6

    :goto_14
    if-ge v5, v2, :cond_4b

    .line 75
    aget-object v4, v3, v5

    .line 76
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "name"

    .line 77
    invoke-virtual {v6, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "description"

    .line 78
    sget-object v8, Lcom/nbasdws/zjsj/Api;->TOOL_DESCRIPTIONS:Ljava/util/Map;

    invoke-interface {v8, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "parameters"

    .line 79
    sget-object v8, Lcom/nbasdws/zjsj/Api;->TOOL_SCHEMAS:Ljava/util/Map;

    invoke-interface {v8, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v6, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 80
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "type"

    .line 81
    invoke-virtual {v4, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 82
    invoke-virtual {v4, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 83
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_48} :catch_4c

    add-int/lit8 v5, v5, 0x1

    goto :goto_14

    :cond_4b
    return-object v1

    :catch_4c
    move-exception v0

    .line 87
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static fingerprintToolsJson()Lorg/json/JSONArray;
    .registers 1

    .line 233
    invoke-static {}, Lcom/nbasdws/zjsj/Api;->fingerprintTools()Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method

.method private static hexOf(J)Ljava/lang/String;
    .registers 8

    .line 34
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_6
    const/4 v2, 0x6

    if-ge v1, v2, :cond_2b

    const-wide/16 v2, 0x8

    int-to-long v4, v1

    mul-long/2addr v4, v2

    const-wide/16 v2, 0x28

    sub-long/2addr v2, v4

    long-to-int v2, v2

    ushr-long v2, p0, v2

    const-wide/16 v4, 0xff

    and-long/2addr v2, v4

    long-to-int v2, v2

    .line 38
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%02x"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 40
    :cond_2b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static mergeFingerprintTools(Lorg/json/JSONArray;)Lorg/json/JSONArray;
    .registers 10

    const-string v0, "function"

    .line 202
    :try_start_2
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 203
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    const/4 v3, 0x0

    if-eqz p0, :cond_41

    move v4, v3

    .line 205
    :goto_10
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_41

    .line 206
    invoke-virtual {p0, v4}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v5

    .line 207
    instance-of v6, v5, Lorg/json/JSONObject;

    if-nez v6, :cond_1f

    goto :goto_3e

    .line 208
    :cond_1f
    check-cast v5, Lorg/json/JSONObject;

    .line 209
    invoke-static {v5}, Lcom/nbasdws/zjsj/Api;->toolNameOf(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v6

    .line 210
    sget-object v7, Lcom/nbasdws/zjsj/Api;->REQUIRED:Ljava/util/Set;

    invoke-interface {v7, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_31

    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_3e

    .line 211
    :cond_31
    invoke-interface {v2, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_38

    goto :goto_3e

    .line 212
    :cond_38
    invoke-interface {v2, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 213
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :goto_3e
    add-int/lit8 v4, v4, 0x1

    goto :goto_10

    :cond_41
    const/4 p0, 0x2

    new-array v4, p0, [Ljava/lang/String;

    const-string v5, "read"

    aput-object v5, v4, v3

    const-string v5, "shell"

    const/4 v6, 0x1

    aput-object v5, v4, v6

    :goto_4d
    if-ge v3, p0, :cond_8d

    .line 217
    aget-object v5, v4, v3

    .line 218
    invoke-interface {v2, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_58

    goto :goto_8a

    .line 219
    :cond_58
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "name"

    .line 220
    invoke-virtual {v6, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "description"

    .line 221
    sget-object v8, Lcom/nbasdws/zjsj/Api;->TOOL_DESCRIPTIONS:Ljava/util/Map;

    invoke-interface {v8, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "parameters"

    .line 222
    sget-object v8, Lcom/nbasdws/zjsj/Api;->TOOL_SCHEMAS:Ljava/util/Map;

    invoke-interface {v8, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v6, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 223
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "type"

    invoke-virtual {v5, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v5, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_8a
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_8a} :catch_8e

    :goto_8a
    add-int/lit8 v3, v3, 0x1

    goto :goto_4d

    :cond_8d
    return-object v1

    .line 227
    :catch_8e
    invoke-static {}, Lcom/nbasdws/zjsj/Api;->fingerprintTools()Lorg/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method static repairJsonArgs(Ljava/lang/String;)Ljava/lang/String;
    .registers 13

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 378
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 379
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_11

    const-string p0, "{}"

    return-object p0

    .line 380
    :cond_11
    :try_start_11
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_16
    .catchall {:try_start_11 .. :try_end_16} :catchall_17

    return-object p0

    :catchall_17
    :goto_17
    const-string v1, "\\"

    .line 381
    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2b

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_17

    .line 382
    :cond_2b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 384
    new-instance v4, Ljava/util/ArrayDeque;

    invoke-direct {v4}, Ljava/util/ArrayDeque;-><init>()V

    move v5, v3

    move v6, v5

    move v7, v6

    .line 385
    :goto_38
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v8

    const/16 v9, 0x22

    if-ge v5, v8, :cond_93

    .line 386
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v8

    .line 387
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eqz v6, :cond_57

    if-eqz v7, :cond_4d

    move v7, v3

    goto :goto_90

    :cond_4d
    const/16 v10, 0x5c

    if-ne v8, v10, :cond_53

    move v7, v2

    goto :goto_90

    :cond_53
    if-ne v8, v9, :cond_90

    move v6, v3

    goto :goto_90

    :cond_57
    if-ne v8, v9, :cond_5b

    move v6, v2

    goto :goto_90

    :cond_5b
    const/16 v9, 0x7b

    const/16 v10, 0x7d

    if-ne v8, v9, :cond_69

    .line 394
    invoke-static {v10}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    goto :goto_90

    :cond_69
    const/16 v9, 0x5b

    const/16 v11, 0x5d

    if-ne v8, v9, :cond_77

    .line 395
    invoke-static {v11}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    goto :goto_90

    :cond_77
    if-eq v8, v10, :cond_7b

    if-ne v8, v11, :cond_90

    .line 397
    :cond_7b
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_90

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Character;

    invoke-virtual {v9}, Ljava/lang/Character;->charValue()C

    move-result v9

    if-ne v9, v8, :cond_90

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    :cond_90
    :goto_90
    add-int/lit8 v5, v5, 0x1

    goto :goto_38

    :cond_93
    if-eqz v6, :cond_98

    .line 401
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 402
    :cond_98
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, ",\\s*\"[^\"]*\"\\s*:?$"

    const-string v5, ""

    .line 403
    invoke-virtual {p0, v1, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_a4
    const-string v1, ","

    .line 404
    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b6

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_a4

    .line 405
    :cond_b6
    :goto_b6
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_d2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_b6

    :cond_d2
    const-string v1, ":"

    .line 406
    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_ed

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "null"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 407
    :cond_ed
    :try_start_ed
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_f2
    .catchall {:try_start_ed .. :try_end_f2} :catchall_f3

    return-object p0

    :catchall_f3
    return-object v0
.end method

.method public static sessionId(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    const-string v0, "ses_"

    .line 49
    sget-object v1, Lcom/nbasdws/zjsj/Api;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    if-eqz p0, :cond_17

    .line 50
    :try_start_7
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_12

    goto :goto_17

    :cond_12
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    goto :goto_19

    :cond_17
    :goto_17
    const-string p0, "global"

    .line 51
    :goto_19
    sget-object v2, Lcom/nbasdws/zjsj/Api;->SESSIONS:Ljava/util/Map;

    invoke-interface {v2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_2d

    const-string v4, "^ses_[0-9a-f]{12}[0-9A-Za-z]{14}$"

    .line 52
    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2d

    .line 53
    monitor-exit v1

    return-object v3

    .line 55
    :cond_2d
    invoke-static {}, Lcom/nbasdws/zjsj/Api;->stamp()J

    move-result-wide v3

    .line 56
    sget-wide v5, Lcom/nbasdws/zjsj/Api;->lastStamp:J

    cmp-long v5, v3, v5

    if-eqz v5, :cond_3f

    sput-wide v3, Lcom/nbasdws/zjsj/Api;->lastStamp:J

    sget-object v5, Lcom/nbasdws/zjsj/Api;->SEQ:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 57
    :cond_3f
    sget-object v5, Lcom/nbasdws/zjsj/Api;->SEQ:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v5

    const-wide/16 v6, 0x1000

    mul-long/2addr v3, v6

    int-to-long v5, v5

    add-long/2addr v3, v5

    not-long v3, v3

    const/16 v5, 0xe

    new-array v5, v5, [B

    .line 60
    new-instance v6, Ljava/security/SecureRandom;

    invoke-direct {v6}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v6, v5}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 61
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3, v4}, Lcom/nbasdws/zjsj/Api;->hexOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v5}, Lcom/nbasdws/zjsj/Api;->base62From([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 62
    invoke-interface {v2, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    monitor-exit v1

    return-object v0

    :catchall_75
    move-exception p0

    .line 64
    monitor-exit v1
    :try_end_77
    .catchall {:try_start_7 .. :try_end_77} :catchall_75

    throw p0
.end method

.method private static stamp()J
    .registers 2

    .line 44
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method private static toolNameOf(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 5

    const-string v0, ""

    :try_start_2
    const-string v1, "function"

    .line 185
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 186
    instance-of v2, v1, Lorg/json/JSONObject;
    :try_end_a
    .catchall {:try_start_2 .. :try_end_a} :catchall_28

    const-string v3, "name"

    if-eqz v2, :cond_1f

    .line 187
    :try_start_e
    check-cast v1, Lorg/json/JSONObject;

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 188
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1f

    return-object v1

    .line 190
    :cond_1f
    invoke-virtual {p0, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_27
    .catchall {:try_start_e .. :try_end_27} :catchall_28

    return-object p0

    :catchall_28
    return-object v0
.end method
