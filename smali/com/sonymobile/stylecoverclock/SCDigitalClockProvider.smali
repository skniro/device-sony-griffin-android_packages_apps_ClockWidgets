.class public abstract Lcom/sonymobile/stylecoverclock/SCDigitalClockProvider;
.super Lcom/sonymobile/clock/ClockProvider;
.source "SourceFile"


# static fields
.field private static final TAG:Ljava/lang/String; = "SCDigitalClockProvider"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/sonymobile/clock/ClockProvider;-><init>()V

    return-void
.end method


# virtual methods
.method protected getClockDigitSizeLand(Landroid/content/Context;)F
    .locals 1

    .line 55
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/sonymobile/advancedwidget/clock/R$dimen;->sc_clock_digits_size:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    return p1
.end method

.method protected getClockDigitSizePort(Landroid/content/Context;)F
    .locals 1

    .line 59
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/sonymobile/advancedwidget/clock/R$dimen;->sc_clock_digits_size:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    return p1
.end method

.method protected updateWidget(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;I)Landroid/widget/RemoteViews;
    .locals 6

    .line 26
    invoke-virtual {p2, p3}, Landroid/appwidget/AppWidgetManager;->getAppWidgetOptions(I)Landroid/os/Bundle;

    move-result-object v4

    .line 27
    invoke-virtual {p2, p3}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 29
    new-instance v2, Landroid/widget/RemoteViews;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    .line 30
    invoke-virtual {p0}, Lcom/sonymobile/clock/ClockProvider;->getPortraitLayout()I

    move-result v0

    invoke-direct {v2, p2, v0}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 35
    invoke-static {p1, v2, p0}, Lcom/sonymobile/clock/ClockPresenter;->updateClockDateView(Landroid/content/Context;Landroid/widget/RemoteViews;Lcom/sonymobile/clock/ClockProvider;)V

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v3, p3

    .line 36
    invoke-virtual/range {v0 .. v5}, Lcom/sonymobile/clock/ClockProvider;->adjustSizes(Landroid/content/Context;Landroid/widget/RemoteViews;ILandroid/os/Bundle;Z)V

    move-object p1, v2

    .line 39
    new-instance v2, Landroid/widget/RemoteViews;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    .line 40
    invoke-virtual {p0}, Lcom/sonymobile/clock/ClockProvider;->getLandscapeLayout()I

    move-result p3

    invoke-direct {v2, p2, p3}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 41
    invoke-static {v1, v2, p0}, Lcom/sonymobile/clock/ClockPresenter;->updateClockDateView(Landroid/content/Context;Landroid/widget/RemoteViews;Lcom/sonymobile/clock/ClockProvider;)V

    const/4 v5, 0x1

    .line 42
    invoke-virtual/range {v0 .. v5}, Lcom/sonymobile/clock/ClockProvider;->adjustSizes(Landroid/content/Context;Landroid/widget/RemoteViews;ILandroid/os/Bundle;Z)V

    .line 44
    new-instance p2, Landroid/widget/RemoteViews;

    invoke-direct {p2, v2, p1}, Landroid/widget/RemoteViews;-><init>(Landroid/widget/RemoteViews;Landroid/widget/RemoteViews;)V

    return-object p2

    :cond_0
    move v3, p3

    .line 46
    sget-object p1, Lcom/sonymobile/stylecoverclock/SCDigitalClockProvider;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Couldn\'t retrieve AppWidgetProviderInfo for widget with id "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ". Request to AppWidgetManager returned null. Check if widget is bound to provider."

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1
.end method
