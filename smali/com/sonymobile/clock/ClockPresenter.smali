.class public abstract Lcom/sonymobile/clock/ClockPresenter;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final TAG:Ljava/lang/String; = "ClockPresenter"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static adjustSizes(Landroid/content/Context;Landroid/widget/RemoteViews;Landroid/graphics/Point;Lcom/sonymobile/clock/ClockProvider;Z)V
    .locals 10

    .line 212
    instance-of v0, p3, Lcom/sonymobile/clock/HSAnalogClock;

    .line 213
    instance-of v1, p3, Lcom/sonymobile/clock/HSWhiteDigitalClockPlain;

    .line 221
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 222
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1c

    if-le v3, v4, :cond_2

    if-eqz v1, :cond_0

    .line 224
    iget v0, p2, Landroid/graphics/Point;->x:I

    int-to-float v0, v0

    mul-float/2addr v0, v2

    float-to-int v0, v0

    iput v0, p2, Landroid/graphics/Point;->x:I

    .line 225
    iget v0, p2, Landroid/graphics/Point;->y:I

    int-to-float v0, v0

    mul-float/2addr v0, v2

    float-to-int v0, v0

    iput v0, p2, Landroid/graphics/Point;->y:I

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const v0, 0x3f6147ae    # 0.88f

    mul-float/2addr v2, v0

    .line 230
    iget v0, p2, Landroid/graphics/Point;->x:I

    int-to-float v0, v0

    mul-float/2addr v0, v2

    float-to-int v0, v0

    iput v0, p2, Landroid/graphics/Point;->x:I

    .line 231
    iget v0, p2, Landroid/graphics/Point;->y:I

    int-to-float v0, v0

    mul-float/2addr v0, v2

    float-to-int v0, v0

    iput v0, p2, Landroid/graphics/Point;->y:I

    goto :goto_0

    .line 234
    :cond_2
    iget v0, p2, Landroid/graphics/Point;->x:I

    int-to-float v0, v0

    mul-float/2addr v0, v2

    float-to-int v0, v0

    iput v0, p2, Landroid/graphics/Point;->x:I

    .line 235
    iget v0, p2, Landroid/graphics/Point;->y:I

    int-to-float v0, v0

    mul-float/2addr v0, v2

    float-to-int v0, v0

    iput v0, p2, Landroid/graphics/Point;->y:I

    .line 245
    :goto_0
    iget v0, p2, Landroid/graphics/Point;->x:I

    if-lez v0, :cond_5

    iget v0, p2, Landroid/graphics/Point;->y:I

    if-lez v0, :cond_5

    const/4 v0, 0x0

    const/4 v2, 0x1

    if-eqz v1, :cond_4

    .line 247
    invoke-virtual {p1, p0, v0}, Landroid/widget/RemoteViews;->apply(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    .line 248
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 249
    sget v1, Lcom/sonymobile/advancedwidget/clock/R$dimen;->small_widget_max_width_size:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    .line 251
    sget v3, Lcom/sonymobile/advancedwidget/clock/R$dimen;->small_widget_max_height_size:I

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    .line 253
    iget v3, p2, Landroid/graphics/Point;->x:I

    int-to-float v3, v3

    cmpl-float v1, v3, v1

    if-ltz v1, :cond_3

    iget v1, p2, Landroid/graphics/Point;->y:I

    int-to-float v1, v1

    cmpl-float v0, v1, v0

    if-ltz v0, :cond_3

    move v9, v2

    :goto_1
    move-object v3, p0

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    move v8, p4

    goto :goto_2

    :cond_3
    const/4 v0, 0x0

    move v9, v0

    goto :goto_1

    .line 254
    :goto_2
    invoke-static/range {v3 .. v9}, Lcom/sonymobile/clock/Layouter;->fitHSWDCPlainClockLayout(Landroid/content/Context;Landroid/view/View;Landroid/widget/RemoteViews;Landroid/graphics/Point;Lcom/sonymobile/clock/ClockProvider;ZZ)Z

    move-result p0

    if-nez p0, :cond_6

    .line 256
    invoke-static {v3, v5, v7, v2}, Lcom/sonymobile/clock/ClockPresenter;->updateDateForced(Landroid/content/Context;Landroid/widget/RemoteViews;Lcom/sonymobile/clock/ClockProvider;Z)V

    goto :goto_3

    :cond_4
    move-object v3, p0

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    move v8, p4

    .line 259
    invoke-virtual {v5, v3, v0}, Landroid/widget/RemoteViews;->apply(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    .line 260
    invoke-static/range {v3 .. v8}, Lcom/sonymobile/clock/Layouter;->fitClockLayout(Landroid/content/Context;Landroid/view/View;Landroid/widget/RemoteViews;Landroid/graphics/Point;Lcom/sonymobile/clock/ClockProvider;Z)Z

    move-result p0

    if-nez p0, :cond_6

    .line 262
    invoke-static {v3, v5, v7, v2}, Lcom/sonymobile/clock/ClockPresenter;->updateDateForced(Landroid/content/Context;Landroid/widget/RemoteViews;Lcom/sonymobile/clock/ClockProvider;Z)V

    goto :goto_3

    :cond_5
    move-object v3, p0

    move-object v5, p1

    move-object v7, p3

    .line 267
    :cond_6
    :goto_3
    instance-of p0, v7, Lcom/sonymobile/clock/HSWhiteDigitalClockThin;

    if-nez p0, :cond_8

    instance-of p0, v7, Lcom/sonymobile/clock/HSWhiteVerticalDigitalClock;

    if-eqz p0, :cond_7

    goto :goto_4

    .line 274
    :cond_7
    sget v4, Lcom/sonymobile/advancedwidget/clock/R$id;->clock_date:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v3, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/widget/RemoteViews;->setViewPadding(IIIII)V

    return-void

    .line 269
    :cond_8
    :goto_4
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget p1, Lcom/sonymobile/advancedwidget/clock/R$dimen;->clock_date_padding:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p0

    float-to-int p0, p0

    .line 271
    sget v4, Lcom/sonymobile/advancedwidget/clock/R$id;->clock_date:I

    move v6, p0

    move v7, p0

    move v8, p0

    move-object v3, v5

    move v5, p0

    invoke-virtual/range {v3 .. v8}, Landroid/widget/RemoteViews;->setViewPadding(IIIII)V

    return-void
.end method

.method private static getLocalDateFormat(Landroid/content/Context;Lcom/sonymobile/clock/ClockProvider;)Ljava/lang/String;
    .locals 0

    .line 191
    invoke-virtual {p1, p0}, Lcom/sonymobile/clock/ClockProvider;->getDateFormat(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 192
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    invoke-static {p1, p0}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static setPendingIntent(Landroid/content/Context;Landroid/widget/RemoteViews;)V
    .locals 4

    if-eqz p1, :cond_0

    .line 104
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 105
    const-string v1, "android.intent.category.DEFAULT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 106
    const-string v1, "android.intent.action.SHOW_ALARMS"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    .line 107
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 108
    sget v1, Lcom/sonymobile/advancedwidget/clock/R$id;->clock_date:I

    const/4 v2, 0x0

    const/high16 v3, 0xc000000

    invoke-static {p0, v2, v0, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    invoke-virtual {p1, v1, p0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 112
    sget-object p1, Lcom/sonymobile/clock/ClockPresenter;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SecurityException in PendingIntent.getActivity: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method private static update(Landroid/content/Context;Landroid/widget/RemoteViews;Lcom/sonymobile/clock/ClockProvider;)V
    .locals 1

    .line 85
    invoke-static {p0, p1, p2}, Lcom/sonymobile/clock/ClockPresenter;->updateTimeForced(Landroid/content/Context;Landroid/widget/RemoteViews;Lcom/sonymobile/clock/ClockProvider;)V

    const/4 v0, 0x0

    .line 87
    invoke-static {p0, p1, p2, v0}, Lcom/sonymobile/clock/ClockPresenter;->updateDateForced(Landroid/content/Context;Landroid/widget/RemoteViews;Lcom/sonymobile/clock/ClockProvider;Z)V

    .line 89
    invoke-static {p0, p1}, Lcom/sonymobile/clock/ClockPresenter;->updateAlarm(Landroid/content/Context;Landroid/widget/RemoteViews;)V

    .line 91
    invoke-static {p0, p1}, Lcom/sonymobile/clock/ClockPresenter;->setPendingIntent(Landroid/content/Context;Landroid/widget/RemoteViews;)V

    return-void
.end method

.method private static updateAlarm(Landroid/content/Context;Landroid/widget/RemoteViews;)V
    .locals 2

    .line 170
    invoke-static {p0}, Lcom/sonymobile/clock/AlarmUtils;->getNextAlarm(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 174
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 175
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$id;->alarm:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 176
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$id;->alarmtext:I

    invoke-virtual {p1, v0, p0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    return-void

    .line 178
    :cond_0
    sget p0, Lcom/sonymobile/advancedwidget/clock/R$id;->alarm:I

    const/16 v0, 0x8

    invoke-virtual {p1, p0, v0}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    return-void
.end method

.method public static updateClockDateView(Landroid/content/Context;Landroid/widget/RemoteViews;Lcom/sonymobile/clock/ClockProvider;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 64
    invoke-static {p0, p1, p2}, Lcom/sonymobile/clock/ClockPresenter;->update(Landroid/content/Context;Landroid/widget/RemoteViews;Lcom/sonymobile/clock/ClockProvider;)V

    :cond_0
    return-void
.end method

.method public static updateDateForced(Landroid/content/Context;Landroid/widget/RemoteViews;Lcom/sonymobile/clock/ClockProvider;Z)V
    .locals 0

    if-eqz p3, :cond_0

    .line 152
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget p2, Lcom/sonymobile/advancedwidget/clock/R$string;->initial_vert_date_format_home_screen:I

    invoke-virtual {p0, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 155
    :cond_0
    invoke-static {p0, p2}, Lcom/sonymobile/clock/ClockPresenter;->getLocalDateFormat(Landroid/content/Context;Lcom/sonymobile/clock/ClockProvider;)Ljava/lang/String;

    move-result-object p0

    .line 158
    :goto_0
    sget p2, Lcom/sonymobile/advancedwidget/clock/R$id;->date:I

    const-string p3, "setFormat12Hour"

    invoke-virtual {p1, p2, p3, p0}, Landroid/widget/RemoteViews;->setCharSequence(ILjava/lang/String;Ljava/lang/CharSequence;)V

    .line 159
    sget p2, Lcom/sonymobile/advancedwidget/clock/R$id;->date:I

    const-string p3, "setFormat24Hour"

    invoke-virtual {p1, p2, p3, p0}, Landroid/widget/RemoteViews;->setCharSequence(ILjava/lang/String;Ljava/lang/CharSequence;)V

    return-void
.end method

.method private static updateTimeForced(Landroid/content/Context;Landroid/widget/RemoteViews;Lcom/sonymobile/clock/ClockProvider;)V
    .locals 3

    .line 129
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$id;->hour:I

    .line 130
    invoke-virtual {p2, p0}, Lcom/sonymobile/clock/ClockProvider;->get12HourFormat(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 129
    const-string v2, "setFormat12Hour"

    invoke-virtual {p1, v0, v2, v1}, Landroid/widget/RemoteViews;->setCharSequence(ILjava/lang/String;Ljava/lang/CharSequence;)V

    .line 131
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$id;->minute:I

    const-string v1, "mm"

    invoke-virtual {p1, v0, v2, v1}, Landroid/widget/RemoteViews;->setCharSequence(ILjava/lang/String;Ljava/lang/CharSequence;)V

    .line 132
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$id;->ampm:I

    .line 133
    invoke-virtual {p2, p0}, Lcom/sonymobile/clock/ClockProvider;->getAMPMFormat(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 132
    invoke-virtual {p1, v0, v2, p0}, Landroid/widget/RemoteViews;->setCharSequence(ILjava/lang/String;Ljava/lang/CharSequence;)V

    return-void
.end method
