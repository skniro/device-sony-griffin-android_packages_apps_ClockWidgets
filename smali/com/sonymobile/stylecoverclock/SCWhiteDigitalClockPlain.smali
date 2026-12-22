.class public Lcom/sonymobile/stylecoverclock/SCWhiteDigitalClockPlain;
.super Lcom/sonymobile/stylecoverclock/SCDigitalClockProvider;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Lcom/sonymobile/stylecoverclock/SCDigitalClockProvider;-><init>()V

    return-void
.end method


# virtual methods
.method protected get12HourFormat(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 35
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/sonymobile/advancedwidget/clock/R$string;->plain_initial_hourformat_12hour:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected getLandscapeLayout()I
    .locals 1

    .line 15
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$layout;->stylecover_clock_plain:I

    return v0
.end method

.method protected getPortraitLayout()I
    .locals 1

    .line 25
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$layout;->stylecover_clock_plain:I

    return v0
.end method
