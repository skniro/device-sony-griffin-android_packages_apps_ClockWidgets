.class public abstract Lcom/sonymobile/clock/ClockProvider;
.super Landroid/appwidget/AppWidgetProvider;
.source "SourceFile"


# instance fields
.field private mComponentName:Landroid/content/ComponentName;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Landroid/appwidget/AppWidgetProvider;-><init>()V

    return-void
.end method

.method private getComponentName(Landroid/content/Context;)Landroid/content/ComponentName;
    .locals 2

    .line 74
    iget-object v0, p0, Lcom/sonymobile/clock/ClockProvider;->mComponentName:Landroid/content/ComponentName;

    if-nez v0, :cond_0

    .line 75
    new-instance v0, Landroid/content/ComponentName;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iput-object v0, p0, Lcom/sonymobile/clock/ClockProvider;->mComponentName:Landroid/content/ComponentName;

    .line 77
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/clock/ClockProvider;->mComponentName:Landroid/content/ComponentName;

    return-object p1
.end method

.method private static getWidgetSize(Landroid/os/Bundle;Landroid/content/Context;Z)Landroid/graphics/Point;
    .locals 1

    const/4 p1, -0x1

    if-eqz p2, :cond_0

    .line 174
    const-string p2, "appWidgetMaxWidth"

    invoke-virtual {p0, p2, p1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    .line 175
    const-string v0, "appWidgetMinHeight"

    invoke-virtual {p0, v0, p1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result p0

    goto :goto_0

    .line 178
    :cond_0
    const-string p2, "appWidgetMinWidth"

    invoke-virtual {p0, p2, p1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    .line 179
    const-string v0, "appWidgetMaxHeight"

    invoke-virtual {p0, v0, p1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 182
    :goto_0
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1, p2, p0}, Landroid/graphics/Point;-><init>(II)V

    return-object p1
.end method

.method private updateAllAppWidgets(Landroid/content/Context;)V
    .locals 2

    .line 119
    invoke-static {p1}, Lcom/sonymobile/clock/CompatUtils;->isUserUnlocked(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 120
    invoke-static {p1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    .line 122
    invoke-direct {p0, p1}, Lcom/sonymobile/clock/ClockProvider;->getComponentName(Landroid/content/Context;)Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object v1

    .line 121
    invoke-direct {p0, p1, v0, v1}, Lcom/sonymobile/clock/ClockProvider;->updateAppWidgets(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V

    :cond_0
    return-void
.end method

.method private updateAppWidgets(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
    .locals 4

    .line 128
    array-length v0, p3

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget v2, p3, v1

    .line 129
    invoke-virtual {p0, p1, p2, v2}, Lcom/sonymobile/clock/ClockProvider;->updateWidget(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;I)Landroid/widget/RemoteViews;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 132
    invoke-virtual {p2, v2, v3}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method protected adjustSizes(Landroid/content/Context;Landroid/widget/RemoteViews;ILandroid/os/Bundle;Z)V
    .locals 0

    if-eqz p4, :cond_0

    .line 154
    invoke-static {p4, p1, p5}, Lcom/sonymobile/clock/ClockProvider;->getWidgetSize(Landroid/os/Bundle;Landroid/content/Context;Z)Landroid/graphics/Point;

    move-result-object p3

    .line 155
    invoke-static {p1, p2, p3, p0, p5}, Lcom/sonymobile/clock/ClockPresenter;->adjustSizes(Landroid/content/Context;Landroid/widget/RemoteViews;Landroid/graphics/Point;Lcom/sonymobile/clock/ClockProvider;Z)V

    :cond_0
    return-void
.end method

.method protected get12HourFormat(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 186
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/sonymobile/advancedwidget/clock/R$string;->initial_hourformat_12hour:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected getAMPMFormat(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 202
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/sonymobile/advancedwidget/clock/R$string;->initial_ampmformat_12hour:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected getClockDigitSizeLand(Landroid/content/Context;)F
    .locals 1

    .line 190
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/sonymobile/advancedwidget/clock/R$dimen;->hs_clock_digits_size_land:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    return p1
.end method

.method protected getClockDigitSizePort(Landroid/content/Context;)F
    .locals 1

    .line 194
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/sonymobile/advancedwidget/clock/R$dimen;->hs_clock_digits_size:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    return p1
.end method

.method protected getDateFormat(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 198
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/sonymobile/advancedwidget/clock/R$string;->dateformat_homescreen:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected abstract getLandscapeLayout()I
.end method

.method protected abstract getLandscapeLayoutLightBg()I
.end method

.method protected getMaxAMPMLength(Landroid/content/Context;)I
    .locals 1

    .line 206
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/sonymobile/advancedwidget/clock/R$integer;->max_ampm_chars:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    return p1
.end method

.method protected getMinuteToHourFontSizeRatio(Landroid/content/Context;)F
    .locals 0

    const/high16 p1, 0x3f800000    # 1.0f

    return p1
.end method

.method protected abstract getPortraitLayout()I
.end method

.method protected abstract getPortraitLayoutLightBg()I
.end method

.method public onAppWidgetOptionsChanged(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;ILandroid/os/Bundle;)V
    .locals 0

    .line 87
    invoke-virtual {p0, p1, p2, p3}, Lcom/sonymobile/clock/ClockProvider;->updateWidget(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;I)Landroid/widget/RemoteViews;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 91
    invoke-virtual {p2, p3, p1}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    :cond_0
    return-void
.end method

.method public onDisabled(Landroid/content/Context;)V
    .locals 0

    .line 100
    invoke-super {p0, p1}, Landroid/appwidget/AppWidgetProvider;->onDisabled(Landroid/content/Context;)V

    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 51
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 52
    const-string v1, "com.sonymobile.runtimeskinning.intent.SKIN_CHANGED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 58
    invoke-virtual {p0}, Landroid/content/BroadcastReceiver;->goAsync()Landroid/content/BroadcastReceiver$PendingResult;

    return-void

    .line 62
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/appwidget/AppWidgetProvider;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V

    .line 64
    const-string p2, "android.app.action.NEXT_ALARM_CLOCK_CHANGED"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    const-string p2, "android.intent.action.DATE_CHANGED"

    .line 65
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    const-string p2, "android.intent.action.TIMEZONE_CHANGED"

    .line 66
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    const-string p2, "android.intent.action.TIME_SET"

    .line 67
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    const-string p2, "android.intent.action.LOCALE_CHANGED"

    .line 68
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    return-void

    .line 69
    :cond_2
    :goto_0
    invoke-direct {p0, p1}, Lcom/sonymobile/clock/ClockProvider;->updateAllAppWidgets(Landroid/content/Context;)V

    return-void
.end method

.method public onUpdate(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
    .locals 0

    .line 41
    invoke-direct {p0, p1, p2, p3}, Lcom/sonymobile/clock/ClockProvider;->updateAppWidgets(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V

    return-void
.end method

.method protected abstract updateWidget(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;I)Landroid/widget/RemoteViews;
.end method
