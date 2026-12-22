.class public Lcom/sonymobile/clock/HSWhiteDigitalClockThin;
.super Lcom/sonymobile/clock/HSClockProvider;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Lcom/sonymobile/clock/HSClockProvider;-><init>()V

    return-void
.end method


# virtual methods
.method protected getAMPMFormat(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 65
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/sonymobile/advancedwidget/clock/R$string;->initial_condensed_ampmformat_12hour:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected getClockDigitSizeLand(Landroid/content/Context;)F
    .locals 1

    .line 50
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/sonymobile/advancedwidget/clock/R$dimen;->hs_thin_hour_digits_size:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    return p1
.end method

.method protected getClockDigitSizePort(Landroid/content/Context;)F
    .locals 1

    .line 55
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/sonymobile/advancedwidget/clock/R$dimen;->hs_thin_hour_digits_size:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    return p1
.end method

.method protected getDateFormat(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 60
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/sonymobile/advancedwidget/clock/R$string;->vert_dateformat_homescreen:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected getLandscapeLayout()I
    .locals 1

    .line 17
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$layout;->homescreen_clock_sony_thin:I

    return v0
.end method

.method protected getLandscapeLayoutLightBg()I
    .locals 1

    .line 23
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$layout;->homescreen_clock_sony_thin_lightbg:I

    return v0
.end method

.method protected getMaxAMPMLength(Landroid/content/Context;)I
    .locals 1

    .line 70
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/sonymobile/advancedwidget/clock/R$integer;->max_vert_ampm_chars:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    return p1
.end method

.method protected getMinuteToHourFontSizeRatio(Landroid/content/Context;)F
    .locals 2

    .line 40
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/sonymobile/advancedwidget/clock/R$dimen;->hs_thin_minute_digits_size:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    .line 41
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v1, Lcom/sonymobile/advancedwidget/clock/R$dimen;->hs_thin_hour_digits_size:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    const/4 v1, 0x0

    cmpl-float v1, p1, v1

    if-nez v1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    return p1

    :cond_0
    div-float/2addr v0, p1

    return v0
.end method

.method protected getPortraitLayout()I
    .locals 1

    .line 29
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$layout;->homescreen_clock_sony_thin:I

    return v0
.end method

.method protected getPortraitLayoutLightBg()I
    .locals 1

    .line 35
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$layout;->homescreen_clock_sony_thin_lightbg:I

    return v0
.end method
