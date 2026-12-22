.class abstract Lcom/sonymobile/clock/Layouter;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private static fitAlarmLayout(Landroid/content/Context;Landroid/content/res/Resources;Landroid/view/View;Landroid/widget/RemoteViews;I)V
    .locals 11

    .line 650
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$id;->alarmtext:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 651
    sget v1, Lcom/sonymobile/advancedwidget/clock/R$id;->alarmicon:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 652
    sget v2, Lcom/sonymobile/advancedwidget/clock/R$dimen;->alarm_icon_original_height:I

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    .line 653
    invoke-virtual {v0}, Landroid/widget/TextView;->getTextSize()F

    move-result v2

    sub-float v3, v2, p1

    .line 655
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/4 v4, 0x0

    .line 656
    invoke-virtual {v1, v3, v4, v3, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 658
    invoke-virtual {p2, v4, v4}, Landroid/view/View;->measure(II)V

    .line 659
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v5, Lcom/sonymobile/advancedwidget/clock/R$dimen;->hs_min_date_font_size:I

    invoke-virtual {p0, v5}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p0

    move v7, v3

    move v3, v4

    :goto_0
    cmpl-float v5, v2, p0

    if-lez v5, :cond_0

    .line 662
    invoke-virtual {p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v5

    if-ge p4, v5, :cond_0

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v2, v3

    .line 663
    invoke-virtual {v0, v4, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 664
    invoke-virtual {p2, v4, v4}, Landroid/view/View;->measure(II)V

    sub-float v3, v2, p1

    .line 666
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v7

    .line 667
    invoke-virtual {v1, v7, v4, v7, v4}, Landroid/view/View;->setPadding(IIII)V

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    if-eqz v3, :cond_1

    .line 671
    sget p0, Lcom/sonymobile/advancedwidget/clock/R$id;->alarmtext:I

    invoke-virtual {p3, p0, v4, v2}, Landroid/widget/RemoteViews;->setTextViewTextSize(IIF)V

    .line 674
    :cond_1
    sget v6, Lcom/sonymobile/advancedwidget/clock/R$id;->alarmicon:I

    const/4 v8, 0x0

    const/4 v10, 0x0

    move v9, v7

    move-object v5, p3

    invoke-virtual/range {v5 .. v10}, Landroid/widget/RemoteViews;->setViewPadding(IIIII)V

    return-void
.end method

.method private static fitAmPmDateLayout(Landroid/content/Context;Landroid/view/View;Landroid/widget/RemoteViews;I)V
    .locals 6

    .line 703
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$id;->ampm:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 704
    sget v1, Lcom/sonymobile/advancedwidget/clock/R$id;->date:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 705
    invoke-virtual {v1}, Landroid/widget/TextView;->getTextSize()F

    move-result v2

    .line 707
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v3, Lcom/sonymobile/advancedwidget/clock/R$dimen;->hs_min_date_font_size:I

    invoke-virtual {p0, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p0

    const/4 v3, 0x0

    .line 709
    invoke-virtual {p1, v3, v3}, Landroid/view/View;->measure(II)V

    move v4, v3

    :goto_0
    cmpl-float v5, v2, p0

    if-lez v5, :cond_0

    .line 711
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v5

    if-ge p3, v5, :cond_0

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v2, v4

    .line 712
    invoke-virtual {v0, v3, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    sub-float/2addr v2, v4

    .line 713
    invoke-virtual {v1, v3, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 714
    invoke-virtual {p1, v3, v3}, Landroid/view/View;->measure(II)V

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    if-eqz v4, :cond_1

    .line 719
    sget p0, Lcom/sonymobile/advancedwidget/clock/R$id;->ampm:I

    invoke-virtual {p2, p0, v3, v2}, Landroid/widget/RemoteViews;->setTextViewTextSize(IIF)V

    .line 720
    sget p0, Lcom/sonymobile/advancedwidget/clock/R$id;->date:I

    invoke-virtual {p2, p0, v3, v2}, Landroid/widget/RemoteViews;->setTextViewTextSize(IIF)V

    :cond_1
    return-void
.end method

.method public static fitClockLayout(Landroid/content/Context;Landroid/view/View;Landroid/widget/RemoteViews;Landroid/graphics/Point;Lcom/sonymobile/clock/ClockProvider;Z)Z
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v8, p3

    move-object/from16 v3, p4

    .line 52
    sget v2, Lcom/sonymobile/advancedwidget/clock/R$id;->ampmdate:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/4 v9, 0x0

    if-nez v2, :cond_0

    .line 55
    sget v2, Lcom/sonymobile/advancedwidget/clock/R$id;->date:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move v12, v9

    :goto_0
    move-object v11, v2

    goto :goto_1

    :cond_0
    const/4 v12, 0x1

    goto :goto_0

    .line 59
    :goto_1
    sget v2, Lcom/sonymobile/advancedwidget/clock/R$id;->ampm:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Landroid/widget/TextClock;

    .line 60
    sget v2, Lcom/sonymobile/advancedwidget/clock/R$id;->alarm:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v14

    .line 61
    invoke-static {v0}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v4

    .line 63
    invoke-virtual {v3, v0}, Lcom/sonymobile/clock/ClockProvider;->get12HourFormat(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "hh"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 65
    invoke-virtual {v3, v0}, Lcom/sonymobile/clock/ClockProvider;->getMinuteToHourFontSizeRatio(Landroid/content/Context;)F

    move-result v7

    .line 67
    instance-of v15, v3, Lcom/sonymobile/clock/HSAnalogClock;

    move-object/from16 v2, p2

    if-nez v15, :cond_1

    move/from16 v6, p5

    .line 70
    invoke-static/range {v0 .. v7}, Lcom/sonymobile/clock/Layouter;->resetDigitalTimeLayout(Landroid/content/Context;Landroid/view/View;Landroid/widget/RemoteViews;Lcom/sonymobile/clock/ClockProvider;ZZZF)V

    :cond_1
    move v5, v7

    move-object v7, v3

    .line 73
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    .line 74
    iget v6, v8, Landroid/graphics/Point;->x:I

    sget v10, Lcom/sonymobile/advancedwidget/clock/R$dimen;->small_widget_max_size:I

    invoke-virtual {v3, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v10

    if-gt v6, v10, :cond_2

    const/4 v6, 0x1

    goto :goto_2

    :cond_2
    move v6, v9

    :goto_2
    if-eqz v13, :cond_3

    .line 79
    invoke-virtual {v7, v0}, Lcom/sonymobile/clock/ClockProvider;->getMaxAMPMLength(Landroid/content/Context;)I

    move-result v10

    .line 78
    invoke-static {v13, v2, v4, v10, v6}, Lcom/sonymobile/clock/Layouter;->resetAMPMLayout(Landroid/widget/TextClock;Landroid/widget/RemoteViews;ZIZ)V

    :cond_3
    const/4 v4, 0x0

    .line 82
    invoke-static {v0, v11, v2, v12, v4}, Lcom/sonymobile/clock/Layouter;->resetDateLayout(Landroid/content/Context;Landroid/view/View;Landroid/widget/RemoteViews;ZF)V

    if-eqz v12, :cond_5

    .line 84
    sget v6, Lcom/sonymobile/advancedwidget/clock/R$id;->ampmdate:I

    invoke-virtual {v2, v6, v9}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 85
    sget v6, Lcom/sonymobile/advancedwidget/clock/R$id;->ampmdate:I

    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6, v9}, Landroid/view/View;->setVisibility(I)V

    if-eqz v13, :cond_4

    .line 86
    invoke-virtual {v13}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-nez v6, :cond_4

    .line 88
    iget v6, v8, Landroid/graphics/Point;->x:I

    invoke-static {v0, v11, v2, v6}, Lcom/sonymobile/clock/Layouter;->fitAmPmDateLayout(Landroid/content/Context;Landroid/view/View;Landroid/widget/RemoteViews;I)V

    goto :goto_3

    .line 90
    :cond_4
    invoke-static/range {p0 .. p3}, Lcom/sonymobile/clock/Layouter;->fitDateLayout(Landroid/content/Context;Landroid/view/View;Landroid/widget/RemoteViews;Landroid/graphics/Point;)V

    :goto_3
    const/4 v10, 0x1

    goto :goto_4

    .line 93
    :cond_5
    sget v6, Lcom/sonymobile/advancedwidget/clock/R$id;->date:I

    iget v10, v8, Landroid/graphics/Point;->x:I

    invoke-static {v1, v6, v10}, Lcom/sonymobile/clock/Layouter;->isTextWidthOk(Landroid/view/View;II)Z

    move-result v10

    .line 96
    :goto_4
    invoke-static {v0, v14, v2, v12, v4}, Lcom/sonymobile/clock/Layouter;->resetAlarmLayout(Landroid/content/Context;Landroid/view/View;Landroid/widget/RemoteViews;ZF)V

    .line 97
    iget v4, v8, Landroid/graphics/Point;->x:I

    invoke-static {v0, v3, v14, v2, v4}, Lcom/sonymobile/clock/Layouter;->fitAlarmLayout(Landroid/content/Context;Landroid/content/res/Resources;Landroid/view/View;Landroid/widget/RemoteViews;I)V

    .line 100
    invoke-virtual {v11, v9, v9}, Landroid/view/View;->measure(II)V

    .line 101
    invoke-virtual {v14, v9, v9}, Landroid/view/View;->measure(II)V

    .line 102
    invoke-virtual {v11}, Landroid/view/View;->getMeasuredHeight()I

    move-result v13

    .line 104
    invoke-virtual {v14}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {v14}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    move/from16 v16, v0

    goto :goto_5

    :cond_6
    move/from16 v16, v9

    .line 105
    :goto_5
    iget v0, v8, Landroid/graphics/Point;->y:I

    sub-int/2addr v0, v13

    sub-int v0, v0, v16

    .line 107
    invoke-virtual {v11}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    if-ge v0, v4, :cond_7

    .line 108
    invoke-virtual {v11}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    :cond_7
    move v4, v0

    if-nez v15, :cond_8

    move-object v0, v3

    .line 112
    iget v3, v8, Landroid/graphics/Point;->x:I

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, Lcom/sonymobile/clock/Layouter;->fitDigitalTimeLayout(Landroid/content/res/Resources;Landroid/view/View;Landroid/widget/RemoteViews;IIFF)V

    .line 117
    :cond_8
    invoke-virtual {v1, v9, v9}, Landroid/view/View;->measure(II)V

    .line 118
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    int-to-float v0, v0

    const/16 v3, 0x8

    if-eqz v15, :cond_b

    .line 121
    iget v0, v8, Landroid/graphics/Point;->x:I

    add-int v4, v0, v13

    iget v5, v8, Landroid/graphics/Point;->y:I

    if-le v4, v5, :cond_9

    .line 122
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$id;->date:I

    invoke-virtual {v2, v0, v3}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 123
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$id;->date:I

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 124
    invoke-virtual {v14, v3}, Landroid/view/View;->setVisibility(I)V

    .line 125
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$id;->alarm:I

    invoke-virtual {v2, v0, v3}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    return v10

    :cond_9
    add-int/2addr v0, v13

    add-int v0, v0, v16

    if-le v0, v5, :cond_a

    .line 127
    invoke-virtual {v14}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_10

    .line 128
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$id;->date:I

    invoke-virtual {v2, v0, v3}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 129
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$id;->date:I

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    return v10

    .line 132
    :cond_a
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$id;->date:I

    invoke-virtual {v2, v0, v9}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 133
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$id;->date:I

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/view/View;->setVisibility(I)V

    return v10

    .line 136
    :cond_b
    iget v4, v8, Landroid/graphics/Point;->y:I

    int-to-float v4, v4

    cmpg-float v4, v4, v0

    if-gez v4, :cond_e

    if-eqz v12, :cond_c

    .line 139
    instance-of v0, v7, Lcom/sonymobile/clock/HSWhiteDigitalClockThin;

    if-nez v0, :cond_d

    instance-of v0, v7, Lcom/sonymobile/clock/HSWhiteVerticalDigitalClock;

    if-nez v0, :cond_d

    .line 141
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$id;->ampmdate:I

    invoke-virtual {v2, v0, v3}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 142
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$id;->ampmdate:I

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_6

    .line 147
    :cond_c
    instance-of v0, v7, Lcom/sonymobile/clock/HSWhiteDigitalClockPlain;

    if-nez v0, :cond_d

    .line 148
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$id;->date:I

    invoke-virtual {v2, v0, v3}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 149
    invoke-virtual {v11, v3}, Landroid/view/View;->setVisibility(I)V

    .line 152
    :cond_d
    :goto_6
    invoke-virtual {v1, v9, v9}, Landroid/view/View;->measure(II)V

    .line 153
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    int-to-float v0, v0

    goto :goto_7

    :cond_e
    if-eqz v12, :cond_f

    .line 157
    sget v4, Lcom/sonymobile/advancedwidget/clock/R$id;->ampmdate:I

    invoke-virtual {v2, v4, v9}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 158
    sget v4, Lcom/sonymobile/advancedwidget/clock/R$id;->ampmdate:I

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v9}, Landroid/view/View;->setVisibility(I)V

    goto :goto_7

    .line 160
    :cond_f
    sget v1, Lcom/sonymobile/advancedwidget/clock/R$id;->date:I

    invoke-virtual {v2, v1, v9}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 161
    invoke-virtual {v11, v9}, Landroid/view/View;->setVisibility(I)V

    .line 165
    :goto_7
    iget v1, v8, Landroid/graphics/Point;->y:I

    int-to-float v1, v1

    cmpg-float v0, v1, v0

    if-gez v0, :cond_10

    .line 167
    invoke-virtual {v14, v3}, Landroid/view/View;->setVisibility(I)V

    .line 168
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$id;->alarm:I

    invoke-virtual {v2, v0, v3}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    :cond_10
    return v10
.end method

.method private static fitDateLayout(Landroid/content/Context;Landroid/view/View;Landroid/widget/RemoteViews;Landroid/graphics/Point;)V
    .locals 5

    .line 287
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$id;->date:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 288
    invoke-virtual {p1}, Landroid/widget/TextView;->getTextSize()F

    move-result v0

    const/4 v1, 0x0

    .line 290
    invoke-virtual {p1, v1, v1}, Landroid/view/View;->measure(II)V

    .line 291
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v2, Lcom/sonymobile/advancedwidget/clock/R$dimen;->hs_min_date_font_size:I

    invoke-virtual {p0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p0

    move v2, v1

    :goto_0
    cmpl-float v3, v0, p0

    if-lez v3, :cond_0

    .line 293
    iget v3, p3, Landroid/graphics/Point;->x:I

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    if-ge v3, v4, :cond_0

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v0, v2

    .line 294
    invoke-virtual {p1, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 295
    invoke-virtual {p1, v1, v1}, Landroid/view/View;->measure(II)V

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    if-eqz v2, :cond_1

    .line 300
    sget p0, Lcom/sonymobile/advancedwidget/clock/R$id;->date:I

    invoke-virtual {p2, p0, v1, v0}, Landroid/widget/RemoteViews;->setTextViewTextSize(IIF)V

    :cond_1
    return-void
.end method

.method private static fitDigitalTimeLayout(Landroid/content/res/Resources;Landroid/view/View;Landroid/widget/RemoteViews;IIFF)V
    .locals 18

    move-object/from16 v0, p2

    .line 418
    sget v1, Lcom/sonymobile/advancedwidget/clock/R$id;->time:I

    move-object/from16 v2, p1

    invoke-virtual {v2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 419
    sget v2, Lcom/sonymobile/advancedwidget/clock/R$id;->hour:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextClock;

    .line 420
    sget v3, Lcom/sonymobile/advancedwidget/clock/R$id;->minute:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextClock;

    .line 423
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 425
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v6, 0x0

    cmpl-float v7, p6, v6

    if-nez v7, :cond_0

    .line 427
    invoke-virtual {v2}, Landroid/widget/TextView;->getTextSize()F

    move-result v7

    goto :goto_0

    :cond_0
    move/from16 v7, p6

    .line 429
    :goto_0
    iget v8, v4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    int-to-float v8, v8

    .line 430
    iget v5, v5, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    int-to-float v5, v5

    .line 432
    iget v4, v4, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    int-to-float v4, v4

    const/4 v9, 0x0

    .line 435
    invoke-virtual {v1, v9, v9}, Landroid/view/View;->measure(II)V

    mul-float v10, v7, p5

    .line 454
    sget v11, Lcom/sonymobile/advancedwidget/clock/R$dimen;->hs_min_time_font_size:I

    move-object/from16 v12, p0

    invoke-virtual {v12, v11}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v11

    .line 456
    invoke-virtual {v2, v9, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 457
    invoke-virtual {v1, v9, v9}, Landroid/view/View;->measure(II)V

    move v14, v6

    move v15, v14

    move/from16 v16, v15

    move v12, v7

    move v13, v10

    :goto_1
    cmpl-float v17, v12, v6

    if-lez v17, :cond_3

    .line 464
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v6

    move/from16 v9, p3

    if-ge v6, v9, :cond_2

    .line 465
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v6

    move/from16 v17, v4

    move/from16 v4, p4

    if-lt v6, v4, :cond_1

    int-to-float v6, v11

    cmpl-float v6, v12, v6

    if-lez v6, :cond_1

    goto :goto_2

    :cond_1
    const/4 v6, 0x0

    goto :goto_3

    :cond_2
    move/from16 v17, v4

    move/from16 v4, p4

    :goto_2
    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v12, v6

    mul-float v13, v12, p5

    const/4 v6, 0x0

    .line 469
    invoke-virtual {v2, v6, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 470
    invoke-virtual {v3, v6, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    sub-float v14, v12, v7

    mul-float v15, v14, v8

    div-float/2addr v15, v7

    sub-float v16, v13, v10

    mul-float v16, v16, v5

    div-float v16, v16, v10

    mul-float v14, v14, v17

    div-float/2addr v14, v7

    .line 476
    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v4

    move/from16 p6, v5

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v2, v6, v4, v6, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 477
    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v3, v6, v4, v6, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 479
    invoke-virtual {v1, v6, v6}, Landroid/view/View;->measure(II)V

    move/from16 v4, v16

    move/from16 v16, v14

    move v14, v15

    move v15, v4

    move/from16 v5, p6

    move v9, v6

    move/from16 v4, v17

    const/4 v6, 0x0

    goto :goto_1

    :cond_3
    move v6, v9

    :goto_3
    cmpl-float v1, v7, v12

    if-lez v1, :cond_4

    .line 495
    sget v1, Lcom/sonymobile/advancedwidget/clock/R$id;->hour:I

    invoke-virtual {v0, v1, v6, v12}, Landroid/widget/RemoteViews;->setTextViewTextSize(IIF)V

    .line 496
    sget v1, Lcom/sonymobile/advancedwidget/clock/R$id;->minute:I

    invoke-virtual {v0, v1, v6, v13}, Landroid/widget/RemoteViews;->setTextViewTextSize(IIF)V

    .line 501
    :cond_4
    sget v1, Lcom/sonymobile/advancedwidget/clock/R$id;->hour:I

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/4 v4, 0x0

    .line 502
    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/4 v2, 0x0

    .line 501
    invoke-virtual/range {v0 .. v5}, Landroid/widget/RemoteViews;->setViewPadding(IIIII)V

    .line 503
    sget v1, Lcom/sonymobile/advancedwidget/clock/R$id;->minute:I

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 504
    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v5

    move-object/from16 v0, p2

    .line 503
    invoke-virtual/range {v0 .. v5}, Landroid/widget/RemoteViews;->setViewPadding(IIIII)V

    return-void
.end method

.method public static fitHSWDCPlainClockLayout(Landroid/content/Context;Landroid/view/View;Landroid/widget/RemoteViews;Landroid/graphics/Point;Lcom/sonymobile/clock/ClockProvider;ZZ)Z
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v8, p3

    move-object/from16 v3, p4

    .line 192
    sget v2, Lcom/sonymobile/advancedwidget/clock/R$id;->date:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    .line 194
    sget v2, Lcom/sonymobile/advancedwidget/clock/R$id;->ampm:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Landroid/widget/TextClock;

    .line 195
    sget v2, Lcom/sonymobile/advancedwidget/clock/R$id;->alarm:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    .line 196
    invoke-static {v0}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v4

    .line 198
    invoke-virtual {v3, v0}, Lcom/sonymobile/clock/ClockProvider;->get12HourFormat(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "hh"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 200
    invoke-virtual {v3, v0}, Lcom/sonymobile/clock/ClockProvider;->getMinuteToHourFontSizeRatio(Landroid/content/Context;)F

    move-result v7

    move-object/from16 v2, p2

    move/from16 v6, p5

    .line 202
    invoke-static/range {v0 .. v7}, Lcom/sonymobile/clock/Layouter;->resetDigitalTimeLayout(Landroid/content/Context;Landroid/view/View;Landroid/widget/RemoteViews;Lcom/sonymobile/clock/ClockProvider;ZZZF)V

    move-object v12, v3

    move v13, v4

    move v14, v5

    move v5, v7

    move-object v7, v0

    .line 204
    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz p5, :cond_0

    .line 207
    invoke-virtual {v12, v7}, Lcom/sonymobile/clock/ClockProvider;->getClockDigitSizeLand(Landroid/content/Context;)F

    move-result v3

    :goto_0
    move v6, v3

    goto :goto_1

    .line 208
    :cond_0
    invoke-virtual {v12, v7}, Lcom/sonymobile/clock/ClockProvider;->getClockDigitSizePort(Landroid/content/Context;)F

    move-result v3

    goto :goto_0

    :goto_1
    if-eqz p6, :cond_1

    .line 210
    sget v3, Lcom/sonymobile/advancedwidget/clock/R$dimen;->hs_white_digital_clock_date_big_text_size:I

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    .line 211
    sget v4, Lcom/sonymobile/advancedwidget/clock/R$dimen;->hs_white_digital_clock_alarm_big_text_size:I

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    goto :goto_2

    .line 213
    :cond_1
    sget v3, Lcom/sonymobile/advancedwidget/clock/R$dimen;->hs_white_digital_clock_date_small_text_size:I

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    .line 214
    sget v4, Lcom/sonymobile/advancedwidget/clock/R$dimen;->hs_white_digital_clock_alarm_small_text_size:I

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    .line 216
    :goto_2
    const/4 v15, 0x0

    move/from16 v16, v5

    if-eqz v10, :cond_3

    .line 226
    invoke-virtual {v12, v7}, Lcom/sonymobile/clock/ClockProvider;->getMaxAMPMLength(Landroid/content/Context;)I

    move-result v5

    .line 225
    invoke-static {v10, v2, v13, v5, v15}, Lcom/sonymobile/clock/Layouter;->resetAMPMLayout(Landroid/widget/TextClock;Landroid/widget/RemoteViews;ZIZ)V

    .line 227
    sget v5, Lcom/sonymobile/advancedwidget/clock/R$id;->ampm:I

    invoke-virtual {v2, v5, v15, v3}, Landroid/widget/RemoteViews;->setTextViewTextSize(IIF)V

    .line 230
    :cond_3
    invoke-static {v7, v9, v2, v15, v3}, Lcom/sonymobile/clock/Layouter;->resetDateLayout(Landroid/content/Context;Landroid/view/View;Landroid/widget/RemoteViews;ZF)V

    .line 231
    sget v3, Lcom/sonymobile/advancedwidget/clock/R$id;->date:I

    iget v5, v8, Landroid/graphics/Point;->x:I

    invoke-static {v1, v3, v5}, Lcom/sonymobile/clock/Layouter;->isTextWidthOk(Landroid/view/View;II)Z

    move-result v10

    .line 233
    invoke-static {v7, v11, v2, v15, v4}, Lcom/sonymobile/clock/Layouter;->resetAlarmLayout(Landroid/content/Context;Landroid/view/View;Landroid/widget/RemoteViews;ZF)V

    .line 234
    iget v3, v8, Landroid/graphics/Point;->x:I

    invoke-static {v7, v0, v11, v2, v3}, Lcom/sonymobile/clock/Layouter;->fitAlarmLayout(Landroid/content/Context;Landroid/content/res/Resources;Landroid/view/View;Landroid/widget/RemoteViews;I)V

    .line 237
    invoke-virtual {v9, v15, v15}, Landroid/view/View;->measure(II)V

    .line 238
    invoke-virtual {v11, v15, v15}, Landroid/view/View;->measure(II)V

    .line 239
    invoke-virtual {v9}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    .line 241
    invoke-virtual {v11}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_4

    invoke-virtual {v11}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    goto :goto_3

    :cond_4
    move v4, v15

    .line 242
    :goto_3
    iget v5, v8, Landroid/graphics/Point;->y:I

    sub-int v17, v5, v3

    sub-int v4, v17, v4

    if-ge v4, v3, :cond_5

    if-eqz p5, :cond_5

    move v4, v5

    .line 246
    :cond_5
    iget v3, v8, Landroid/graphics/Point;->x:I

    move/from16 v5, v16

    invoke-static/range {v0 .. v6}, Lcom/sonymobile/clock/Layouter;->fitDigitalTimeLayout(Landroid/content/res/Resources;Landroid/view/View;Landroid/widget/RemoteViews;IIFF)V

    move-object/from16 v16, v0

    move/from16 v17, v6

    .line 248
    invoke-virtual {v1, v15, v15}, Landroid/view/View;->measure(II)V

    .line 249
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    int-to-float v0, v0

    .line 250
    iget v2, v8, Landroid/graphics/Point;->y:I

    int-to-float v2, v2

    cmpg-float v2, v2, v0

    const/16 v3, 0x8

    if-gez v2, :cond_8

    .line 254
    instance-of v0, v12, Lcom/sonymobile/clock/HSWhiteDigitalClockPlain;

    if-eqz v0, :cond_6

    if-eqz p5, :cond_7

    :cond_6
    move-object v0, v12

    move v12, v3

    move-object v3, v0

    move-object/from16 v2, p2

    move/from16 v6, p5

    move-object v0, v7

    move v4, v13

    move v7, v5

    move v5, v14

    goto :goto_4

    :cond_7
    move-object/from16 v2, p2

    move v12, v3

    goto :goto_5

    .line 255
    :goto_4
    invoke-static/range {v0 .. v7}, Lcom/sonymobile/clock/Layouter;->resetDigitalTimeLayout(Landroid/content/Context;Landroid/view/View;Landroid/widget/RemoteViews;Lcom/sonymobile/clock/ClockProvider;ZZZF)V

    move v5, v7

    .line 257
    iget v3, v8, Landroid/graphics/Point;->x:I

    iget v4, v8, Landroid/graphics/Point;->y:I

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v0, v16

    move/from16 v6, v17

    invoke-static/range {v0 .. v6}, Lcom/sonymobile/clock/Layouter;->fitDigitalTimeLayout(Landroid/content/res/Resources;Landroid/view/View;Landroid/widget/RemoteViews;IIFF)V

    .line 259
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$id;->date:I

    invoke-virtual {v2, v0, v12}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 260
    invoke-virtual {v9, v12}, Landroid/view/View;->setVisibility(I)V

    .line 262
    :goto_5
    invoke-virtual {v1, v15, v15}, Landroid/view/View;->measure(II)V

    .line 263
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    int-to-float v0, v0

    goto :goto_6

    :cond_8
    move-object/from16 v2, p2

    move v12, v3

    .line 265
    sget v1, Lcom/sonymobile/advancedwidget/clock/R$id;->date:I

    invoke-virtual {v2, v1, v15}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 266
    invoke-virtual {v9, v15}, Landroid/view/View;->setVisibility(I)V

    .line 268
    :goto_6
    iget v1, v8, Landroid/graphics/Point;->y:I

    int-to-float v1, v1

    cmpg-float v0, v1, v0

    if-gez v0, :cond_9

    .line 270
    invoke-virtual {v11, v12}, Landroid/view/View;->setVisibility(I)V

    .line 271
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$id;->alarm:I

    invoke-virtual {v2, v0, v12}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    :cond_9
    return v10
.end method

.method private static getDateFontSize(Landroid/content/Context;Z)F
    .locals 0

    if-eqz p1, :cond_0

    .line 604
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget p1, Lcom/sonymobile/advancedwidget/clock/R$dimen;->hs_thin_date_font_size:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p0

    return p0

    .line 606
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget p1, Lcom/sonymobile/advancedwidget/clock/R$dimen;->hs_date_text_size:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p0

    return p0
.end method

.method private static isTextWidthOk(Landroid/view/View;II)Z
    .locals 0

    .line 688
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    const/4 p1, 0x0

    .line 689
    invoke-virtual {p0, p1, p1}, Landroid/view/View;->measure(II)V

    .line 690
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p0

    if-gt p0, p2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return p1
.end method

.method private static resetAMPMLayout(Landroid/widget/TextClock;Landroid/widget/RemoteViews;ZIZ)V
    .locals 8

    const/16 v0, 0x8

    if-nez p2, :cond_3

    if-eqz p4, :cond_0

    goto :goto_0

    .line 526
    :cond_0
    new-instance v1, Ljava/util/GregorianCalendar;

    const-string p2, "GMT"

    invoke-static {p2}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object p2

    invoke-direct {v1, p2}, Ljava/util/GregorianCalendar;-><init>(Ljava/util/TimeZone;)V

    const/16 v6, 0x21

    const/4 v7, 0x0

    const/16 v2, 0x76c

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/16 v5, 0x14

    .line 528
    invoke-virtual/range {v1 .. v7}, Ljava/util/Calendar;->set(IIIIII)V

    .line 529
    invoke-virtual {p0}, Landroid/widget/TextClock;->getFormat12Hour()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-static {p2, v1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Calendar;)Ljava/lang/CharSequence;

    move-result-object p2

    const/16 v5, 0xa

    .line 530
    invoke-virtual/range {v1 .. v7}, Ljava/util/Calendar;->set(IIIIII)V

    .line 531
    invoke-virtual {p0}, Landroid/widget/TextClock;->getFormat12Hour()Ljava/lang/CharSequence;

    move-result-object p4

    invoke-static {p4, v1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Calendar;)Ljava/lang/CharSequence;

    move-result-object p4

    .line 541
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-interface {p4}, Ljava/lang/CharSequence;->length()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-le v1, p3, :cond_1

    .line 543
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 544
    sget p0, Lcom/sonymobile/advancedwidget/clock/R$id;->ampm:I

    invoke-virtual {p1, p0, v0}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    return-void

    :cond_1
    const/4 p3, 0x0

    .line 547
    invoke-virtual {p0, p3}, Landroid/view/View;->setVisibility(I)V

    .line 548
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$id;->ampm:I

    invoke-virtual {p1, v0, p3}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 552
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 553
    invoke-virtual {p0, p3, p3}, Landroid/view/View;->measure(II)V

    .line 554
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    .line 556
    invoke-virtual {p0, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 557
    invoke-virtual {p0, p3, p3}, Landroid/view/View;->measure(II)V

    .line 558
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p3

    if-ge p3, p1, :cond_2

    .line 562
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    return-void

    .line 523
    :cond_3
    :goto_0
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 524
    sget p0, Lcom/sonymobile/advancedwidget/clock/R$id;->ampm:I

    invoke-virtual {p1, p0, v0}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    return-void
.end method

.method private static resetAlarmLayout(Landroid/content/Context;Landroid/view/View;Landroid/widget/RemoteViews;ZF)V
    .locals 2

    .line 621
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$id;->alarmtext:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/4 v1, 0x0

    cmpl-float v1, p4, v1

    if-nez v1, :cond_0

    .line 623
    invoke-static {p0, p3}, Lcom/sonymobile/clock/Layouter;->getDateFontSize(Landroid/content/Context;Z)F

    move-result p4

    :cond_0
    const/4 p0, 0x0

    .line 626
    invoke-virtual {v0, p0, p4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 627
    sget p3, Lcom/sonymobile/advancedwidget/clock/R$id;->alarmtext:I

    invoke-virtual {p2, p3, p0, p4}, Landroid/widget/RemoteViews;->setTextViewTextSize(IIF)V

    .line 630
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p3

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_1

    const/16 p0, 0x8

    .line 631
    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    .line 632
    sget p1, Lcom/sonymobile/advancedwidget/clock/R$id;->alarm:I

    invoke-virtual {p2, p1, p0}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    return-void

    .line 634
    :cond_1
    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    .line 635
    sget p1, Lcom/sonymobile/advancedwidget/clock/R$id;->alarm:I

    invoke-virtual {p2, p1, p0}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    return-void
.end method

.method private static resetDateLayout(Landroid/content/Context;Landroid/view/View;Landroid/widget/RemoteViews;ZF)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    cmpl-float v0, p4, v0

    if-nez v0, :cond_1

    .line 583
    invoke-static {p0, p3}, Lcom/sonymobile/clock/Layouter;->getDateFontSize(Landroid/content/Context;Z)F

    move-result p4

    .line 585
    :cond_1
    new-instance p0, Ljava/util/GregorianCalendar;

    const-string p3, "GMT"

    invoke-static {p3}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object p3

    invoke-direct {p0, p3}, Ljava/util/GregorianCalendar;-><init>(Ljava/util/TimeZone;)V

    .line 588
    instance-of p3, p1, Landroid/widget/TextClock;

    const/4 v0, 0x0

    if-eqz p3, :cond_2

    .line 589
    check-cast p1, Landroid/widget/TextClock;

    goto :goto_0

    .line 591
    :cond_2
    sget p3, Lcom/sonymobile/advancedwidget/clock/R$id;->date:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextClock;

    .line 593
    sget v1, Lcom/sonymobile/advancedwidget/clock/R$id;->ampm:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 594
    invoke-virtual {p1, v0, p4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 595
    sget p1, Lcom/sonymobile/advancedwidget/clock/R$id;->ampm:I

    invoke-virtual {p2, p1, v0, p4}, Landroid/widget/RemoteViews;->setTextViewTextSize(IIF)V

    move-object p1, p3

    .line 597
    :goto_0
    invoke-virtual {p1, v0, p4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 598
    invoke-virtual {p1}, Landroid/widget/TextClock;->getFormat24Hour()Ljava/lang/CharSequence;

    move-result-object p3

    invoke-static {p3, p0}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Calendar;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 599
    sget p0, Lcom/sonymobile/advancedwidget/clock/R$id;->date:I

    invoke-virtual {p2, p0, v0, p4}, Landroid/widget/RemoteViews;->setTextViewTextSize(IIF)V

    return-void
.end method

.method private static resetDigitalTimeLayout(Landroid/content/Context;Landroid/view/View;Landroid/widget/RemoteViews;Lcom/sonymobile/clock/ClockProvider;ZZZF)V
    .locals 8

    .line 321
    sget v0, Lcom/sonymobile/advancedwidget/clock/R$id;->hour:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextClock;

    .line 322
    sget v1, Lcom/sonymobile/advancedwidget/clock/R$id;->minute:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextClock;

    if-eqz p6, :cond_0

    .line 325
    invoke-virtual {p3, p0}, Lcom/sonymobile/clock/ClockProvider;->getClockDigitSizeLand(Landroid/content/Context;)F

    move-result p0

    goto :goto_0

    .line 326
    :cond_0
    invoke-virtual {p3, p0}, Lcom/sonymobile/clock/ClockProvider;->getClockDigitSizePort(Landroid/content/Context;)F

    move-result p0

    .line 329
    :goto_0
    sget p3, Lcom/sonymobile/advancedwidget/clock/R$id;->hour:I

    const/4 p6, 0x0

    invoke-virtual {p2, p3, p6, p0}, Landroid/widget/RemoteViews;->setTextViewTextSize(IIF)V

    .line 330
    sget p3, Lcom/sonymobile/advancedwidget/clock/R$id;->minute:I

    mul-float/2addr p0, p7

    invoke-virtual {p2, p3, p6, p0}, Landroid/widget/RemoteViews;->setTextViewTextSize(IIF)V

    .line 338
    new-instance v1, Ljava/util/GregorianCalendar;

    const-string p0, "GMT"

    invoke-static {p0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/util/GregorianCalendar;-><init>(Ljava/util/TimeZone;)V

    .line 339
    invoke-virtual {v0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/Paint;->getTextLocale()Ljava/util/Locale;

    move-result-object p0

    if-nez p0, :cond_1

    .line 341
    const-string p0, "en"

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p0

    .line 342
    :goto_1
    const-string p2, "ar,be,fa,mr,my,ne"

    if-eqz p4, :cond_3

    .line 344
    invoke-static {p2, p0}, Landroid/text/TextUtils;->indexOf(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)I

    move-result p0

    if-gez p0, :cond_2

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v2, 0x76c

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 349
    invoke-virtual/range {v1 .. v7}, Ljava/util/Calendar;->set(IIIIII)V

    .line 350
    invoke-virtual {v0}, Landroid/widget/TextClock;->getFormat24Hour()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-static {p0, v1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Calendar;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 351
    invoke-virtual {p1}, Landroid/widget/TextClock;->getFormat24Hour()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-static {p0, v1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Calendar;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_2
    const/16 v6, 0x21

    const/4 v7, 0x0

    const/16 v2, 0x76c

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/16 v5, 0x17

    .line 358
    invoke-virtual/range {v1 .. v7}, Ljava/util/Calendar;->set(IIIIII)V

    .line 359
    invoke-virtual {v0}, Landroid/widget/TextClock;->getFormat24Hour()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-static {p0, v1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Calendar;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 360
    invoke-virtual {p1}, Landroid/widget/TextClock;->getFormat24Hour()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-static {p0, v1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Calendar;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 365
    :cond_3
    invoke-static {p2, p0}, Landroid/text/TextUtils;->indexOf(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)I

    move-result p0

    if-gez p0, :cond_5

    if-eqz p5, :cond_4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v2, 0x76c

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x4

    .line 372
    invoke-virtual/range {v1 .. v7}, Ljava/util/Calendar;->set(IIIIII)V

    goto :goto_2

    :cond_4
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v2, 0x76c

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/16 v5, 0xa

    .line 374
    invoke-virtual/range {v1 .. v7}, Ljava/util/Calendar;->set(IIIIII)V

    .line 376
    :goto_2
    invoke-virtual {v0}, Landroid/widget/TextClock;->getFormat12Hour()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-static {p0, v1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Calendar;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 377
    invoke-virtual {p1}, Landroid/widget/TextClock;->getFormat12Hour()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-static {p0, v1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Calendar;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_5
    const/16 v6, 0x21

    const/4 v7, 0x0

    const/16 v2, 0x76c

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/16 v5, 0xc

    .line 384
    invoke-virtual/range {v1 .. v7}, Ljava/util/Calendar;->set(IIIIII)V

    .line 385
    invoke-virtual {v0}, Landroid/widget/TextClock;->getFormat12Hour()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-static {p0, v1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Calendar;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 386
    invoke-virtual {p1}, Landroid/widget/TextClock;->getFormat12Hour()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-static {p0, v1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Calendar;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
