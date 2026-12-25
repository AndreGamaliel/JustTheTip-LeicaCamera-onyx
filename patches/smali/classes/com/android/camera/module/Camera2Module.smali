.class public abstract Lcom/android/camera/module/Camera2Module;
.super Lcom/xiaomi/camera/module/PhotoBase;
.source "SourceFile"

# interfaces
.implements Lyp/a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/camera/module/Camera2Module$e;,
        Lcom/android/camera/module/Camera2Module$d;
    }
.end annotation


# static fields
.field private static final BLOCK_SNAP_TIMEOUT_MS:J = 0x1388L

.field private static final DEBUG_LUT:Z

.field private static final MOTOR_SOUND_PLAY_DELAY_TIME:I = 0x190

.field public static final PSI_STRESS_B2Y:I = 0xa

.field private static final TAG:Ljava/lang/String; = "Camera2Module"


# instance fields
.field private isRemoteCapture:Z

.field private mAiCompositionInfo:Ljava/lang/String;

.field protected mAiSceneMgr:Lm6/a;

.field public mAlgorithmName:Ljava/lang/String;

.field private final mAnchorPreviewCb:Ll9/a$a;

.field private mApertures:[F

.field private mBlockSnapDfsReported:Z

.field private mBlockSnapStartTime:J

.field private mCacheImageDecoder:Lw6/a;

.field private mCamStyleWorkspaceItem:Lcom/android/camera/features/mode/capture/e;

.field public mCameraAction:Lm6/e;

.field public mCaptureButtonStatus:Lrh/a;

.field private mDebugFaceInfos:Ljava/lang/String;

.field private mDelayTimeMessageSent:Z

.field public mDelayTimeReturned:Z

.field public mDirtDetection:Lm6/c;

.field public mEnableShot2Gallery:Z

.field public mFaceAnim:Lo6/d;

.field private mFixedShot2ShotTime:I

.field private mFocalLengths:[F

.field private mHHTDisabled:Z

.field private mHandGestureDecoderFactory:Lgi/c;

.field protected mHdrColorReproduction:Lm6/d;

.field public mHdrManager:Lp6/a;

.field private volatile mIsAiShutterOn:Z

.field protected mIsBeautyBodySlimOn:Z

.field protected volatile mIsCaptureDownScene:Z

.field private mIsHdrDegradeMFNREnabled:Z

.field private mIsHighQualityQuickShotBurstShot:Z

.field public mIsHighQualityQuickShotEnabled:Z

.field private mIsISORight4HWMFNR:Z

.field private mIsISORight4MFNRReplaceSR:Z

.field private mIsMfHdrQuickShotEnabled:Z

.field private mIsNeedWaitMtkQuickShotReturned:Z

.field private mIsQuickShotEnabled:Z

.field protected mIsShowLyingDirectHintStatus:I

.field public mIsShutterLongClickRecording:Z

.field public mKeepCoverView:Z

.field private mLastCaptureStartTime:J

.field public mLastCaptureTime:J

.field protected mLastFlashMode:Ljava/lang/String;

.field public mLightFilterId:I

.field public mLoadStreamSizeBase:Lm6/m;

.field private final mLocationReceivedListener:Li6/b$a;

.field private mMFNRReplaceSRWhenMotion:Z

.field public final mMateDataParserLock:Ljava/lang/Object;

.field public mMultiCap:Lm6/t;

.field protected mNeedDelaySoundForCapture:Z

.field protected mNightManager:Lm6/x;

.field private mNumberOfFace:I

.field public mOnResumeTime:J

.field public mParalManager:Lw6/b;

.field private mQuickShotAnimateEnable:Z

.field private mRawCallbackType:I

.field protected mRotationMatrix:[F

.field protected final mScreenHaloBrightnessCb:Ll9/a$l;

.field private final mScreenLightCb:Ll9/a$m;

.field private final mSensorStateListener:LE1/P4$q;

.field private mShouldDoMFNR:Z

.field public mShutterReturned:Z

.field private mSpecShotMode:Ljava/lang/Integer;

.field protected mSuperNightCbImageImpl:Lm6/K;

.field public mSupportAnchorFrame:Z

.field public mSupportAnchorFrameAsThumbnail:Z

.field private final mTopConfigImpl:LR6/q1;

.field public mUpscaleImageWithSR:Z

.field private mVolumeKeyDownWhenSnapButtonDowned:Z

.field public mZoomMapController:Lk9/j;

.field public final socketController:Laq/l;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "camera.preview.debug.lut"

    const/4 v1, 0x0

    invoke-static {v0, v1}, LLr/g;->c(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/android/camera/module/Camera2Module;->DEBUG_LUT:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 6

    const/4 v0, 0x1

    const/4 v1, -0x1

    const/4 v2, 0x0

    invoke-direct {p0}, Lcom/xiaomi/camera/module/PhotoBase;-><init>()V

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->genCameraAction()Lm6/e;

    move-result-object v3

    iput-object v3, p0, Lcom/android/camera/module/Camera2Module;->mCameraAction:Lm6/e;

    new-instance v3, Lm6/b;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v4, v3, Lm6/b;->a:Ljava/lang/ref/WeakReference;

    iput-object v3, p0, Lcom/android/camera/module/Camera2Module;->mAnchorPreviewCb:Ll9/a$a;

    new-instance v3, Lcom/android/camera/module/Camera2Module$e;

    invoke-direct {v3, p0}, Lcom/android/camera/module/Camera2Module$e;-><init>(Lcom/android/camera/module/Camera2Module;)V

    iput-object v3, p0, Lcom/android/camera/module/Camera2Module;->mTopConfigImpl:LR6/q1;

    new-instance v3, Lm6/C;

    invoke-direct {v3, p0}, Lm6/C;-><init>(Lcom/android/camera/module/Camera2Module;)V

    iput-object v3, p0, Lcom/android/camera/module/Camera2Module;->mScreenLightCb:Ll9/a$m;

    new-instance v3, Lm6/y;

    invoke-direct {v3, p0}, Lm6/y;-><init>(Lcom/android/camera/module/Camera2Module;)V

    iput-object v3, p0, Lcom/android/camera/module/Camera2Module;->mScreenHaloBrightnessCb:Ll9/a$l;

    sget-boolean v3, LPe/c;->j:Z

    sget-object v3, LPe/c$b;->a:LPe/c;

    invoke-virtual {v3}, LPe/c;->r1()Z

    move-result v4

    invoke-virtual {v3}, LPe/c;->s1()V

    if-eqz v4, :cond_0

    new-instance v3, Lm6/n;

    invoke-direct {v3}, Lm6/n;-><init>()V

    goto :goto_0

    :cond_0
    new-instance v3, Lm6/p;

    invoke-direct {v3}, Lm6/m;-><init>()V

    :goto_0
    iput-object v3, p0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iput-boolean v2, p0, Lcom/android/camera/module/Camera2Module;->mDelayTimeMessageSent:Z

    iput-boolean v2, p0, Lcom/android/camera/module/Camera2Module;->mShutterReturned:Z

    iput-boolean v2, p0, Lcom/android/camera/module/Camera2Module;->mDelayTimeReturned:Z

    iput v2, p0, Lcom/android/camera/module/Camera2Module;->mNumberOfFace:I

    iput-boolean v2, p0, Lcom/android/camera/module/Camera2Module;->mQuickShotAnimateEnable:Z

    sget v3, Li3/b;->N:I

    iput v3, p0, Lcom/android/camera/module/Camera2Module;->mLightFilterId:I

    iput v1, p0, Lcom/android/camera/module/Camera2Module;->mIsShowLyingDirectHintStatus:I

    iput v1, p0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    iput-boolean v2, p0, Lcom/android/camera/module/Camera2Module;->mIsHighQualityQuickShotEnabled:Z

    iput-boolean v2, p0, Lcom/android/camera/module/Camera2Module;->mIsHighQualityQuickShotBurstShot:Z

    iput-boolean v2, p0, Lcom/android/camera/module/Camera2Module;->mIsQuickShotEnabled:Z

    iput-boolean v2, p0, Lcom/android/camera/module/Camera2Module;->mIsHdrDegradeMFNREnabled:Z

    iput-boolean v2, p0, Lcom/android/camera/module/Camera2Module;->mIsMfHdrQuickShotEnabled:Z

    iput-boolean v2, p0, Lcom/android/camera/module/Camera2Module;->mIsISORight4HWMFNR:Z

    iput-boolean v2, p0, Lcom/android/camera/module/Camera2Module;->mIsISORight4MFNRReplaceSR:Z

    iput-boolean v2, p0, Lcom/android/camera/module/Camera2Module;->mIsAiShutterOn:Z

    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, p0, Lcom/android/camera/module/Camera2Module;->mMateDataParserLock:Ljava/lang/Object;

    iput-boolean v2, p0, Lcom/android/camera/module/Camera2Module;->mMFNRReplaceSRWhenMotion:Z

    new-instance v3, Lm6/t;

    invoke-direct {v3, p0}, Lm6/t;-><init>(Lcom/android/camera/module/Camera2Module;)V

    iput-object v3, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    new-instance v3, Lm6/x;

    invoke-direct {v3, p0}, Lm6/x;-><init>(Lcom/android/camera/module/Camera2Module;)V

    iput-object v3, p0, Lcom/android/camera/module/Camera2Module;->mNightManager:Lm6/x;

    new-instance v3, Lp6/a;

    invoke-direct {v3, p0}, Lp6/a;-><init>(Lcom/android/camera/module/Camera2Module;)V

    iput-object v3, p0, Lcom/android/camera/module/Camera2Module;->mHdrManager:Lp6/a;

    new-instance v3, Lm6/c;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, p0, Lcom/android/camera/module/Camera2Module;->mDirtDetection:Lm6/c;

    new-instance v3, Lm6/a;

    invoke-direct {v3, p0}, Lm6/a;-><init>(Lcom/android/camera/module/y;)V

    iput-object v3, p0, Lcom/android/camera/module/Camera2Module;->mAiSceneMgr:Lm6/a;

    new-instance v3, Lw6/b;

    invoke-direct {v3, p0}, Lw6/b;-><init>(Lcom/android/camera/module/Camera2Module;)V

    iput-object v3, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    new-instance v3, Laq/l;

    invoke-direct {v3, p0}, Laq/l;-><init>(Lcom/android/camera/module/y;)V

    iput-object v3, p0, Lcom/android/camera/module/Camera2Module;->socketController:Laq/l;

    new-instance v3, Lm6/d;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput v1, v3, Lm6/d;->e:I

    sget-object v4, LPe/d;->a:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v5

    sparse-switch v5, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    const-string v5, "chagall"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x7

    goto :goto_1

    :sswitch_1
    const-string v5, "pecan"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x6

    goto :goto_1

    :sswitch_2
    const-string v5, "nezha"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_1

    :cond_3
    const/4 v1, 0x5

    goto :goto_1

    :sswitch_3
    const-string v5, "klimt"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_1

    :cond_4
    const/4 v1, 0x4

    goto :goto_1

    :sswitch_4
    const-string v5, "byron"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    goto :goto_1

    :cond_5
    const/4 v1, 0x3

    goto :goto_1

    :sswitch_5
    const-string v5, "goya"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    goto :goto_1

    :cond_6
    const/4 v1, 0x2

    goto :goto_1

    :sswitch_6
    const-string/jumbo v5, "warhol"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    goto :goto_1

    :cond_7
    move v1, v0

    goto :goto_1

    :sswitch_7
    const-string v5, "prague"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    goto :goto_1

    :cond_8
    move v1, v2

    :goto_1
    packed-switch v1, :pswitch_data_0

    iput-boolean v2, v3, Lm6/d;->a:Z

    goto :goto_2

    :pswitch_0
    iput-boolean v0, v3, Lm6/d;->a:Z

    :goto_2
    invoke-static {}, Lcom/android/camera/data/data/k;->o()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lm6/d;->b:Ljava/lang/String;

    const-string v1, "HdrColorReproduction.new mCvType: "

    invoke-static {v1, v0}, LAt/a;->g(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    const-string v4, "HdrColorReproduction"

    invoke-static {v4, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-object v3, p0, Lcom/android/camera/module/Camera2Module;->mHdrColorReproduction:Lm6/d;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/android/camera/module/Camera2Module;->mBlockSnapStartTime:J

    iput-boolean v2, p0, Lcom/android/camera/module/Camera2Module;->mBlockSnapDfsReported:Z

    iput-boolean v2, p0, Lcom/android/camera/module/Camera2Module;->mIsCaptureDownScene:Z

    new-instance v0, Lcom/android/camera/module/Camera2Module$a;

    invoke-direct {v0, p0}, Lcom/android/camera/module/Camera2Module$a;-><init>(Lcom/android/camera/module/Camera2Module;)V

    iput-object v0, p0, Lcom/android/camera/module/Camera2Module;->mLocationReceivedListener:Li6/b$a;

    new-instance v0, Lcom/android/camera/module/Camera2Module$b;

    invoke-direct {v0, p0}, Lcom/android/camera/module/Camera2Module$b;-><init>(Lcom/android/camera/module/Camera2Module;)V

    iput-object v0, p0, Lcom/android/camera/module/Camera2Module;->mSensorStateListener:LE1/P4$q;

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x3a6d19c8 -> :sswitch_7
        -0x2f62ffa3 -> :sswitch_6
        0x3081f0 -> :sswitch_5
        0x59dba1a -> :sswitch_4
        0x61682cf -> :sswitch_3
        0x63dd9dc -> :sswitch_2
        0x659b1bb -> :sswitch_1
        0x2c081e76 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static synthetic Ag(Lcom/android/camera/module/Camera2Module;Ljava/util/Optional;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/camera/module/Camera2Module;->lambda$showPostCaptureAlert$34(Ljava/util/Optional;)V

    return-void
.end method

.method public static synthetic Ai(LSh/u;)V
    .locals 0

    invoke-static {p0}, Lcom/android/camera/module/Camera2Module;->lambda$doAttach$35(LSh/u;)V

    return-void
.end method

.method public static synthetic Ak(Lcom/android/camera/module/Camera2Module;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/camera/module/Camera2Module;->lambda$onFlashReady$9(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic Al(Lcom/android/camera/module/Camera2Module;LR6/l1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/camera/module/Camera2Module;->lambda$playCameraSound$11(LR6/l1;)V

    return-void
.end method

.method public static synthetic Fj(Lcom/android/camera/module/Camera2Module;Ll9/x1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/camera/module/Camera2Module;->lambda$onShutter$30(Ll9/x1;)V

    return-void
.end method

.method public static synthetic Go(LR6/Z;)V
    .locals 0

    invoke-static {p0}, Lcom/android/camera/module/Camera2Module;->lambda$performKeyClicked$48(LR6/Z;)V

    return-void
.end method

.method public static synthetic Hj(LR6/y0;)V
    .locals 0

    invoke-static {p0}, Lcom/android/camera/module/Camera2Module;->lambda$performKeyClicked$47(LR6/y0;)V

    return-void
.end method

.method public static synthetic Hk(Lrh/f;LR6/s;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/android/camera/module/Camera2Module;->lambda$getPictureInfo$53(Lrh/f;LR6/s;)V

    return-void
.end method

.method public static synthetic Hq(LR6/y0;)V
    .locals 0

    invoke-static {p0}, Lcom/android/camera/module/Camera2Module;->lambda$onCaptureCompleted$23(LR6/y0;)V

    return-void
.end method

.method public static synthetic Ij(Landroid/view/Window;)V
    .locals 0

    invoke-static {p0}, Lcom/android/camera/module/Camera2Module;->lambda$handleMessage$57(Landroid/view/Window;)V

    return-void
.end method

.method public static synthetic Im(LR6/n1;)V
    .locals 0

    invoke-static {p0}, Lcom/android/camera/module/Camera2Module;->lambda$doShutterLongPressAction$50(LR6/n1;)V

    return-void
.end method

.method public static synthetic Jm(Lcom/android/camera/module/Camera2Module;LR6/Z;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/camera/module/Camera2Module;->lambda$prepareNormalCapture$2(LR6/Z;)V

    return-void
.end method

.method public static synthetic Kn(Landroid/view/KeyEvent;LR6/N;)Ljava/lang/Boolean;
    .locals 0

    invoke-static {p0, p1}, Lcom/android/camera/module/Camera2Module;->lambda$performMiHandlePressed$51(Landroid/view/KeyEvent;LR6/N;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic Kr(Landroid/view/KeyEvent;LR6/N;)Ljava/lang/Boolean;
    .locals 0

    invoke-static {p0, p1}, Lcom/android/camera/module/Camera2Module;->lambda$performKeyClicked$49(Landroid/view/KeyEvent;LR6/N;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic Lk(Lhi/e;Landroid/media/Image;Ll9/z0;I)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/android/camera/module/Camera2Module;->lambda$updateDecodePreview$38(Lhi/e;Landroid/media/Image;Ll9/a;I)Z

    move-result p0

    return p0
.end method

.method public static synthetic Ll()V
    .locals 0

    invoke-static {}, Lcom/android/camera/module/Camera2Module;->lambda$startNormalCapture$5()V

    return-void
.end method

.method public static synthetic Lq(Lcom/android/camera/module/Camera2Module;LR6/Y0;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/camera/module/Camera2Module;->lambda$showPostCaptureAlert$33(LR6/Y0;)V

    return-void
.end method

.method public static synthetic Nm(Ljava/lang/ref/WeakReference;)V
    .locals 0

    invoke-static {p0}, Lcom/android/camera/module/Camera2Module;->lambda$setOrientationParameter$40(Ljava/lang/ref/Reference;)V

    return-void
.end method

.method public static synthetic Pn()Ljava/lang/Boolean;
    .locals 1

    invoke-static {}, Lcom/android/camera/module/Camera2Module;->lambda$getHandGestureDecoderFactory$0()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic Pq(Lcom/android/camera/module/Camera2Module;Lcom/android/camera/module/f0;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/camera/module/Camera2Module;->lambda$updateEnablePreviewThumbnail$25(Lcom/android/camera/module/f0;)V

    return-void
.end method

.method public static synthetic Rh(LR6/Y0;)V
    .locals 0

    invoke-static {p0}, Lcom/android/camera/module/Camera2Module;->lambda$hidePostCaptureAlert$56(LR6/Y0;)V

    return-void
.end method

.method public static synthetic Sn(LR6/Z;)V
    .locals 0

    invoke-static {p0}, Lcom/android/camera/module/Camera2Module;->lambda$playCameraSound$10(LR6/Z;)V

    return-void
.end method

.method public static synthetic Tf(Lcom/android/camera/module/Camera2Module;Ll9/a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/camera/module/Camera2Module;->lambda$updateDecodePreview$39(Ll9/a;)V

    return-void
.end method

.method public static synthetic Tk(LR6/d;)V
    .locals 0

    invoke-static {p0}, Lcom/android/camera/module/Camera2Module;->lambda$handleMessage$60(LR6/d;)V

    return-void
.end method

.method public static synthetic Tp(Lcom/android/camera/module/Camera2Module;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->lambda$handleZslSoundAndAnim$7()V

    return-void
.end method

.method public static synthetic Ui(LR6/l1;)V
    .locals 0

    invoke-static {p0}, Lcom/android/camera/module/Camera2Module;->lambda$setRemoteCapture$54(LR6/l1;)V

    return-void
.end method

.method public static synthetic Ur(LR6/n1;)V
    .locals 0

    invoke-static {p0}, Lcom/android/camera/module/Camera2Module;->lambda$tryRemoveCountDownMessage$14(LR6/n1;)V

    return-void
.end method

.method public static synthetic Vm(Lcom/android/camera/module/Camera2Module;[BII)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/android/camera/module/Camera2Module;->lambda$onPreviewPixelsRead$19([BII)V

    return-void
.end method

.method public static synthetic Xq()V
    .locals 0

    invoke-static {}, Lcom/android/camera/module/Camera2Module;->lambda$onCaptureCompleted$22()V

    return-void
.end method

.method public static synthetic Yi(Lcom/android/camera/module/Camera2Module;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->lambda$setFrameAvailable$13()V

    return-void
.end method

.method public static synthetic access$000(Lcom/android/camera/module/Camera2Module;)Z
    .locals 0

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->needBlockQuickShot()Z

    move-result p0

    return p0
.end method

.method public static synthetic access$100(Lcom/android/camera/module/Camera2Module;)Z
    .locals 0

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->needBlockQuickShot()Z

    move-result p0

    return p0
.end method

.method public static synthetic access$201(Lcom/android/camera/module/Camera2Module;D)Z
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/android/camera/module/y;->onDeviceKeepMoving(D)Z

    move-result p0

    return p0
.end method

.method private appendCacheImageDecoder(LMr/i;)V
    .locals 2
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "!isSupportMIVI2"
        type = 0x0
    .end annotation

    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mSupportAnchorFrameAsThumbnail:Z

    if-eqz v0, :cond_1

    const/16 v0, 0x10

    filled-new-array {v0}, [I

    move-result-object v0

    invoke-virtual {p1, v0}, LMr/i;->a([I)V

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->K0()Ll9/h0;

    move-result-object p1

    iget-object p1, p1, Ll9/h0;->a:Ll9/i0;

    iget v0, p1, Ll9/i0;->Z:I

    const/16 v1, 0x15

    if-le v1, v0, :cond_0

    iput v1, p1, Ll9/i0;->Z:I

    :cond_0
    sget-object p1, Lcom/xiaomi/camera/rx/CameraSchedulers;->sCameraWorkScheduler:Lio/reactivex/v;

    new-instance v0, LBl/l;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1}, LBl/l;-><init>(Ljava/lang/Object;I)V

    invoke-static {p1, v0}, LL4/s;->i(Lio/reactivex/v;Ljava/lang/Runnable;)Lio/reactivex/disposables/c;

    :cond_1
    return-void
.end method

.method private boostCameraForCapture()V
    .locals 1
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportCameraBoostByMode"
        type = 0x0
    .end annotation

    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    iget-object v0, v0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v0}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->k2()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget p0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v0, 0xa3

    if-eq p0, v0, :cond_2

    const/16 v0, 0xa7

    if-eq p0, v0, :cond_2

    const/16 v0, 0xaf

    if-eq p0, v0, :cond_2

    const/16 v0, 0xe7

    if-eq p0, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x5

    invoke-static {p0}, LQh/h;->b(I)V

    return-void

    :cond_2
    invoke-static {}, Lcom/android/camera/data/data/r;->E()Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x4

    invoke-static {p0}, LQh/h;->b(I)V

    :cond_3
    :goto_0
    return-void
.end method

.method private calcScreenFiredDelayTime()I
    .locals 1
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isNeedIncreaseBrightnessWithHalo"
        type = 0x0
    .end annotation

    sget-boolean p0, LPe/c;->j:Z

    sget-object p0, LPe/c$b;->a:LPe/c;

    invoke-virtual {p0}, LPe/c;->s()I

    move-result v0

    invoke-virtual {p0}, LPe/c;->n0()V

    return v0
.end method

.method private changeDefaultAlgo(Ll9/B1;ZI)V
    .locals 1
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isMfAutoMfnrSupported"
        type = 0x0
    .end annotation

    new-instance v0, Ll9/B1$a$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-boolean p2, v0, Ll9/B1$a$a;->b:Z

    iput p3, v0, Ll9/B1$a$a;->a:I

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isZslPreferred()Z

    move-result p0

    iput-boolean p0, p1, Ll9/B1;->c:Z

    const/4 p0, 0x0

    iput p0, p1, Ll9/B1;->a:I

    const/4 p2, 0x1

    iput p2, p1, Ll9/B1;->f:I

    iput p0, p1, Ll9/B1;->e:I

    iget-object p0, p1, Ll9/B1;->g:Ll9/B1$a;

    iput p2, p0, Ll9/B1$a;->c:I

    iput p2, p0, Ll9/B1$a;->d:I

    iput-object v0, p0, Ll9/B1$a;->R:Ll9/B1$a$a;

    return-void
.end method

.method private changeDefaultAlgoIfNeeded(Ll9/B1;)V
    .locals 0
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isMfAutoMfnrSupported"
        type = 0x0
    .end annotation

    if-eqz p1, :cond_1

    iget p0, p1, Ll9/B1;->h:I

    const/4 p1, 0x2

    if-eq p0, p1, :cond_0

    goto :goto_0

    :cond_0
    sget-boolean p0, LPe/c;->j:Z

    sget-object p0, LPe/c$b;->a:LPe/c;

    iget-object p0, p0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_1
    :goto_0
    return-void
.end method

.method private checkCaptureStartDeparted(LSh/u;)Z
    .locals 4
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    invoke-virtual {p0}, Lcom/android/camera/module/y;->isDeparted()Z

    move-result p0

    const/4 v0, 0x1

    if-eqz p0, :cond_1

    invoke-static {}, LPe/c;->l0()Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "onCaptureStart: departed"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "Camera2Module"

    invoke-static {v3, p0, v2}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object p0, LPe/c$b;->a:LPe/c;

    invoke-virtual {p0}, LPe/c;->P2()Z

    move-result p0

    if-eqz p0, :cond_0

    iget-object p0, p1, LSh/u;->g:LSh/v;

    iput-boolean v0, p0, LSh/v;->h:Z

    :cond_0
    iget-object p0, p1, LSh/u;->j:LSh/C;

    iput-boolean v0, p0, LSh/C;->q:Z

    return v1

    :cond_1
    return v0
.end method

.method private checkEffectIdForHdrColorRep(I)Z
    .locals 1
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportHighDynamicColorRepFromFilter"
        type = 0x2
    .end annotation

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mHdrColorReproduction:Lm6/d;

    const/4 v0, 0x1

    if-eqz p0, :cond_1

    iget-boolean p0, p0, Lm6/d;->a:Z

    if-eqz p0, :cond_1

    sget-boolean p0, LPe/c;->j:Z

    sget-object p0, LPe/c$b;->a:LPe/c;

    invoke-virtual {p0}, LPe/c;->i1()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p0, Lo3/d;->d:Lo3/d;

    const/16 p0, 0xf4

    invoke-static {v0, p0}, Li3/b;->c(II)I

    move-result p0

    if-eq p1, p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    return v0
.end method

.method private checkFlatSelfieFrontMirror()Z
    .locals 1

    invoke-static {}, Lcom/android/camera/data/data/k;->x0()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isFrontMirror()Z

    move-result p0

    return p0

    :cond_0
    invoke-static {}, Ls4/e;->c()Ls4/e;

    move-result-object v0

    invoke-virtual {v0}, Ls4/e;->e()Z

    move-result v0

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isFrontMirror()Z

    move-result p0

    if-eq v0, p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private checkMoreFrameCaptureLockAFAE(Z)V
    .locals 1
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "supportMoreFrameCaptureLockAFAE"
        type = 0x0
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->checkMoreFrameCaptureLockAFAE()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    .line 3
    iget-object p0, p0, Ll9/h0;->a:Ll9/i0;

    .line 4
    iput-boolean p1, p0, Ll9/i0;->x2:Z

    :cond_0
    return-void
.end method

.method private checkPreviewPixelsRead([BII)Z
    .locals 5
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    iget-object v0, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v0}, Lk6/g;->b()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/android/camera/module/y;->isDeviceAndModuleAlive()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v0, v0, Lw6/b;->e:Z

    const/4 v2, 0x1

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mEnableShot2Gallery:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mSupportAnchorFrame:Z

    if-eqz v0, :cond_2

    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v0

    check-cast v0, Lk6/a;

    iget-boolean v0, v0, Lk6/a;->i:Z

    if-eqz v0, :cond_5

    :cond_2
    invoke-static {}, LK2/e;->E()Z

    move-result v0

    if-eqz v0, :cond_3

    move v3, v1

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/android/camera/module/y;->mAppStateMgr:Lk6/b;

    check-cast v0, Lk6/a;

    iget v3, v0, Lk6/a;->p:I

    iget v0, v0, Lk6/a;->h:I

    sub-int/2addr v3, v0

    :goto_0
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->b0()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isFrontMirror()Z

    move-result v0

    if-nez v0, :cond_4

    move v0, v2

    goto :goto_1

    :cond_4
    move v0, v1

    :goto_1
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    const/4 p1, 0x0

    invoke-static {p1, p2, v3, v0}, LE1/c5;->d(Landroid/net/Uri;Landroid/graphics/Bitmap;IZ)LE1/c5;

    move-result-object p1

    iput-boolean v2, p1, LE1/c5;->d:Z

    iget-object p2, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {p2, p1, v2, v2}, Lcom/android/camera/module/f0;->qa(LE1/c5;ZZ)V

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->T()Ll9/a;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    invoke-virtual {p0, p1}, Ll9/a;->i0(I)V

    return v1

    :cond_5
    return v2

    :cond_6
    :goto_2
    new-array p0, v1, [Ljava/lang/Object;

    const-string p1, "Camera2Module"

    const-string p2, "onPreviewPixelsRead: module is dead"

    invoke-static {p1, p2, p0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v1
.end method

.method public static synthetic ci(Lcom/android/camera/module/Camera2Module;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->lambda$doLaterReleaseCheckTexture$15()V

    return-void
.end method

.method public static synthetic ck(Lcom/android/camera/module/Camera2Module;JIILjava/lang/String;Lrh/a;)V
    .locals 8

    const/4 v5, 0x0

    move-object v0, p0

    move-wide v1, p1

    move v3, p3

    move v4, p4

    move-object v6, p5

    move-object v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/android/camera/module/Camera2Module;->lambda$appendCacheImageDecoder$16(JII[ILjava/lang/String;Lrh/a;)V

    return-void
.end method

.method private computeBlockSnap()Z
    .locals 8
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ll9/a;->Z()Z

    move-result v2

    if-nez v2, :cond_0

    const-string p0, "SessionNotReady"

    sput-object p0, LL7/l;->n:Ljava/lang/String;

    return v1

    :cond_0
    sget-boolean v2, LPe/c;->j:Z

    sget-object v2, LPe/c$b;->a:LPe/c;

    iget-object v3, v2, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v3, 0x3

    invoke-direct {p0, v0, v3}, Lcom/android/camera/module/Camera2Module;->isCloudWatermarkProcessing(Ll9/a;I)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "CloudWatermarkProcessing"

    sput-object p0, LL7/l;->n:Ljava/lang/String;

    return v1

    :cond_1
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->isSnapshotInProgress()Z

    move-result v0

    const-string v3, "Camera2Module"

    const/4 v4, 0x0

    if-eqz v0, :cond_2

    const-string p0, "isBlockSnap: snapshot is in progress"

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v3, p0, v0}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p0, "SnapshotInProgress"

    sput-object p0, LL7/l;->n:Ljava/lang/String;

    return v1

    :cond_2
    iget-object v0, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v0}, Lk6/g;->s()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "isBlockSnap: paused"

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v3, p0, v0}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p0, "Paused"

    sput-object p0, LL7/l;->n:Ljava/lang/String;

    return v1

    :cond_3
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->t0()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p0, "isBlockSnap: isTargetZooming"

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v3, p0, v0}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p0, "TargetZooming"

    sput-object p0, LL7/l;->n:Ljava/lang/String;

    return v1

    :cond_4
    iget-object v0, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v0}, Lk6/g;->K()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p0, "isBlockSnap: zooming"

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v3, p0, v0}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p0, "Zooming"

    sput-object p0, LL7/l;->n:Ljava/lang/String;

    return v1

    :cond_5
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->r0()Z

    move-result v0

    if-eqz v0, :cond_6

    const-string p0, "isBlockSnap: camera sensor processed"

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v3, p0, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p0, "SensorProcessed"

    sput-object p0, LL7/l;->n:Ljava/lang/String;

    return v1

    :cond_6
    sget-object v0, LO6/i$a;->a:LO6/i;

    const-class v5, Lh5/L;

    invoke-virtual {v0, v5}, LO6/i;->d(Ljava/lang/Class;)Ljava/util/Optional;

    move-result-object v0

    const-string v5, "getAttachProtocol2(...)"

    invoke-static {v0, v5}, Lxv/l;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, LH3/n;

    const/4 v6, 0x2

    invoke-direct {v5, v6}, LH3/n;-><init>(I)V

    invoke-virtual {v0, v5}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v5}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_7

    const-string p0, "isBlockSnap: SmartCompositionCropState is zooming."

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v3, p0, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v1

    :cond_7
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->needKeepCoverView()Z

    move-result v0

    if-eqz v0, :cond_8

    const-string p0, "isBlockSnap: isKeptBitmapTexture"

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v3, p0, v0}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p0, "KeepCoverView"

    sput-object p0, LL7/l;->n:Ljava/lang/String;

    return v1

    :cond_8
    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget-boolean v0, v0, Lm6/t;->d:Z

    if-eqz v0, :cond_9

    const-string p0, "isBlockSnap: multiSnap"

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v3, p0, v0}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p0, "MultiSnap"

    sput-object p0, LL7/l;->n:Ljava/lang/String;

    return v1

    :cond_9
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->w0()I

    move-result v0

    if-nez v0, :cond_a

    const-string p0, "isBlockSnap: getCameraState() = CameraStateConstant.PREVIEW_STOPPED"

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v3, p0, v0}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p0, "PreviewStopped"

    sput-object p0, LL7/l;->n:Ljava/lang/String;

    return v1

    :cond_a
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    invoke-static {v0}, Lcom/android/camera/module/Camera2Module;->shouldShotOneByOne(Ll9/a;)Z

    move-result v0

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isCaptureWillCostHugeMemory()Z

    move-result v6

    or-int/2addr v0, v6

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isParallelSessionEnable()Z

    move-result v6

    if-eqz v6, :cond_b

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, LMp/g$c;->a:LMp/g;

    invoke-virtual {v0}, LMp/g;->a()LMp/g$b;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    new-instance v6, LE1/j;

    const/16 v7, 0x9

    invoke-direct {v6, v7}, LE1/j;-><init>(I)V

    invoke-virtual {v0, v6}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "isBlockSnap: shooting super night or shooting with huge memory, then discard snap"

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v3, p0, v0}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p0, "OneByOneCapture"

    sput-object p0, LL7/l;->n:Ljava/lang/String;

    return v1

    :cond_b
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isQueueFull()Z

    move-result v0

    if-eqz v0, :cond_c

    const-string p0, "isBlockSnap: queue is full"

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v3, p0, v0}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p0, "QueueFull"

    sput-object p0, LL7/l;->n:Ljava/lang/String;

    return v1

    :cond_c
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->isTransitQueueFull()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string p0, "isBlockSnap:friend mode transitQueue is full"

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v3, p0, v0}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p0, "TransitQueueFull"

    sput-object p0, LL7/l;->n:Ljava/lang/String;

    return v1

    :cond_d
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-virtual {v2}, LPe/c;->K2()Z

    move-result v5

    if-nez v5, :cond_e

    iget-object v5, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {v5}, LE1/h4;->a()Z

    move-result v5

    if-eqz v5, :cond_e

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->isHighQualityQuickShotSupport()Z

    move-result v5

    if-nez v5, :cond_e

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->shouldEnableMfHdrQuickShot()Z

    move-result v5

    if-nez v5, :cond_e

    move v5, v1

    goto :goto_0

    :cond_e
    move v5, v4

    :goto_0
    invoke-virtual {v0, v5}, Ll9/a;->N(Z)Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->getPreviewSnapParam()Ll9/B1$a;

    move-result-object v5

    invoke-interface {v0, v5}, Lk6/k;->G0(Ll9/B1$a;)Z

    move-result v0

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->getPreviewSnapParam()Ll9/B1$a;

    invoke-interface {v0}, Lk6/k;->t()Z

    move-result v0

    if-nez v0, :cond_f

    invoke-virtual {v2}, LPe/c;->s1()V

    const-string p0, "isBlockSnap: mCamera2Device\'s boolean is true"

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v3, p0, v0}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p0, "Camera2Device"

    sput-object p0, LL7/l;->n:Ljava/lang/String;

    return v1

    :cond_f
    invoke-static {}, LPe/c;->l0()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {}, Lcom/xiaomi/camera/mivi/MIVICaptureManager;->isSnapshotAvailable()Z

    move-result v0

    if-nez v0, :cond_10

    const-string p0, "isBlockSnap: mivi queue is full"

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v3, p0, v0}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p0, "MiviQueueFull"

    sput-object p0, LL7/l;->n:Ljava/lang/String;

    return v1

    :cond_10
    invoke-virtual {p0}, Lcom/android/camera/module/y;->isInCountDown()Z

    move-result v0

    if-eqz v0, :cond_11

    const-string p0, "isBlockSnap: counting down"

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v3, p0, v0}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p0, "CountingDown"

    sput-object p0, LL7/l;->n:Ljava/lang/String;

    return v1

    :cond_11
    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->needWaitSaveFinish()Z

    move-result v0

    if-eqz v0, :cond_12

    const-string p0, "isBlockSnap: waiting save finish"

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v3, p0, v0}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p0, "WaitSaveFinish"

    sput-object p0, LL7/l;->n:Ljava/lang/String;

    return v1

    :cond_12
    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v5, v0, Lw6/b;->e:Z

    if-eqz v5, :cond_13

    iget-object v5, v0, Lw6/b;->c:Ljava/lang/Object;

    monitor-enter v5

    :try_start_0
    iget-boolean v0, v0, Lw6/b;->b:Z

    monitor-exit v5

    goto :goto_1

    :catchall_0
    move-exception p0

    monitor-exit v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_13
    move v0, v1

    :goto_1
    if-nez v0, :cond_14

    const-string p0, "isBlockSnap: parallel session hasn\'t been configured"

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v3, p0, v0}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p0, "ParallelSessionNotConfigured"

    sput-object p0, LL7/l;->n:Ljava/lang/String;

    return v1

    :cond_14
    iget-object p0, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    const/16 v0, 0x40

    invoke-virtual {p0, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p0

    if-eqz p0, :cond_15

    const-string p0, "isBlockSnap: has message MSG_RESUME_CAPTURE"

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v3, p0, v0}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p0, "ResumeCapture"

    sput-object p0, LL7/l;->n:Ljava/lang/String;

    return v1

    :cond_15
    invoke-static {}, Lcom/android/camera/data/data/r;->T()Z

    move-result p0

    if-eqz p0, :cond_16

    invoke-static {}, Lcom/xiaomi/camera/mivi/ImagePoolAdapter;->getAllAcquiredImageCount()I

    move-result p0

    iget-object v0, v2, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v0, 0x3c

    if-lt p0, v0, :cond_16

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "isBlockSnap: AlgoImagePool full, count="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/camera/mivi/ImagePoolAdapter;->getAllAcquiredImageCount()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v3, p0, v0}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v1

    :cond_16
    const-string p0, "isBlockSnap: return false"

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v3, p0, v0}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v4
.end method

.method public static synthetic dk(Lcom/android/camera/module/Camera2Module;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->lambda$onCameraOpened$36()V

    return-void
.end method

.method private doKeyShutterLongPress(ILandroid/view/KeyEvent;Z)V
    .locals 1

    invoke-virtual {p0}, Lcom/android/camera/module/y;->isInCountDown()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v0

    invoke-interface {v0}, Lk6/g;->g()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, p1, p2, p3}, Lcom/android/camera/module/Camera2Module;->doShutterLongPressAction(ILandroid/view/KeyEvent;Z)Z

    move-result p2

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object p3

    invoke-interface {p3, p2}, Lk6/g;->C(Z)V

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object p2

    invoke-interface {p2, p1}, Lk6/g;->R(I)V

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object p1

    invoke-interface {p1}, Lk6/g;->g()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/module/Camera2Module;->mCameraAction:Lm6/e;

    iget-boolean p1, p1, Lm6/e;->f:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object p0

    const/4 p1, 0x1

    invoke-interface {p0, p1}, Lk6/g;->C(Z)V

    :cond_0
    return-void
.end method

.method private doKeyShutterSnap(ILandroid/view/KeyEvent;)V
    .locals 4

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v0

    iget-boolean v0, v0, Lv2/E0;->C:Z

    if-eqz v0, :cond_0

    invoke-static {}, LR6/l1;->a()Ljava/util/Optional;

    move-result-object p0

    new-instance p1, LE1/b3;

    const/16 p2, 0xa

    invoke-direct {p1, p2}, LE1/b3;-><init>(I)V

    invoke-virtual {p0, p1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void

    :cond_0
    invoke-static {}, Lg2/a;->h()Lt2/j;

    move-result-object v0

    const-class v1, Lx7/b;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx7/b;

    sget-boolean v1, LPe/c;->j:Z

    sget-object v1, LPe/c$b;->a:LPe/c;

    iget-object v1, v1, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v1}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->o4()Z

    move-result v1

    const-string v2, "Camera2Module"

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    invoke-static {}, LV6/g;->c()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "onSnapClick: down capturing"

    new-array v1, v3, [Ljava/lang/Object;

    invoke-static {v2, v0, v1}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    invoke-static {}, LV6/g;->a()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Lx7/b;->b()Z

    move-result v0

    if-nez v0, :cond_3

    const-string p0, "onSnapClick: down block snap"

    new-array p1, v3, [Ljava/lang/Object;

    invoke-static {v2, p0, p1}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_2
    invoke-static {}, LV6/g;->a()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Lx7/b;->b()Z

    move-result v0

    if-nez v0, :cond_3

    const-string p0, "onSnapClick: block snap"

    new-array p1, v3, [Ljava/lang/Object;

    invoke-static {v2, p0, p1}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mCameraAction:Lm6/e;

    invoke-virtual {v0, p1}, Lm6/e;->onShutterButtonClick(I)Z

    invoke-virtual {p0, p2, v3, p1}, Lcom/android/camera/module/y;->trackKeyShutterEvent(Landroid/view/KeyEvent;ZI)V

    return-void
.end method

.method private doLaterReleaseCheckTexture()V
    .locals 3
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    invoke-virtual {p0}, Lcom/android/camera/module/y;->isTextureExpired()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Camera2Module"

    const-string v2, "doLaterReleaseIfNeed: surfaceTexture expired, restartModule"

    invoke-static {v1, v2, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    new-instance v1, LBx/g;

    const/4 v2, 0x3

    invoke-direct {v1, p0, v2}, LBx/g;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method private doLogSystemCheck()V
    .locals 3
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v0

    check-cast v0, Lk6/a;

    iget-boolean v0, v0, Lk6/a;->o:Z

    if-eqz v0, :cond_0

    invoke-static {}, LG6/u;->i()LG6/u;

    move-result-object v1

    sget-object v2, LG6/a;->e0:LG6/a;

    invoke-virtual {v1, v2}, LG6/u;->s(LG6/a;)V

    :cond_0
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->showPostCaptureAlert()V

    if-eqz v0, :cond_1

    invoke-static {}, LG6/u;->i()LG6/u;

    move-result-object p0

    sget-object v0, LG6/a;->e0:LG6/a;

    filled-new-array {v0}, [LG6/a;

    move-result-object v0

    invoke-virtual {p0, v0}, LG6/u;->t([LG6/a;)J

    :cond_1
    return-void
.end method

.method private doShutterLongPressAction(ILandroid/view/KeyEvent;Z)Z
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p3, :cond_2

    invoke-static {}, LR6/b1;->a()Ljava/util/Optional;

    move-result-object p3

    new-instance v2, LH4/a;

    const/16 v3, 0x8

    invoke-direct {v2, v3}, LH4/a;-><init>(I)V

    invoke-virtual {p3, v2}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p3

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p3, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-static {}, LR6/b1;->a()Ljava/util/Optional;

    move-result-object p3

    new-instance v3, LE1/A;

    const/4 v4, 0x2

    invoke-direct {v3, v4}, LE1/A;-><init>(I)V

    invoke-virtual {p3, v3}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p3

    invoke-virtual {p3, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-eqz p3, :cond_1

    iget-object p3, p0, Lcom/android/camera/module/Camera2Module;->mCameraAction:Lm6/e;

    invoke-interface {p3}, LR6/s;->onShutterDragging()Z

    move-result p3

    if-eqz p3, :cond_0

    if-eqz p2, :cond_0

    invoke-virtual {p0, p2, v1, p1}, Lcom/android/camera/module/y;->trackKeyShutterEvent(Landroid/view/KeyEvent;ZI)V

    :cond_0
    return p3

    :cond_1
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p3

    if-nez p3, :cond_4

    invoke-static {}, LR6/n1;->a()Ljava/util/Optional;

    move-result-object p3

    new-instance v1, LJ4/B;

    const/4 v2, 0x7

    invoke-direct {v1, v2}, LJ4/B;-><init>(I)V

    invoke-virtual {p3, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    invoke-direct {p0, p1, p2}, Lcom/android/camera/module/Camera2Module;->doKeyShutterSnap(ILandroid/view/KeyEvent;)V

    return v0

    :cond_2
    invoke-static {v0}, Lcom/android/camera/data/data/A;->B(Z)Ljava/lang/String;

    move-result-object p2

    invoke-static {}, Lcom/xiaomi/camera/basic/Global;->getContext()Landroid/content/Context;

    move-result-object p3

    const v2, 0x7f140ff2

    invoke-virtual {p3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {}, Lcom/xiaomi/camera/basic/Global;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f140ff0

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x14

    if-ne p1, v3, :cond_3

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v2

    check-cast v2, Lk6/a;

    iget-boolean v2, v2, Lk6/a;->i:Z

    if-eqz v2, :cond_3

    iget-object p0, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    const/4 p1, 0x2

    const/16 p2, 0xa0

    invoke-interface {p0, p1, p2}, LR6/l1;->Wc(II)V

    return v1

    :cond_3
    if-ne p1, v3, :cond_5

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    :cond_4
    return v0

    :cond_5
    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mCameraAction:Lm6/e;

    invoke-virtual {p0}, Lm6/e;->onShutterButtonLongClick()Z

    move-result p0

    return p0
.end method

.method public static synthetic ds(Lcom/android/camera/module/Camera2Module;Landroid/os/Message;LR6/E;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/camera/module/Camera2Module;->lambda$handleMessage$59(Landroid/os/Message;LR6/E;)V

    return-void
.end method

.method public static synthetic eh(Lcom/android/camera/module/Camera2Module;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->lambda$onShutter$29()V

    return-void
.end method

.method public static synthetic ei(Lcom/android/camera/module/Camera2Module;LR6/v0;)[Landroid/graphics/RectF;
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/camera/module/Camera2Module;->lambda$prepareNormalCapture$3(LR6/v0;)[Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic el(Lcom/android/camera/module/Camera2Module;Ll9/x1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/camera/module/Camera2Module;->lambda$onShutter$31(Ll9/x1;)V

    return-void
.end method

.method private enableFrontMFNR()Z
    .locals 3

    sget-boolean v0, LPe/d;->i:Z

    if-eqz v0, :cond_0

    sget-boolean p0, LPe/c;->j:Z

    sget-object p0, LPe/c$b;->a:LPe/c;

    iget-object v0, p0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v0}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->x2()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object p0, p0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {p0}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->z1()Z

    move-result p0

    if-eqz p0, :cond_7

    goto :goto_0

    :cond_0
    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    iget-object v1, v0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v1}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->x2()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    iget v1, p0, Lcom/android/camera/module/y;->mOperatingMode:I

    const v2, 0x8005

    if-ne v1, v2, :cond_2

    goto :goto_0

    :cond_2
    iget-object v0, v0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v1, v0, L迓迟违辞违这辞返迕迆这迓迕辞迈这近迟违这辞迳迟违违迟连迳这迆这;

    if-eqz v1, :cond_4

    iget v1, p0, Lcom/android/camera/module/y;->mOperatingMode:I

    const v2, 0x8002

    if-ne v1, v2, :cond_3

    goto :goto_0

    :cond_3
    const v2, 0x9000

    if-ne v1, v2, :cond_4

    goto :goto_0

    :cond_4
    invoke-virtual {v0}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->z1()Z

    move-result v1

    if-eqz v1, :cond_7

    iget v1, p0, Lcom/android/camera/module/y;->mOperatingMode:I

    const v2, 0x9001

    if-ne v1, v2, :cond_5

    goto :goto_0

    :cond_5
    const v2, 0x9003

    if-ne v1, v2, :cond_6

    invoke-virtual {v0}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->W3()Z

    move-result p0

    return p0

    :cond_6
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->b0()Z

    move-result v0

    if-eqz v0, :cond_7

    iget p0, p0, Lcom/android/camera/module/y;->mOperatingMode:I

    const v0, 0x9005

    if-ne p0, v0, :cond_7

    :goto_0
    const/4 p0, 0x1

    return p0

    :cond_7
    :goto_1
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic es(LR6/v0;)V
    .locals 0

    invoke-static {p0}, Lcom/android/camera/module/Camera2Module;->lambda$hidePostCaptureAlert$55(LR6/v0;)V

    return-void
.end method

.method public static bridge synthetic fs(Lcom/android/camera/module/Camera2Module;)I
    .locals 0

    iget p0, p0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    return p0
.end method

.method private genPreviewSurface()Landroid/view/Surface;
    .locals 3

    iget-object v0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "startPreview: surfaceTexture = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {v1}, Lcom/android/camera/module/f0;->D0()LWu/e;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Camera2Module"

    invoke-static {v1, v0}, Lcom/android/camera/log/LogK;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {v0}, Lcom/android/camera/module/f0;->D0()LWu/e;

    move-result-object v0

    invoke-interface {v0}, LWu/e;->g()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    iget-object v1, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {v1}, Lcom/android/camera/module/f0;->v()J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Lk6/g;->N(J)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string/jumbo v2, "startPreview: surfaceTexture unavailable!!!!"

    invoke-static {v1, v2, v0}, Lcom/android/camera/log/Log;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    iget-object p0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {p0}, Lcom/android/camera/module/f0;->D0()LWu/e;

    move-result-object p0

    invoke-interface {p0}, LWu/e;->h()Landroid/view/Surface;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private generateDecoderParams()Lhi/f;
    .locals 5

    invoke-static {}, Lv6/f;->R()Lv6/f;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->n0()I

    move-result v1

    invoke-virtual {v0, v1}, Lv6/f;->M(I)Ll9/h;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {v0}, LAp/a;->a(Ll9/h;)I

    move-result v1

    goto :goto_0

    :cond_0
    const/16 v1, 0x5a

    :goto_0
    new-instance v2, Lhi/f;

    new-instance v3, LBn/y;

    const/4 v4, 0x3

    invoke-direct {v3, p0, v4}, LBn/y;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result p0

    invoke-static {p0}, Lcom/android/camera/data/data/I;->B(I)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {v0}, Ll9/i;->s0(Ll9/h;)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    invoke-static {}, Lcom/android/camera/data/data/I;->f()Landroid/graphics/Rect;

    move-result-object v0

    sget-object v4, LPe/c$b;->a:LPe/c;

    invoke-virtual {v4}, LPe/c;->b1()V

    invoke-direct {v2, v3, v1, p0, v0}, Lhi/f;-><init>(Lwv/a;IZLandroid/graphics/Rect;)V

    return-object v2
.end method

.method private getCalibrationDataFileName(I)Ljava/lang/String;
    .locals 0
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "!isSupportMIVI2"
        type = 0x0
    .end annotation

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->b0()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "front_dual_camera_caldata.bin"

    return-object p0

    :cond_0
    invoke-static {}, Lv6/f;->R()Lv6/f;

    move-result-object p0

    invoke-virtual {p0}, Lv6/f;->d()I

    move-result p0

    if-ne p1, p0, :cond_1

    const-string p0, "back_dual_camera_caldata_wu.bin"

    return-object p0

    :cond_1
    const-string p0, "back_dual_camera_caldata.bin"

    return-object p0
.end method

.method private getCaptureAlgoStatus()LCq/a;
    .locals 5

    new-instance v0, LCq/a;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v2, 0x1

    iput v2, v0, LCq/a;->a:I

    iput-object v1, v0, LCq/a;->b:Ljava/util/HashMap;

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->isNightOn()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "night"

    invoke-virtual {v1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v3

    invoke-static {v3}, Lcom/android/camera/data/data/r;->U(I)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "livephoto"

    invoke-virtual {v1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->getSmartScene()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    const-string v4, "null"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->isUltraPixelOn()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string/jumbo v4, "ultraPixel"

    invoke-virtual {v1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->isHdrOn()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "hdr"

    invoke-virtual {v1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->isSuperMoonOn()Z

    move-result p0

    if-eqz p0, :cond_5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string v2, "moon"

    invoke-virtual {v1, v2, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    return-object v0
.end method

.method private getFocusRect()Landroid/graphics/Rect;
    .locals 2

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object p0

    const-class v0, Lv2/G0;

    invoke-virtual {p0, v0}, LXh/b;->u(Ljava/lang/Class;)Ljava/util/Optional;

    move-result-object p0

    new-instance v0, LMr/b;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, LMr/b;-><init>(I)V

    invoke-virtual {p0, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v1, 0x2

    if-eq p0, v1, :cond_0

    const/4 v1, 0x4

    if-eq p0, v1, :cond_0

    invoke-static {v0}, LK2/b;->o(I)Landroid/graphics/Rect;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {p0}, LK2/b;->o(I)Landroid/graphics/Rect;

    move-result-object p0

    return-object p0
.end method

.method private getHandGestureDecoderFactory()Lgi/c;
    .locals 3
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isFoldingPhone"
        type = 0x0
    .end annotation

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mHandGestureDecoderFactory:Lgi/c;

    if-nez v0, :cond_0

    new-instance v0, Lgi/c;

    new-instance v1, Lcom/android/camera/module/C;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/android/camera/module/C;-><init>(I)V

    invoke-direct {v0, v1}, Lgi/c;-><init>(Lcom/android/camera/module/C;)V

    iput-object v0, p0, Lcom/android/camera/module/Camera2Module;->mHandGestureDecoderFactory:Lgi/c;

    :cond_0
    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mHandGestureDecoderFactory:Lgi/c;

    return-object p0
.end method

.method private getParallelTaskDataParameter(LSh/u;IILandroid/util/Size;Landroid/util/Size;I)LSh/u;
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p5

    invoke-virtual {v1, v3}, LSh/u;->G(Landroid/util/Size;)V

    iget-object v3, v1, LSh/u;->a:LSh/D;

    move/from16 v4, p3

    iput v4, v3, LSh/D;->j:I

    iget-object v5, v1, LSh/u;->g:LSh/v;

    move-object/from16 v6, p4

    iput-object v6, v5, LSh/v;->s:Landroid/util/Size;

    iget-object v6, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v6}, Lk6/k;->a()Landroid/util/Size;

    move-result-object v6

    iget-object v7, v1, LSh/u;->b:LSh/a;

    iput-object v6, v7, LSh/a;->b:Landroid/util/Size;

    const/4 v6, 0x1

    iget-object v8, v1, LSh/u;->h:LSh/x;

    if-eq v2, v6, :cond_0

    const/16 v9, 0xe

    if-eq v2, v9, :cond_0

    const/16 v9, 0x14

    if-eq v2, v9, :cond_0

    const/16 v9, 0x65

    if-ne v2, v9, :cond_1

    :cond_0
    iget-object v2, v0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v2, v2, Lm6/m;->y:Landroid/util/Size;

    if-eqz v2, :cond_1

    iget v9, v0, Lcom/android/camera/module/Camera2Module;->mRawCallbackType:I

    if-ne v9, v6, :cond_1

    iget v9, v0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v10, 0xa7

    if-ne v9, v10, :cond_1

    invoke-virtual {v2}, Landroid/util/Size;->getWidth()I

    move-result v2

    iget-object v9, v0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v9, v9, Lm6/m;->y:Landroid/util/Size;

    invoke-virtual {v9}, Landroid/util/Size;->getHeight()I

    move-result v9

    new-instance v10, Landroid/util/Size;

    invoke-direct {v10, v2, v9}, Landroid/util/Size;-><init>(II)V

    iput-object v10, v8, LSh/x;->f:Landroid/util/Size;

    goto :goto_0

    :cond_1
    iget-object v2, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->c()Ll9/h;

    move-result-object v2

    iget v9, v0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v9, v2}, Lcom/android/camera/data/data/r;->q0(ILl9/h;)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->c()Ll9/h;

    move-result-object v2

    invoke-static {v2}, Ll9/i;->L3(Ll9/h;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget v2, v0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v2}, Lcom/android/camera/data/data/r;->b0(I)Z

    move-result v2

    if-eqz v2, :cond_3

    :cond_2
    iget-object v2, v0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v2, v2, Lm6/m;->y:Landroid/util/Size;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Landroid/util/Size;->getWidth()I

    move-result v2

    iget-object v9, v0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v9, v9, Lm6/m;->y:Landroid/util/Size;

    invoke-virtual {v9}, Landroid/util/Size;->getHeight()I

    move-result v9

    new-instance v10, Landroid/util/Size;

    invoke-direct {v10, v2, v9}, Landroid/util/Size;-><init>(II)V

    iput-object v10, v8, LSh/x;->f:Landroid/util/Size;

    :cond_3
    :goto_0
    iget-object v2, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->c()Ll9/h;

    move-result-object v2

    invoke-static {v2}, Ll9/i;->C4(Ll9/h;)Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-static {v4}, LSa/b;->c(I)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-static {}, Lcom/android/camera/data/data/r;->m0()Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->c()Ll9/h;

    move-result-object v2

    invoke-static {v2}, Ll9/i;->i1(Ll9/h;)Z

    move-result v2

    if-nez v2, :cond_5

    :cond_4
    move v2, v6

    goto :goto_1

    :cond_5
    const/4 v2, 0x0

    :goto_1
    iput-boolean v2, v7, LSh/a;->c:Z

    iget-object v2, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->c()Ll9/h;

    move-result-object v2

    invoke-static {v2}, Ll9/i;->d3(Ll9/h;)Z

    move-result v2

    iput-boolean v2, v5, LSh/v;->u:Z

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/xiaomi/camera/effect/EffectController;->n()I

    move-result v4

    invoke-static {}, Lcom/xiaomi/camera/basic/Global;->getApplication()Landroid/app/Application;

    move-result-object v9

    invoke-virtual {v2, v9, v4}, Lcom/xiaomi/camera/effect/EffectController;->r(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v9

    invoke-virtual {v9}, Lcom/xiaomi/camera/effect/EffectController;->B()I

    move-result v9

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v10

    invoke-virtual {v10}, Lcom/xiaomi/camera/effect/EffectController;->g()I

    move-result v10

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v11

    invoke-virtual {v11}, Lcom/xiaomi/camera/effect/EffectController;->f()I

    move-result v11

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v12

    invoke-virtual {v12}, Lcom/xiaomi/camera/effect/EffectController;->t()I

    move-result v12

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v13

    invoke-virtual {v13}, Lcom/xiaomi/camera/effect/EffectController;->C()I

    move-result v13

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v14

    invoke-virtual {v14}, Lcom/xiaomi/camera/effect/EffectController;->z()I

    move-result v14

    iget-object v15, v0, Lcom/android/camera/module/y;->mAppStateMgr:Lk6/b;

    check-cast v15, Lk6/a;

    iget v15, v15, Lk6/a;->c:I

    const/16 p2, 0x0

    const/4 v8, -0x1

    if-ne v8, v15, :cond_6

    move/from16 v15, p2

    :cond_6
    iget-object v8, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v8}, Lk6/k;->A()I

    move-result v8

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v6

    move-object/from16 p5, v5

    const-class v5, Lv2/a;

    invoke-virtual {v6, v5}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lv2/a;

    if-eqz v5, :cond_7

    invoke-static/range {p2 .. p2}, LU8/d;->c(Z)LGg/T;

    move-result-object v5

    invoke-static {v5}, LAg/e;->c(LGg/T;)Z

    move-result v5

    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object v6

    move/from16 p3, v5

    iget v5, v6, Lu2/V;->u:I

    invoke-virtual {v6, v5}, Lu2/V;->D(I)I

    move-result v5

    const/16 v6, 0xa3

    :cond_7
    invoke-static {}, Lcom/android/camera/data/data/k;->p1()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-static/range {p2 .. p2}, LU8/d;->c(Z)LGg/T;

    move-result-object v5

    invoke-static {v5}, LAg/e;->c(LGg/T;)Z

    move-result v5

    if-eqz v5, :cond_8

    const/4 v5, 0x1

    goto :goto_2

    :cond_8
    move/from16 v5, p2

    :goto_2
    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v6

    move/from16 p3, v8

    const-class v8, Lv2/s0;

    invoke-virtual {v6, v8}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lv2/s0;

    if-eqz v6, :cond_9

    iget-boolean v6, v6, Lv2/s0;->a:Z

    if-eqz v6, :cond_9

    invoke-static {}, Lcom/android/camera/data/data/k;->g1()Z

    move-result v6

    if-eqz v6, :cond_9

    const/4 v6, 0x1

    goto :goto_3

    :cond_9
    move/from16 v6, p2

    :goto_3
    invoke-static/range {p2 .. p2}, LOh/d;->a(Z)Z

    move-result v8

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v16

    move/from16 v17, v6

    move-object/from16 v6, v16

    check-cast v6, Lk6/a;

    iget-object v6, v6, Lk6/a;->q:Landroid/location/Location;

    sget-object v16, LU8/b;->h:LU8/b;

    const/16 v18, 0x0

    move-object/from16 v19, v3

    if-eqz v8, :cond_a

    sget-object v3, LO5/d;->a:LO5/d;

    invoke-virtual {v3, v6}, LO5/d;->h(Landroid/location/Location;)LO5/d$a;

    move-result-object v3

    invoke-static {}, LU8/b;->b()LU8/b;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, LU8/b;->a()Lcom/xiaomi/camera/bean/CloudWmAttribute;

    move-result-object v20

    move-object/from16 v21, v16

    move-object/from16 v16, v3

    move-object/from16 v3, v21

    move-object/from16 v21, v20

    move-object/from16 v20, v6

    move-object/from16 v6, v21

    :goto_4
    move/from16 v21, v15

    goto :goto_5

    :cond_a
    move-object/from16 v20, v6

    move-object/from16 v3, v16

    move-object/from16 v6, v18

    move-object/from16 v16, v6

    goto :goto_4

    :goto_5
    invoke-static {}, Lcom/android/camera/data/data/k;->w0()Z

    move-result v15

    invoke-virtual {v1, v15}, LSh/u;->C(Z)V

    iget-object v15, v1, LSh/u;->d:LSh/f;

    iget-object v15, v15, LSh/f;->l:Ln3/e;

    iput-boolean v5, v15, Ln3/e;->d:Z

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/android/camera/data/data/A;->S0()Z

    move-result v15

    move/from16 v22, v5

    iget-object v5, v1, LSh/u;->l:LSh/G;

    iput-boolean v15, v5, LSh/G;->j:Z

    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object v15

    move-object/from16 v23, v2

    const-string v2, "pref_westcoast_watermark_figure"

    move/from16 v24, v4

    const/4 v4, 0x1

    invoke-virtual {v15, v2, v4}, LXh/a;->j(Ljava/lang/String;I)I

    move-result v2

    iput v2, v5, LSh/G;->k:I

    iput-boolean v8, v5, LSh/G;->e:Z

    iget-object v2, v3, LU8/b;->a:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v2, v5, LSh/G;->f:Ljava/lang/String;

    iget-boolean v2, v3, LU8/b;->b:Z

    iput-boolean v2, v5, LSh/G;->g:Z

    iget-object v2, v3, LU8/b;->f:Ljava/util/List;

    invoke-virtual {v1, v2}, LSh/u;->E(Ljava/util/List;)V

    iget-boolean v2, v3, LU8/b;->c:Z

    iput-boolean v2, v5, LSh/G;->i:Z

    iput-object v6, v5, LSh/G;->v:Lcom/xiaomi/camera/bean/CloudWmAttribute;

    iget-object v2, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->K0()Ll9/h0;

    move-result-object v2

    iget-object v2, v2, Ll9/h0;->a:Ll9/i0;

    move-object v4, v3

    iget-wide v2, v2, Ll9/i0;->y0:J

    iput-wide v2, v7, LSh/a;->e:J

    invoke-direct {v0}, Lcom/android/camera/module/Camera2Module;->checkFlatSelfieFrontMirror()Z

    move-result v2

    iput-boolean v2, v7, LSh/a;->h:Z

    invoke-static {}, LK2/e;->E()Z

    move-result v2

    iput-boolean v2, v5, LSh/G;->l:Z

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/xiaomi/camera/effect/EffectController;->j()I

    move-result v2

    invoke-virtual {v1, v2}, LSh/u;->v(I)V

    invoke-virtual {v1, v9}, LSh/u;->O(I)V

    invoke-virtual {v1, v10}, LSh/u;->Q(I)V

    invoke-virtual {v1, v11}, LSh/u;->I(I)V

    iget-object v2, v1, LSh/u;->d:LSh/f;

    iget-object v2, v2, LSh/f;->k:Ln3/b$a;

    iput v12, v2, Ln3/b$a;->q:I

    iput v13, v2, Ln3/b$a;->j:I

    iput v14, v2, Ln3/b$a;->l:I

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v2

    invoke-virtual {v2, v9}, Lcom/xiaomi/camera/effect/EffectController;->l(I)I

    move-result v2

    invoke-virtual {v1, v2}, LSh/u;->N(I)V

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v2

    invoke-virtual {v2, v10}, Lcom/xiaomi/camera/effect/EffectController;->E(I)I

    move-result v2

    invoke-virtual {v1, v2}, LSh/u;->P(I)V

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v2

    invoke-virtual {v2, v11}, Lcom/xiaomi/camera/effect/EffectController;->v(I)I

    move-result v2

    invoke-virtual {v1, v2}, LSh/u;->H(I)V

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v3, Li3/b;->T:I

    if-eq v12, v3, :cond_b

    iget v2, v2, Lcom/xiaomi/camera/effect/EffectController;->E:I

    goto :goto_6

    :cond_b
    move/from16 v2, p2

    :goto_6
    iget-object v3, v1, LSh/u;->d:LSh/f;

    iget-object v3, v3, LSh/f;->k:Ln3/b$a;

    iput v2, v3, Ln3/b$a;->r:I

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/xiaomi/camera/effect/EffectController;->D()I

    move-result v2

    iget-object v3, v1, LSh/u;->d:LSh/f;

    iget-object v3, v3, LSh/f;->k:Ln3/b$a;

    iput v2, v3, Ln3/b$a;->k:I

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/xiaomi/camera/effect/EffectController;->A()I

    move-result v2

    iget-object v3, v1, LSh/u;->d:LSh/f;

    iget-object v3, v3, LSh/f;->k:Ln3/b$a;

    iput v2, v3, Ln3/b$a;->m:I

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/xiaomi/camera/effect/EffectController;->x()I

    move-result v2

    iget-object v3, v1, LSh/u;->d:LSh/f;

    iget-object v3, v3, LSh/f;->k:Ln3/b$a;

    iput v2, v3, Ln3/b$a;->n:I

    move/from16 v2, v24

    invoke-virtual {v1, v2}, LSh/u;->A(I)V

    move-object/from16 v2, v23

    invoke-virtual {v1, v2}, LSh/u;->B(Ljava/lang/String;)V

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/xiaomi/camera/effect/EffectController;->p()I

    move-result v2

    invoke-virtual {v1, v2}, LSh/u;->z(I)V

    move-object/from16 v2, v19

    move/from16 v15, v21

    iput v15, v2, LSh/D;->c:I

    move/from16 v3, p3

    iput v3, v2, LSh/D;->d:I

    invoke-static {}, Lcom/xiaomi/camera/basic/Global;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6}, LMr/p0;->b(Landroid/content/Context;)Z

    move-result v6

    const/4 v8, 0x1

    xor-int/2addr v6, v8

    iput-boolean v6, v5, LSh/G;->w:Z

    iget-object v6, v0, Lcom/android/camera/module/y;->mAppStateMgr:Lk6/b;

    check-cast v6, Lk6/a;

    iget v6, v6, Lk6/a;->p:I

    iget-object v9, v1, LSh/u;->d:LSh/f;

    iput v6, v9, LSh/f;->f:I

    invoke-static/range {p2 .. p2}, LU8/d;->c(Z)LGg/T;

    move-result-object v6

    invoke-virtual {v6}, LGg/T;->e()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v6, v5, LSh/G;->x:Ljava/lang/String;

    iget-object v6, v1, LSh/u;->e:Lcom/xiaomi/camera/core/ExifData;

    move-object/from16 v9, v20

    invoke-virtual {v6, v9}, Lcom/xiaomi/camera/core/ExifData;->setLocation(Landroid/location/Location;)V

    const-string v9, ""

    move-object/from16 v10, v16

    if-eqz v16, :cond_c

    iget-object v11, v10, LO5/d$a;->b:Ljava/lang/String;

    goto :goto_7

    :cond_c
    move-object v11, v9

    :goto_7
    invoke-virtual {v6, v11}, Lcom/xiaomi/camera/core/ExifData;->setLocationAddress(Ljava/lang/String;)V

    if-eqz v10, :cond_d

    iget-object v9, v10, LO5/d$a;->c:Ljava/lang/String;

    :cond_d
    invoke-virtual {v6, v9}, Lcom/xiaomi/camera/core/ExifData;->setLatlngStringCache(Ljava/lang/String;)V

    if-eqz v10, :cond_e

    iget-boolean v9, v10, LO5/d$a;->a:Z

    if-eqz v9, :cond_e

    move v9, v8

    goto :goto_8

    :cond_e
    move/from16 v9, p2

    :goto_8
    iput-boolean v9, v5, LSh/G;->n:Z

    invoke-static {}, Lcom/android/camera/data/data/k;->v1()Z

    move-result v9

    if-eqz v9, :cond_f

    invoke-static {}, LPh/l;->i()Ljava/lang/String;

    move-result-object v18

    :cond_f
    move-object/from16 v9, v18

    invoke-virtual {v1, v9}, LSh/u;->M(Ljava/lang/String;)V

    iget-object v9, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v9}, Lk6/k;->b0()Z

    move-result v9

    iput-boolean v9, v7, LSh/a;->d:Z

    invoke-virtual {v0}, Lcom/android/camera/module/Camera2Module;->getImageCameraMgr()Lm6/f;

    move-result-object v7

    invoke-virtual {v7}, Lm6/f;->h1()Z

    move-result v7

    invoke-virtual {v6}, Lcom/xiaomi/camera/core/ExifData;->getDepthData()Lcom/xiaomi/camera/core/DepthData;

    move-result-object v9

    invoke-virtual {v9, v7}, Lcom/xiaomi/camera/core/DepthData;->setBokehFrontCamera(Z)V

    iget-object v7, v0, Lcom/android/camera/module/Camera2Module;->mAlgorithmName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Lcom/xiaomi/camera/core/ExifData;->setAlgorithmName(Ljava/lang/String;)V

    move/from16 v7, p2

    invoke-virtual {v0, v7}, Lcom/android/camera/module/Camera2Module;->getPictureInfo(Z)Lrh/f;

    move-result-object v9

    invoke-virtual {v6, v9}, Lcom/xiaomi/camera/core/ExifData;->setPictureInfo(Lrh/f;)V

    invoke-virtual {v1}, LSh/u;->L()V

    invoke-static {}, Lcom/android/camera/module/Camera2Module;->getTiltShiftMode()Ljava/lang/String;

    move-result-object v9

    iget-object v10, v1, LSh/u;->d:LSh/f;

    iget-object v10, v10, LSh/f;->k:Ln3/b$a;

    iput-object v9, v10, Ln3/b$a;->a:Ljava/lang/String;

    iget-object v9, v0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    invoke-virtual {v9}, Lw6/b;->c()LWr/a;

    move-result-object v9

    invoke-virtual {v1, v9}, LSh/u;->y(LWr/a;)V

    iget-object v9, v1, LSh/u;->d:LSh/f;

    move/from16 v10, p6

    iput v10, v9, LSh/f;->g:I

    move-object/from16 v9, p5

    move/from16 v10, v17

    iput-boolean v10, v9, LSh/v;->t:Z

    invoke-virtual {v0}, Lcom/android/camera/module/Camera2Module;->getWatermarkItem()LM1/o;

    move-result-object v9

    iget-object v10, v1, LSh/u;->d:LSh/f;

    iget-object v10, v10, LSh/f;->l:Ln3/e;

    iput-object v9, v10, Ln3/e;->f:LM1/o;

    if-eqz v22, :cond_10

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v9

    const-class v10, Lv2/G0;

    invoke-virtual {v9, v10}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lv2/G0;

    invoke-virtual {v9}, Lv2/G0;->b()I

    move-result v9

    goto :goto_9

    :cond_10
    move v9, v7

    :goto_9
    invoke-static {v9}, LK2/b;->o(I)Landroid/graphics/Rect;

    move-result-object v9

    iget-object v10, v1, LSh/u;->d:LSh/f;

    iput-object v9, v10, LSh/f;->i:Landroid/graphics/Rect;

    invoke-static {}, Lcom/android/camera/data/data/A;->Y()Z

    move-result v9

    if-eqz v9, :cond_11

    iget v9, v0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v9}, Lcom/android/camera/data/data/r;->j0(I)Z

    move-result v9

    if-nez v9, :cond_11

    move v9, v7

    goto :goto_a

    :cond_11
    move v9, v8

    :goto_a
    invoke-virtual {v6}, Lcom/xiaomi/camera/core/ExifData;->getDepthData()Lcom/xiaomi/camera/core/DepthData;

    move-result-object v6

    invoke-virtual {v6, v9}, Lcom/xiaomi/camera/core/DepthData;->setCameraPreferredMode(I)V

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v6

    invoke-virtual {v6}, Lcom/xiaomi/camera/effect/EffectController;->d()Li3/a;

    move-result-object v6

    iget-object v9, v1, LSh/u;->d:LSh/f;

    iput-object v6, v9, LSh/f;->b:Li3/a;

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v6

    check-cast v6, Lk6/a;

    iget-boolean v6, v6, Lk6/a;->i:Z

    iget-object v9, v1, LSh/u;->j:LSh/C;

    iput-boolean v6, v9, LSh/C;->p:Z

    iget-object v6, v4, LU8/b;->d:Ljava/lang/String;

    if-eqz v6, :cond_13

    const-string v9, "location_latlng_switch"

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_12

    const-string v9, "location_latlng"

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_13

    :cond_12
    move v6, v8

    goto :goto_b

    :cond_13
    move v6, v7

    :goto_b
    iput-boolean v6, v5, LSh/G;->o:Z

    iget-boolean v4, v4, LU8/b;->e:Z

    iput-boolean v4, v5, LSh/G;->p:Z

    invoke-static {}, Lcom/android/camera/data/data/I;->d()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iput v4, v5, LSh/G;->q:I

    invoke-virtual {v0}, Lcom/xiaomi/camera/module/PhotoBase;->getImageModuleState()Lm6/g;

    move-result-object v4

    iget-wide v4, v4, Lm6/g;->A:J

    iput-wide v4, v2, LSh/D;->h:J

    invoke-static {}, LQg/e;->b()I

    move-result v2

    iget-object v4, v1, LSh/u;->k:LSh/E;

    iput v2, v4, LSh/E;->f:I

    sget-object v2, LPe/c$b;->a:LPe/c;

    invoke-virtual {v2}, LPe/c;->K2()Z

    move-result v2

    if-nez v2, :cond_14

    new-instance v2, Lcom/xiaomi/camera/mivi/filter/MIVIRenderTag;

    iget-object v4, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v4}, Lk6/k;->a()Landroid/util/Size;

    move-result-object v4

    invoke-virtual {v4}, Landroid/util/Size;->getWidth()I

    move-result v4

    iget-object v0, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->a()Landroid/util/Size;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v0

    invoke-direct {v2, v4, v0, v15, v3}, Lcom/xiaomi/camera/mivi/filter/MIVIRenderTag;-><init>(IIII)V

    invoke-virtual {v2}, Lcom/xiaomi/camera/mivi/filter/MIVIRenderTag;->getLutBitmaps()Ljava/util/ArrayList;

    move-result-object v0

    iget-object v3, v1, LSh/u;->d:LSh/f;

    iput-object v0, v3, LSh/f;->h:Ljava/util/ArrayList;

    invoke-virtual {v2}, Lcom/xiaomi/camera/mivi/filter/MIVIRenderTag;->getCandyParams()Ljava/util/ArrayList;

    move-result-object v0

    iget-object v2, v1, LSh/u;->d:LSh/f;

    iput-object v0, v2, LSh/f;->j:Ljava/util/ArrayList;

    :cond_14
    return-object v1
.end method

.method private getPreviewSnapParam()Ll9/B1$a;
    .locals 0

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Lk6/k;->T()Ll9/a;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ll9/a;->K()Ll9/B1;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ll9/B1;->b()Ll9/B1$a;

    move-result-object p0

    return-object p0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private getRequestFlashMode()Ljava/lang/String;
    .locals 7

    const/4 v0, -0x1

    const-string v1, "105"

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v2

    const-class v3, Lr2/y;

    invoke-virtual {v2, v3}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lr2/y;

    iget v3, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {v2, v3}, Lr2/y;->getComponentValue(I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v4}, Lk6/k;->c()Ll9/h;

    move-result-object v4

    invoke-static {v4}, Ll9/i;->u1(Ll9/h;)Z

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_1

    iget-object v4, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v4}, Lk6/k;->c()Ll9/h;

    move-result-object v4

    invoke-static {v4}, Ll9/i;->P2(Ll9/h;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    move v4, v5

    goto :goto_1

    :cond_1
    :goto_0
    move v4, v6

    :goto_1
    iget-boolean v2, v2, Lr2/y;->f:Z

    if-eqz v2, :cond_2

    goto/16 :goto_7

    :cond_2
    iget-object v2, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    iget v2, v2, LE1/h4;->b:I

    if-nez v2, :cond_3

    move v2, v6

    goto :goto_2

    :cond_3
    move v2, v5

    :goto_2
    if-nez v2, :cond_6

    iget-object v2, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {v2}, LE1/h4;->c()Z

    move-result v2

    if-nez v2, :cond_6

    iget-object v2, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    if-eqz v4, :cond_4

    iget v2, v2, LE1/h4;->b:I

    if-ne v2, v6, :cond_5

    goto :goto_3

    :cond_4
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_5
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    goto :goto_7

    :cond_6
    :goto_3
    iget-object v2, p0, Lcom/android/camera/module/y;->mFlashAsdManager:Lk6/h;

    check-cast v2, Ln6/a;

    iget v2, v2, Ln6/a;->a:I

    const/16 v4, 0x9

    if-ne v2, v4, :cond_a

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_0

    :goto_4
    move v5, v0

    goto :goto_5

    :sswitch_0
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    goto :goto_4

    :cond_7
    const/4 v5, 0x2

    goto :goto_5

    :sswitch_1
    const-string v2, "103"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    goto :goto_4

    :cond_8
    move v5, v6

    goto :goto_5

    :sswitch_2
    const-string v2, "3"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9

    goto :goto_4

    :cond_9
    :goto_5
    packed-switch v5, :pswitch_data_0

    goto :goto_6

    :pswitch_0
    const-string p0, "1"

    return-object p0

    :pswitch_1
    const-string p0, "101"

    return-object p0

    :pswitch_2
    const-string p0, "2"

    return-object p0

    :cond_a
    :goto_6
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    iget-object p0, p0, Lcom/android/camera/module/y;->mFlashAsdManager:Lk6/h;

    check-cast p0, Ln6/a;

    iget p0, p0, Ln6/a;->a:I

    const/16 v1, 0xa

    if-ne p0, v1, :cond_b

    const-string p0, "104"

    return-object p0

    :cond_b
    const/16 v1, 0xb

    if-ne p0, v1, :cond_c

    const-string p0, "106"

    return-object p0

    :cond_c
    if-ne p0, v0, :cond_d

    :goto_7
    const-string p0, "0"

    return-object p0

    :cond_d
    return-object v3

    nop

    :sswitch_data_0
    .sparse-switch
        0x33 -> :sswitch_2
        0xbdf4 -> :sswitch_1
        0xbdf6 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private getSmartScene()Ljava/lang/String;
    .locals 2

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v0

    const-class v1, Lv2/n0;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv2/n0;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Lv2/n0;->isSupportMode(I)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result p0

    invoke-virtual {v0, p0}, Lv2/n0;->getComponentValue(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ltq/f;->g(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private getSuperMoonIconStatus()I
    .locals 0

    invoke-static {}, Lcom/android/camera/data/data/A;->w0()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-static {}, Lcom/android/camera/data/data/k;->g1()Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x3

    return p0
.end method

.method public static getTiltShiftMode()Ljava/lang/String;
    .locals 2

    invoke-static {}, Lcom/android/camera/data/data/I;->k0()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v0

    const-class v1, Lcom/android/camera/data/data/runing/ComponentRunningTiltValue;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/data/data/runing/ComponentRunningTiltValue;

    const/16 v1, 0xa0

    invoke-virtual {v0, v1}, Lcom/android/camera/data/data/c;->getComponentValue(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private getZoomMapSurface()Landroid/view/Surface;
    .locals 0

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mZoomMapController:Lk9/j;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lk9/j;->a()Landroid/view/Surface;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static synthetic gn(Lcom/android/camera/module/Camera2Module;ZLR6/v0;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/camera/module/Camera2Module;->lambda$onTiltShiftSwitched$42(ZLR6/v0;)V

    return-void
.end method

.method public static synthetic gr(Lcom/android/camera/module/Camera2Module;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->lambda$onShutter$27()V

    return-void
.end method

.method public static bridge synthetic gs(Lcom/android/camera/module/Camera2Module;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/android/camera/module/Camera2Module;->mIsHighQualityQuickShotBurstShot:Z

    return p0
.end method

.method private handleHaloFlash(Ljava/lang/String;I)Z
    .locals 6

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mLastFlashMode:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mLastFlashMode:Ljava/lang/String;

    invoke-static {v1, v0}, LLl/g;->g(ILjava/lang/String;)I

    move-result v0

    const/4 v2, 0x1

    const/16 v3, 0x49

    if-eqz v0, :cond_0

    invoke-static {v1, p1}, LLl/g;->g(ILjava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mLastFlashMode:Ljava/lang/String;

    invoke-static {v1, v0}, LLl/g;->g(ILjava/lang/String;)I

    move-result v0

    const/16 v4, 0x69

    if-ne v0, v4, :cond_2

    invoke-static {v1, p1}, LLl/g;->g(ILjava/lang/String;)I

    move-result v0

    const/4 v5, 0x2

    if-ne v0, v5, :cond_2

    sget-boolean p1, LPe/c;->j:Z

    sget-object p1, LPe/c$b;->a:LPe/c;

    invoke-virtual {p1}, LPe/c;->e1()V

    :cond_1
    iget-object p1, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v3}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p1, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    iget p0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {p1, v3, p0, v1}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return v2

    :cond_2
    invoke-static {v1, p1}, LLl/g;->g(ILjava/lang/String;)I

    move-result p1

    if-ne p1, v4, :cond_5

    const/16 p1, 0x68

    if-eq p2, p1, :cond_4

    const/16 p1, 0x6a

    if-ne p2, p1, :cond_3

    goto :goto_0

    :cond_3
    if-eq p2, v4, :cond_5

    if-eq p2, v2, :cond_5

    iget-object p1, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v3}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p1, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    iget p0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {p1, v3, p0, v1}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return v1

    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v3}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p1, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    iget p0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {p1, v3, p0, v2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    :cond_5
    return v1

    :cond_6
    sget-boolean p0, LPe/c;->j:Z

    sget-object p0, LPe/c$b;->a:LPe/c;

    invoke-virtual {p0}, LPe/c;->e1()V

    return v1
.end method

.method public static synthetic hg(Lcom/android/camera/module/Camera2Module;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->lambda$prepareNormalCapture$4()V

    return-void
.end method

.method public static synthetic hi(Landroid/view/KeyEvent;LR6/N;)Ljava/lang/Boolean;
    .locals 0

    invoke-static {p0, p1}, Lcom/android/camera/module/Camera2Module;->lambda$performKeyClicked$46(Landroid/view/KeyEvent;LR6/N;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic hm(Landroid/os/Handler;)V
    .locals 0

    invoke-static {p0}, Lcom/android/camera/module/Camera2Module;->lambda$onPictureTakenFinished$20(Landroid/os/Handler;)V

    return-void
.end method

.method public static synthetic ho(LR6/d;Z)V
    .locals 0

    invoke-static {p1, p0}, Lcom/android/camera/module/Camera2Module;->lambda$performKeyClicked$44(ZLR6/d;)V

    return-void
.end method

.method public static bridge synthetic hs(Lcom/android/camera/module/Camera2Module;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/android/camera/module/Camera2Module;->mIsMfHdrQuickShotEnabled:Z

    return p0
.end method

.method private initFlashAutoStateForTrack(Z)V
    .locals 8

    iget-object v0, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lk6/g;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    const-string v1, ""

    invoke-interface {v0, v1}, Lk6/g;->H(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v0

    invoke-static {}, LK2/e;->B()Z

    move-result v2

    const-string v3, "auto-on"

    const/16 v4, 0x9

    const-string v5, "3"

    const-string v6, "auto-off"

    const/16 v7, 0xa

    if-eqz v2, :cond_4

    const/16 v2, 0xa3

    if-eq v0, v2, :cond_0

    const/16 v2, 0xab

    if-ne v0, v2, :cond_4

    :cond_0
    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v0

    const-class v2, Lr2/Z;

    invoke-virtual {v0, v2}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/Z;

    if-eqz v0, :cond_1

    iget v1, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {v0, v1}, Lcom/android/camera/data/data/c;->getComponentValue(I)Ljava/lang/String;

    move-result-object v1

    :cond_1
    iget-object v0, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-static {v1}, Lq8/a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lk6/g;->H(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/android/camera/module/y;->mFlashAsdManager:Lk6/h;

    check-cast v0, Ln6/a;

    iget v0, v0, Ln6/a;->a:I

    if-eq v0, v4, :cond_3

    if-eq v0, v7, :cond_3

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v0, v6}, Lk6/g;->H(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v0, v3}, Lk6/g;->H(Ljava/lang/String;)V

    :cond_4
    :goto_1
    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v0

    const-class v1, Lr2/y;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/y;

    iget v1, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {v0, v1}, Lr2/y;->getComponentValue(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, "103"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_2

    :cond_5
    const-string p1, "105"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/android/camera/module/y;->mFlashAsdManager:Lk6/h;

    check-cast p1, Ln6/a;

    iget p1, p1, Ln6/a;->a:I

    if-ne p1, v7, :cond_6

    iget-object p0, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    const-string p1, "auto_halo"

    invoke-interface {p0, p1}, Lk6/g;->a(Ljava/lang/String;)V

    return-void

    :cond_6
    const/16 v0, 0xb

    if-ne p1, v0, :cond_7

    iget-object p0, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    const-string p1, "auto_halo_flash"

    invoke-interface {p0, p1}, Lk6/g;->a(Ljava/lang/String;)V

    return-void

    :cond_7
    iget-object p0, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {p0, v6}, Lk6/g;->a(Ljava/lang/String;)V

    :cond_8
    return-void

    :cond_9
    :goto_2
    iget-object v0, p0, Lcom/android/camera/module/y;->mFlashAsdManager:Lk6/h;

    check-cast v0, Ln6/a;

    iget v0, v0, Ln6/a;->a:I

    if-eq v0, v4, :cond_b

    if-eq v0, v7, :cond_b

    if-eqz p1, :cond_a

    goto :goto_3

    :cond_a
    iget-object p0, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {p0, v6}, Lk6/g;->a(Ljava/lang/String;)V

    return-void

    :cond_b
    :goto_3
    iget-object p0, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {p0, v3}, Lk6/g;->a(Ljava/lang/String;)V

    return-void
.end method

.method private initPreviewDecoders()I
    .locals 6

    new-instance v0, LMr/i;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LMr/i;-><init>(I)V

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleCallback()Lcom/android/camera/module/f0;

    move-result-object v2

    invoke-interface {v2}, Lcom/android/camera/module/f0;->R5()Lhi/e;

    move-result-object v2

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->generateDecoderParams()Lhi/f;

    move-result-object v3

    const-string v4, "Camera2Module"

    const-string v5, "initPreviewDecoders: appendPreviewDecoder E"

    invoke-static {v4, v5}, Lcom/android/camera/log/Log;->v(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v2, v3, v0}, Lcom/android/camera/module/Camera2Module;->appendPreviewDecoder(Lhi/e;Lhi/f;LMr/i;)V

    const-string v2, "initPreviewDecoders: appendPreviewDecoder X"

    invoke-static {v4, v2}, Lcom/android/camera/log/Log;->v(Ljava/lang/String;Ljava/lang/String;)V

    iget v2, v0, LMr/i;->a:I

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    sget-object v2, LCq/v;->a:Ljava/util/concurrent/ConcurrentHashMap;

    sget-object v2, Lcom/xiaomi/camera/rx/CameraSchedulers;->sCameraOptScheduler:Lio/reactivex/v;

    const-string/jumbo v3, "sCameraOptScheduler"

    invoke-static {v2, v3}, Lxv/l;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, LCq/n;

    invoke-direct {v3, v1}, LCq/n;-><init>(Z)V

    invoke-static {v2, v3}, LL4/s;->i(Lio/reactivex/v;Ljava/lang/Runnable;)Lio/reactivex/disposables/c;

    invoke-direct {p0, v0}, Lcom/android/camera/module/Camera2Module;->appendCacheImageDecoder(LMr/i;)V

    iget p0, v0, LMr/i;->a:I

    if-nez p0, :cond_2

    invoke-static {}, Lcom/android/camera/data/data/A;->l1()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-static {}, Lcom/android/camera/data/data/A;->W()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-static {}, Lcom/android/camera/data/data/r;->V0()Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 p0, 0x4

    filled-new-array {p0}, [I

    move-result-object p0

    invoke-virtual {v0, p0}, LMr/i;->a([I)V

    :cond_2
    iget p0, v0, LMr/i;->a:I

    return p0
.end method

.method public static bridge synthetic is(Lcom/android/camera/module/Camera2Module;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/android/camera/module/Camera2Module;->mIsQuickShotEnabled:Z

    return p0
.end method

.method private isCannotGotoGallery()Z
    .locals 9

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v0

    const-class v1, Lr2/L0;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/L0;

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Lr2/L0;->r(I)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v0

    invoke-static {v0}, Lm6/x;->f(I)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v2

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v1

    :goto_1
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getImageCameraMgr()Lm6/f;

    move-result-object v3

    iget v3, v3, Lk6/e;->n:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_2

    move v3, v1

    goto :goto_2

    :cond_2
    move v3, v2

    :goto_2
    iget-object v4, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    if-eqz v4, :cond_4

    invoke-interface {v4}, Lk6/g;->W()I

    move-result v4

    const/16 v5, 0x64

    if-eq v4, v5, :cond_3

    iget-object v4, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v4}, Lk6/g;->W()I

    move-result v4

    const/16 v5, 0xa0

    if-ne v4, v5, :cond_4

    :cond_3
    move v4, v1

    goto :goto_3

    :cond_4
    move v4, v2

    :goto_3
    if-eqz v3, :cond_5

    if-eqz v0, :cond_5

    move v0, v1

    goto :goto_4

    :cond_5
    move v0, v2

    :goto_4
    iget-object v5, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v5, v5, Lw6/b;->e:Z

    if-nez v5, :cond_6

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleCallback()Lcom/android/camera/module/f0;

    move-result-object v5

    invoke-interface {v5}, Lcom/android/camera/module/f0;->Fj()Z

    move-result v5

    if-eqz v5, :cond_6

    move v5, v1

    goto :goto_5

    :cond_6
    move v5, v2

    :goto_5
    if-eqz v3, :cond_7

    iget-object v6, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {v6}, Lcom/android/camera/module/f0;->ci()LE1/c5;

    move-result-object v6

    if-eqz v6, :cond_7

    iget-object v6, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {v6}, Lcom/android/camera/module/f0;->ci()LE1/c5;

    move-result-object v6

    iget-boolean v6, v6, LE1/c5;->o:Z

    if-nez v6, :cond_7

    move v6, v1

    goto :goto_6

    :cond_7
    move v6, v2

    :goto_6
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v7

    invoke-interface {v7}, Lk6/g;->s()Z

    move-result v7

    if-nez v7, :cond_a

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v7

    invoke-interface {v7}, Lk6/g;->K()Z

    move-result v7

    if-nez v7, :cond_a

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->needKeepCoverView()Z

    move-result v7

    if-nez v7, :cond_a

    iget-object v7, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget-boolean v7, v7, Lm6/t;->d:Z

    if-nez v7, :cond_a

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v7

    invoke-interface {v7}, Lk6/k;->w0()I

    move-result v7

    if-eqz v7, :cond_a

    if-nez v5, :cond_a

    invoke-virtual {p0}, Lcom/android/camera/module/y;->isInCountDown()Z

    move-result v7

    if-nez v7, :cond_a

    if-nez v0, :cond_a

    if-eqz v4, :cond_8

    if-nez v3, :cond_a

    :cond_8
    if-eqz v6, :cond_9

    goto :goto_7

    :cond_9
    move v1, v2

    :cond_a
    :goto_7
    if-eqz v1, :cond_b

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "isCannotGotoGallery, isPaused: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v8

    invoke-interface {v8}, Lk6/g;->s()Z

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v8, ", isZooming: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v8

    invoke-interface {v8}, Lk6/g;->K()Z

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v8, ", needKeepCoverView: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->needKeepCoverView()Z

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v8, ", isWorking: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget-boolean v8, v8, Lm6/t;->d:Z

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v8, ", cameraState: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v8

    invoke-interface {v8}, Lk6/k;->w0()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", saveBusy: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", isInCountDown: "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/camera/module/y;->isInCountDown()Z

    move-result p0

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ", isLongExpCapturing: "

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", isCountDownShowThumbnail: "

    const-string v5, ", isCapturing: "

    invoke-static {v7, v0, p0, v4, v5}, LE1/U2;->c(Ljava/lang/StringBuilder;ZLjava/lang/String;ZLjava/lang/String;)V

    const-string p0, ", waitThumbnailShow: "

    invoke-static {v7, v3, p0, v6}, LE1/d;->e(Ljava/lang/StringBuilder;ZLjava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    new-array v0, v2, [Ljava/lang/Object;

    const-string v2, "Camera2Module"

    invoke-static {v2, p0, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_b
    return v1
.end method

.method private isCaptureAlertShown()Z
    .locals 0

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->w0()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private isCloudWatermarkProcessing(Ll9/a;I)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-static {}, Lcom/android/camera/data/data/r;->m0()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_2

    invoke-static {}, Lcom/android/camera/data/data/r;->E()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-static {}, Lcom/android/camera/data/data/r;->D()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    move v1, v0

    goto :goto_1

    :cond_2
    :goto_0
    move v1, v2

    :goto_1
    invoke-virtual {p0}, Lcom/android/camera/module/y;->isHeicPreferred()Z

    move-result v3

    if-nez v1, :cond_3

    if-eqz v3, :cond_4

    :cond_3
    move p2, v0

    :cond_4
    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v1

    const-class v4, Lr2/h0;

    invoke-virtual {v1, v4}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lr2/h0;

    invoke-virtual {v1}, Lcom/android/camera/data/data/c;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5

    move v1, v0

    goto :goto_2

    :cond_5
    invoke-virtual {v1}, Lr2/h0;->I()Z

    move-result v1

    :goto_2
    if-eqz v1, :cond_6

    invoke-static {}, LSa/h;->b()Z

    move-result v1

    if-nez v1, :cond_6

    const/4 p2, 0x2

    :cond_6
    sget-boolean v1, LPe/c;->j:Z

    sget-object v1, LPe/c$b;->a:LPe/c;

    invoke-virtual {v1}, LPe/c;->K2()Z

    move-result v4

    if-nez v4, :cond_9

    sget-boolean v4, LOh/d;->a:Z

    invoke-virtual {v1}, LPe/c;->e2()Z

    invoke-static {v0}, LU8/d;->c(Z)LGg/T;

    move-result-object v1

    invoke-virtual {v1}, LGg/T;->g()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-static {v0}, LOh/d;->c(Z)Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-virtual {p1}, Ll9/a;->x()I

    move-result p1

    if-gt p1, p2, :cond_8

    iget-object p0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    if-eqz p0, :cond_7

    invoke-interface {p0}, Lcom/android/camera/module/f0;->G7()Ll7/l;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p0, Ll7/l;->t:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p0

    if-gt p0, p2, :cond_8

    :cond_7
    if-eqz v3, :cond_9

    invoke-static {}, Lcom/xiaomi/camera/mivi/MIVICaptureManager;->getListenerMapSize()I

    move-result p0

    if-le p0, p2, :cond_9

    :cond_8
    new-array p0, v0, [Ljava/lang/Object;

    const-string p1, "Camera2Module"

    const-string p2, "isBlockSnap: watermark capture, need capture slowdown"

    invoke-static {p1, p2, p0}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v2

    :cond_9
    :goto_3
    return v0
.end method

.method private isCupCaptureRequired()Z
    .locals 6
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isFrontCUPLens"
        type = 0x0
    .end annotation

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isCupCaptureEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    const-string v2, "Camera2Module"

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    invoke-virtual {v0}, Ll9/a;->t()Ll9/i0;

    move-result-object v0

    iget v0, v0, Ll9/i0;->i0:I

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->T()Ll9/a;

    move-result-object p0

    invoke-virtual {p0}, Ll9/a;->B()Landroid/hardware/camera2/CaptureResult;

    move-result-object p0

    sget-boolean v3, Ll9/o0;->a:Z

    const/4 v3, -0x1

    if-eqz v0, :cond_2

    sget-object v4, Lia/B0;->f1:Lia/C0;

    invoke-virtual {v4}, Lia/C0;->b()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ll9/h;->S0(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget v0, Lia/D0;->a:I

    invoke-static {p0, v4, v0}, Lia/D0;->l(Landroid/hardware/camera2/CaptureResult;Lia/C0;I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "getThermalAlgoDisableMask : "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "CaptureResultParser"

    invoke-static {v4, v0}, Lcom/android/camera/log/Log;->v(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_0

    :cond_2
    move p0, v3

    :goto_0
    if-eq p0, v3, :cond_3

    and-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_3

    const-string p0, "isCupCaptureRequired : cup algo disabled by HAL!"

    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {v2, p0, v0}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v1

    :cond_3
    sget-boolean p0, Lcom/android/camera/b;->k:Z

    sget-object p0, Lcom/android/camera/b$a;->a:Lcom/android/camera/b;

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/android/camera/b;->a(I)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0

    :cond_4
    :goto_1
    const-string p0, "isCupCaptureRequired : disable cup capture when ev is not 0 !"

    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {v2, p0, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v1
.end method

.method private isFlashFired(ILjava/lang/Integer;Ljava/lang/Integer;)Z
    .locals 2

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "isFlashFired : flashMode = "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", aeState = "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ", flashState = "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p2, 0x0

    new-array v0, p2, [Ljava/lang/Object;

    const-string v1, "Camera2Module"

    invoke-static {v1, p0, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x1

    if-eq p0, p1, :cond_2

    const/4 v0, 0x2

    if-eq v0, p1, :cond_2

    const/16 v0, 0x65

    if-ne v0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    if-ne v0, p1, :cond_1

    if-eqz p3, :cond_1

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v0, :cond_1

    return p0

    :cond_1
    return p2

    :cond_2
    :goto_0
    return p0
.end method

.method private isHdrOn()Z
    .locals 2

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v0

    const/16 v1, 0xa3

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v0

    const/16 v1, 0xab

    if-ne v0, v1, :cond_1

    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getMutexModePicker()LE1/h4;

    move-result-object p0

    invoke-virtual {p0}, LE1/h4;->a()Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private isHighQualityQuickShotSupport()Z
    .locals 2
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "!isSupportMIVI2"
        type = 0x0
    .end annotation

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v0

    check-cast v0, Lk6/a;

    iget-boolean v0, v0, Lk6/a;->i:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    invoke-static {v0}, Ll9/i;->M1(Ll9/h;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/android/camera/data/data/I;->W()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/android/camera/module/Camera2Module;->mNightManager:Lm6/x;

    iget-boolean v1, v1, Lm6/x;->m:Z

    if-eqz v1, :cond_2

    :goto_0
    const/4 p0, 0x0

    return p0

    :cond_2
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ll9/h;->a0()I

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->judgeHighQualityQuickShotSupportByTag()Z

    move-result p0

    return p0

    :cond_3
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->judgeHighQualityQuickShotSupportByFeature()Z

    move-result p0

    return p0
.end method

.method private isHighQualityQuickShotSupportedBurstShot()Z
    .locals 5
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "!isSupportMIVI2"
        type = 0x0
    .end annotation

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    iget-object v0, v0, Ll9/i0;->Q0:Ldv/c;

    invoke-virtual {v0}, Ldv/c;->b()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    iget v2, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v3, 0xab

    const/4 v4, 0x1

    if-ne v2, v3, :cond_1

    iget-object v2, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {v2}, LE1/h4;->a()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->isHighQualityQuickShotSupport()Z

    move-result v2

    if-eqz v2, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ll9/h;->a0()I

    move-result v2

    and-int/lit16 v2, v2, 0x200

    if-eqz v2, :cond_1

    move v2, v4

    goto :goto_0

    :cond_1
    move v2, v1

    :goto_0
    invoke-virtual {p0}, Lcom/android/camera/module/y;->isIn3OrMoreSatMode()Z

    move-result v3

    if-nez v3, :cond_2

    iget-object v3, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v3}, Lk6/k;->U()Z

    move-result v3

    if-eqz v3, :cond_6

    :cond_2
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->isHighQualityQuickShotSupport()Z

    move-result v3

    if-eqz v3, :cond_6

    iget-object v2, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {v2}, LE1/h4;->a()Z

    move-result v2

    if-eqz v2, :cond_3

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ll9/h;->a0()I

    move-result v2

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_3

    goto :goto_1

    :cond_3
    iget-object v2, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {v2}, LE1/h4;->b()Z

    move-result v2

    if-eqz v2, :cond_4

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ll9/h;->a0()I

    move-result v2

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_4

    goto :goto_1

    :cond_4
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lcom/android/camera/module/Camera2Module;->isSatMultipleRawUseCase(Ll9/B1$a;)Z

    move-result p0

    if-eqz p0, :cond_5

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ll9/h;->a0()I

    move-result p0

    and-int/lit8 p0, p0, 0x8

    if-eqz p0, :cond_5

    :goto_1
    return v4

    :cond_5
    :goto_2
    return v1

    :cond_6
    return v2
.end method

.method private isNeedBurst(ILandroid/view/KeyEvent;)Z
    .locals 5
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    invoke-static {}, Lcom/xiaomi/camera/basic/Global;->getApplication()Landroid/app/Application;

    move-result-object p0

    const v0, 0x7f140fef

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object v0

    const-string v1, "pref_camera_volume_function_shutter_category_long_press_key"

    invoke-virtual {v0, v1, p0}, LXh/a;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/android/camera/data/data/A;->B(Z)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/xiaomi/camera/basic/Global;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f140fed

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/xiaomi/camera/basic/Global;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f140fee

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v2

    goto :goto_0

    :cond_0
    move p0, v0

    :goto_0
    const/16 v1, 0xaa

    if-eq p1, v1, :cond_3

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Landroid/view/InputEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/InputDevice;->getName()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    const-string p2, "OM"

    invoke-static {p1, p2, v0}, LOw/m;->u(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    goto :goto_1

    :cond_1
    move p1, v0

    :goto_1
    if-nez p1, :cond_3

    if-eqz p0, :cond_2

    goto :goto_2

    :cond_2
    return v0

    :cond_3
    :goto_2
    return v2
.end method

.method private isNeedColorLight()Z
    .locals 5
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportColorLight"
        type = 0x0
    .end annotation

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->b0()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    sget-boolean v0, LWp/a;->c:Z

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v0

    const-class v2, Lv2/w0;

    invoke-virtual {v0, v2}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv2/w0;

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lv2/w0;->k()Z

    move-result v0

    if-eqz v0, :cond_2

    move v0, v2

    goto :goto_0

    :cond_2
    move v0, v1

    :goto_0
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v3

    const/16 v4, 0xa7

    if-ne v3, v4, :cond_3

    if-nez v0, :cond_5

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v3

    invoke-static {v3}, Lx7/j;->M(I)Z

    move-result v3

    if-nez v3, :cond_5

    :cond_3
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v3

    const/16 v4, 0xa3

    if-ne v3, v4, :cond_4

    if-nez v0, :cond_5

    :cond_4
    iget-object p0, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {p0}, Lk6/g;->W()I

    move-result p0

    const/16 v0, 0xa0

    if-ne p0, v0, :cond_6

    :cond_5
    return v2

    :cond_6
    :goto_1
    return v1
.end method

.method private isNeedFixedShotTime(Ll9/B1$a;)Z
    .locals 4
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "!isSupportMIVI2"
        type = 0x0
    .end annotation

    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mIsAiShutterOn:Z

    const-string v1, "Camera2Module"

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    sget-boolean v0, LPe/d;->i:Z

    if-eqz v0, :cond_0

    const-string p0, "(mtk)isNeedFixedShotTime mIsAiShutterOn: true"

    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {v1, p0, p1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v2

    :cond_0
    invoke-static {}, Lcom/android/camera/data/data/I;->W()Z

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {p0, v3}, Lcom/xiaomi/camera/module/PhotoBase;->setNeedBlockQuickShot(Z)V

    const-string p0, "isSuperNightOn, isNeedFixedShotTime false"

    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {v1, p0, p1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v2

    :cond_1
    if-eqz p1, :cond_2

    iget p1, p1, Ll9/B1$a;->y:I

    if-ne p1, v3, :cond_2

    goto :goto_0

    :cond_2
    sget-boolean p1, LPe/c;->j:Z

    sget-object p1, LPe/c$b;->a:LPe/c;

    invoke-virtual {p1}, LPe/c;->n0()V

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->isHighQualityQuickShotSupport()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mIsHighQualityQuickShotEnabled:Z

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->isHighQualityQuickShotSupportedBurstShot()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mIsHighQualityQuickShotBurstShot:Z

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isQuickShotSupport()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mIsQuickShotEnabled:Z

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->shouldEnableMfHdrQuickShot()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mIsMfHdrQuickShotEnabled:Z

    iget-object v0, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {v0}, LE1/h4;->a()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mIsHdrDegradeMFNREnabled:Z

    if-eqz v0, :cond_3

    :goto_0
    return v2

    :cond_3
    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mIsMfHdrQuickShotEnabled:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {v0}, LE1/h4;->a()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, LPe/c;->L2()V

    :cond_4
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isParallelSessionEnable()Z

    move-result p1

    if-eqz p1, :cond_8

    iget-boolean p1, p0, Lcom/android/camera/module/Camera2Module;->mIsQuickShotEnabled:Z

    if-nez p1, :cond_5

    iget-boolean p1, p0, Lcom/android/camera/module/Camera2Module;->mIsHighQualityQuickShotEnabled:Z

    if-nez p1, :cond_5

    iget-boolean p1, p0, Lcom/android/camera/module/Camera2Module;->mIsMfHdrQuickShotEnabled:Z

    if-eqz p1, :cond_8

    :cond_5
    invoke-virtual {p0}, Lcom/android/camera/module/y;->isInCountDown()Z

    move-result p1

    if-nez p1, :cond_8

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->T()Ll9/a;

    move-result-object p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->T()Ll9/a;

    move-result-object p1

    invoke-virtual {p1}, Ll9/a;->W()Z

    move-result p1

    if-nez p1, :cond_8

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->K0()Ll9/h0;

    move-result-object p1

    iget-object p1, p1, Ll9/h0;->a:Ll9/i0;

    iget-boolean p1, p1, Ll9/i0;->x1:Z

    if-nez p1, :cond_8

    :cond_6
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object p1

    check-cast p1, Lk6/a;

    iget-boolean p1, p1, Lk6/a;->i:Z

    if-nez p1, :cond_8

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result p1

    invoke-static {p1}, Lcom/android/camera/data/data/r;->U(I)Z

    move-result p1

    if-nez p1, :cond_8

    iget-boolean p1, p0, Lcom/android/camera/module/Camera2Module;->mIsISORight4HWMFNR:Z

    if-eqz p1, :cond_7

    iget-boolean p1, p0, Lcom/android/camera/module/Camera2Module;->mIsHighQualityQuickShotEnabled:Z

    if-eqz p1, :cond_8

    :cond_7
    invoke-static {}, Lcom/android/camera/data/data/I;->k0()Z

    move-result p1

    if-nez p1, :cond_8

    goto :goto_1

    :cond_8
    move v3, v2

    :goto_1
    const-string p1, "isNeedFixedShotTime nfst:"

    const-string v0, ", mIsISORight4HWMFNR:"

    invoke-static {p1, v0, v3}, LE1/e0;->a(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mIsISORight4HWMFNR:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", isHQQuickShot:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/camera/module/Camera2Module;->mIsHighQualityQuickShotEnabled:Z

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {v1, p0, p1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v3
.end method

.method private isNightOn()Z
    .locals 2

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v0

    const/16 v1, 0xa3

    if-ne v0, v1, :cond_0

    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    iget-object v0, v0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v0}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->k3()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object v0

    invoke-virtual {v0}, Lu2/V;->Q()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v0

    invoke-static {v0}, Lcom/android/camera/data/data/r;->j0(I)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mNightManager:Lm6/x;

    iget p0, p0, Lm6/x;->j:I

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private isParallel()Z
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "is Parallel path, shot2Galley: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/camera/module/Camera2Module;->mEnableShot2Gallery:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",anchorFrame: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/camera/module/Camera2Module;->mSupportAnchorFrame:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "Camera2Module"

    invoke-static {v3, v0, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget-boolean v0, v0, Lm6/t;->d:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v0, v0, Lw6/b;->e:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mEnableShot2Gallery:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mSupportAnchorFrame:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result p0

    invoke-static {p0}, Lx7/j;->M(I)Z

    move-result p0

    if-nez p0, :cond_0

    invoke-static {}, LPe/c;->l0()Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method

.method private isRefuseOffer()Z
    .locals 2

    iget v0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v1, 0xba

    if-ne v0, v1, :cond_0

    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    invoke-virtual {v0}, LPe/c;->V0()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mSupportAnchorFrame:Z

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    iget-object v0, v0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v0}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->g5()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isPreviewThumbnailWhenFlash()Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    invoke-static {}, Lcom/android/camera/data/data/I;->k0()Z

    move-result p0

    if-eqz p0, :cond_4

    :cond_3
    invoke-static {}, Lcom/android/camera/data/data/k;->H0()Z

    move-result p0

    if-eqz p0, :cond_4

    sget-boolean p0, LPe/d;->i:Z

    if-eqz p0, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private isSnapshotInProgress()Z
    .locals 7

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    const-string v1, "Camera2Module"

    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_4

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->isHighQualityQuickShotSupport()Z

    move-result v5

    if-eqz v5, :cond_4

    sget-boolean v5, LPe/c;->j:Z

    sget-object v5, LPe/c$b;->a:LPe/c;

    invoke-virtual {v5}, LPe/c;->r1()Z

    move-result v5

    if-nez v5, :cond_4

    invoke-virtual {v0}, Ll9/a;->W()Z

    move-result v5

    if-eqz v5, :cond_2

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->w0()I

    move-result v0

    if-ne v0, v2, :cond_1

    :cond_0
    :goto_0
    move v0, v4

    goto :goto_1

    :cond_1
    move v0, v3

    goto :goto_1

    :cond_2
    iget-object v5, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v5}, Lk6/k;->w0()I

    move-result v5

    if-eq v5, v2, :cond_0

    invoke-virtual {v0}, Ll9/a;->T()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :goto_1
    iget-boolean v2, p0, Lcom/android/camera/module/Camera2Module;->mDelayTimeMessageSent:Z

    if-eqz v2, :cond_3

    iget-boolean p0, p0, Lcom/android/camera/module/Camera2Module;->mDelayTimeReturned:Z

    if-nez p0, :cond_3

    const-string p0, "isBlockSnap HQQuickShot is in progress!"

    new-array v0, v3, [Ljava/lang/Object;

    invoke-static {v1, p0, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v4

    :cond_3
    return v0

    :cond_4
    if-eqz v0, :cond_8

    iget-boolean v5, p0, Lcom/android/camera/module/Camera2Module;->mIsISORight4HWMFNR:Z

    if-eqz v5, :cond_8

    iget-object v5, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->getPreviewSnapParam()Ll9/B1$a;

    move-result-object v6

    invoke-interface {v5, v6}, Lk6/k;->G0(Ll9/B1$a;)Z

    move-result v5

    if-nez v5, :cond_8

    iget-object v5, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->getPreviewSnapParam()Ll9/B1$a;

    invoke-interface {v5}, Lk6/k;->t()Z

    move-result v5

    if-nez v5, :cond_8

    sget-boolean v5, LPe/c;->j:Z

    sget-object v5, LPe/c$b;->a:LPe/c;

    invoke-virtual {v5}, LPe/c;->r1()Z

    move-result v6

    if-nez v6, :cond_8

    invoke-virtual {v0}, Ll9/a;->W()Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->w0()I

    move-result p0

    if-ne p0, v2, :cond_6

    goto :goto_2

    :cond_5
    invoke-virtual {v5}, LPe/c;->s1()V

    invoke-virtual {v0, v4}, Ll9/a;->N(Z)Z

    move-result v0

    if-nez v0, :cond_7

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->w0()I

    move-result p0

    if-ne p0, v2, :cond_6

    goto :goto_2

    :cond_6
    return v3

    :cond_7
    :goto_2
    return v4

    :cond_8
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->w0()I

    move-result v0

    if-ne v0, v2, :cond_9

    goto :goto_3

    :cond_9
    move v4, v3

    :goto_3
    if-nez v4, :cond_a

    invoke-static {}, LPe/c;->l0()Z

    move-result v0

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, LMp/g$c;->a:LMp/g;

    invoke-virtual {v0}, LMp/g;->a()LMp/g$b;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    new-instance v2, LE1/Y1;

    const/16 v4, 0x9

    invoke-direct {v2, v4}, LE1/Y1;-><init>(I)V

    invoke-virtual {v0, v2}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "isBlockSnap snapshotInProgress: getCameraState() : "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->w0()I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v1, p0, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0

    :cond_a
    return v4
.end method

.method private isSuperMoonOn()Z
    .locals 2

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v0

    const/16 v1, 0xa3

    if-ne v0, v1, :cond_0

    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object v0

    invoke-virtual {v0}, Lu2/V;->N()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->c()Ll9/h;

    move-result-object p0

    invoke-static {p0}, Ll9/i;->a4(Ll9/h;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {}, Lcom/android/camera/data/data/k;->g1()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object p0

    const-class v0, Lv2/s0;

    invoke-virtual {p0, v0}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lv2/s0;

    if-eqz p0, :cond_0

    iget-boolean p0, p0, Lv2/s0;->a:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private isTransitQueueFull()Z
    .locals 3

    new-instance p0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    invoke-static {}, LR6/Z;->a()Ljava/util/Optional;

    move-result-object v0

    new-instance v1, LK4/E;

    const/4 v2, 0x7

    invoke-direct {v1, p0, v2}, LK4/E;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    return p0
.end method

.method private isUltraPixelOn()Z
    .locals 2

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v0

    const/16 v1, 0xa3

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result p0

    const/16 v0, 0xa7

    if-ne p0, v0, :cond_1

    :cond_0
    const-string p0, "off"

    invoke-static {}, Lq8/a;->h()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static bridge synthetic js(Lcom/android/camera/module/Camera2Module;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->updateSwMfnr()V

    return-void
.end method

.method private judgeHighQualityQuickShotSupportByTag()Z
    .locals 1
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportEnableHighQualityQuickShotByTag"
        type = 0x2
    .end annotation

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->b0()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getTagSupportModeFrontCamera()Z

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getTagSupportModeBackCamera()Z

    move-result p0

    return p0
.end method

.method public static synthetic kf(LR6/v0;)V
    .locals 0

    invoke-static {p0}, Lcom/android/camera/module/Camera2Module;->lambda$showPostCaptureAlert$32(LR6/v0;)V

    return-void
.end method

.method public static synthetic ki(Landroidx/fragment/app/l;)V
    .locals 0

    invoke-static {p0}, Lcom/android/camera/module/Camera2Module;->lambda$startNormalCapture$6(Landroidx/fragment/app/l;)V

    return-void
.end method

.method public static synthetic kq(Landroid/view/Window;)V
    .locals 0

    invoke-static {p0}, Lcom/android/camera/module/Camera2Module;->lambda$handleMessage$58(Landroid/view/Window;)V

    return-void
.end method

.method private static synthetic lambda$announceAccessAfterPictureTakenFinished$21(LR6/d;)V
    .locals 1

    const v0, 0x7f140046

    invoke-interface {p0, v0}, LR6/c;->Pa(I)V

    return-void
.end method

.method private synthetic lambda$appendCacheImageDecoder$16(JII[ILjava/lang/String;Lrh/a;)V
    .locals 0

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mCacheImageDecoder:Lw6/a;

    move-object p5, p7

    invoke-virtual/range {p0 .. p5}, Lw6/a;->a(JIILrh/a;)V

    return-void
.end method

.method private lambda$appendCacheImageDecoder$17()V
    .locals 6

    const-string v0, "Camera2Module"

    const-string v1, "[WTP]CacheImageDecoder#init: E"

    invoke-static {v0, v1}, Lcom/android/camera/log/Log;->v(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lw6/a;

    invoke-direct {v1}, Lw6/a;-><init>()V

    iput-object v1, p0, Lcom/android/camera/module/Camera2Module;->mCacheImageDecoder:Lw6/a;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    const-string v4, "CacheImageDecoder"

    const-string v5, "init"

    invoke-static {v4, v5, v3}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, v1, Lw6/a;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "Cache Image already init"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v4, v1, v2}, Lcom/android/camera/log/Log;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    iget-object v1, p0, Lcom/android/camera/module/Camera2Module;->mCacheImageDecoder:Lw6/a;

    iget-object v2, p0, Lcom/android/camera/module/Camera2Module;->mAnchorPreviewCb:Ll9/a$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v3, v1, Lw6/a;->h:Ljava/lang/ref/WeakReference;

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->T()Ll9/a;

    move-result-object v1

    if-eqz v1, :cond_1

    new-instance v2, Lcom/android/camera/module/E;

    invoke-direct {v2, p0}, Lcom/android/camera/module/E;-><init>(Lcom/android/camera/module/Camera2Module;)V

    invoke-virtual {v1, v2}, Ll9/a;->x0(Lcom/android/camera/module/E;)V

    :cond_1
    const-string p0, "[WTP]CacheImageDecoder#init: X"

    invoke-static {v0, p0}, Lcom/android/camera/log/Log;->v(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static synthetic lambda$doAttach$35(LSh/u;)V
    .locals 1

    invoke-virtual {p0}, LSh/u;->i()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, LSh/u;->i()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LMr/E;->j(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, LSh/u;->i()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, LMr/E;->c([Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private synthetic lambda$doLaterReleaseCheckTexture$15()V
    .locals 1

    iget-object v0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    iget p0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-interface {v0, p0}, Lcom/android/camera/module/f0;->W8(I)V

    return-void
.end method

.method private static synthetic lambda$doShutterLongPressAction$50(LR6/n1;)V
    .locals 3

    const/4 v0, 0x0

    const v1, 0x7f1403a6

    const-string v2, "handle_camera_function"

    invoke-interface {p0, v0, v1, v2}, LR6/n1;->Uf(IILjava/lang/String;)V

    return-void
.end method

.method private lambda$generateDecoderParams$18()Ljava/lang/Integer;
    .locals 0

    iget-object p0, p0, Lcom/android/camera/module/y;->mAppStateMgr:Lk6/b;

    check-cast p0, Lk6/a;

    iget p0, p0, Lk6/a;->c:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getDebugInfo$52(LR6/v0;)[Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->D()Landroid/util/Size;

    move-result-object p0

    invoke-interface {p1, p0}, LR6/v0;->ko(Landroid/util/Size;)[Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$getHandGestureDecoderFactory$0()Ljava/lang/Boolean;
    .locals 1

    invoke-static {}, LK2/e;->y()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, LK2/e;->B()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/android/camera/data/data/r;->Q()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, LK2/e;->x()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, LK2/k;->a()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private static synthetic lambda$getPictureInfo$53(Lrh/f;LR6/s;)V
    .locals 0

    invoke-interface {p1, p0}, LR6/s;->setCaptureTime(Lrh/f;)V

    return-void
.end method

.method private static synthetic lambda$handleMessage$57(Landroid/view/Window;)V
    .locals 1

    const/16 v0, 0x80

    invoke-virtual {p0, v0}, Landroid/view/Window;->clearFlags(I)V

    return-void
.end method

.method private static synthetic lambda$handleMessage$58(Landroid/view/Window;)V
    .locals 1

    const/16 v0, 0x80

    invoke-virtual {p0, v0}, Landroid/view/Window;->addFlags(I)V

    return-void
.end method

.method private lambda$handleMessage$59(Landroid/os/Message;LR6/E;)V
    .locals 1

    iget-object p0, p0, Lcom/android/camera/module/y;->mAppStateMgr:Lk6/b;

    move-object v0, p0

    check-cast v0, Lk6/a;

    iget v0, v0, Lk6/a;->c:I

    check-cast p0, Lk6/a;

    iget p0, p0, Lk6/a;->h:I

    add-int/2addr v0, p0

    rem-int/lit16 v0, v0, 0x168

    if-ltz v0, :cond_0

    rem-int/lit16 v0, v0, 0x168

    goto :goto_0

    :cond_0
    rem-int/lit16 v0, v0, 0x168

    add-int/lit16 v0, v0, 0x168

    :goto_0
    rsub-int p0, v0, 0x168

    rem-int/lit16 p0, p0, 0x168

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-interface {p2, p1, p0}, LR6/E;->C5(II)V

    return-void
.end method

.method private static synthetic lambda$handleMessage$60(LR6/d;)V
    .locals 1

    const/4 v0, 0x0

    invoke-interface {p0, v0}, LR6/d;->tq(Z)V

    return-void
.end method

.method private synthetic lambda$handleZslSoundAndAnim$7()V
    .locals 4

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "Camera2Module"

    const-string/jumbo v3, "takePicture play sound when up"

    invoke-static {v2, v3, v1}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Lcom/android/camera/module/Camera2Module;->playCameraSound(I)V

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->animateCapture()V

    return-void
.end method

.method private static synthetic lambda$hidePostCaptureAlert$55(LR6/v0;)V
    .locals 1

    const/4 v0, 0x1

    invoke-interface {p0, v0}, LR6/v0;->Wa(Z)V

    invoke-interface {p0, v0}, LR6/v0;->Kl(Z)V

    return-void
.end method

.method private static synthetic lambda$hidePostCaptureAlert$56(LR6/Y0;)V
    .locals 0

    invoke-interface {p0}, LR6/Y0;->eg()V

    invoke-interface {p0}, LR6/Y0;->Y9()V

    invoke-interface {p0}, LR6/Y0;->Wb()V

    return-void
.end method

.method private static synthetic lambda$isTransitQueueFull$12(Ljava/util/concurrent/atomic/AtomicBoolean;LR6/Z;)V
    .locals 0

    invoke-interface {p1}, LR6/Z;->isTransitQueueFull()Z

    move-result p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method private static synthetic lambda$multiCapture$1(LR6/d;)V
    .locals 1

    const/4 v0, 0x0

    invoke-interface {p0, v0}, LR6/d;->Vl(Z)Z

    return-void
.end method

.method private synthetic lambda$notifyFirstFrameArrived$37()V
    .locals 1

    sget-object v0, Le2/m;->f:[I

    invoke-virtual {p0, v0}, Lcom/android/camera/module/y;->updatePreferenceTrampoline([I)V

    return-void
.end method

.method private lambda$onButtonStatusFocused$8(Lrh/a;)V
    .locals 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onButtonStatusFocused: capture down time: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->getImageModuleState()Lm6/g;

    move-result-object v1

    iget-wide v1, v1, Lm6/g;->B:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Camera2Module"

    invoke-static {v1, v0}, Lcom/android/camera/log/Log;->v(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->getImageModuleState()Lm6/g;

    move-result-object v0

    iget-wide v2, v0, Lm6/g;->B:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_2

    monitor-enter p1

    :try_start_0
    iget v0, p1, Lrh/a;->b:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit p1

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1

    monitor-enter p1

    :try_start_1
    iget v0, p1, Lrh/a;->b:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p1

    const/4 p1, 0x2

    if-ne v0, p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p0, "onButtonStatusFocused: button status focusing"

    invoke-static {v1, p0}, Lcom/android/camera/log/Log;->v(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :cond_1
    :goto_0
    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "onButtonStatusFocused: reset button status"

    invoke-static {v1, v0, p1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->T()Ll9/a;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ll9/a;->w0(Lrh/a;)V

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->getImageModuleState()Lm6/g;

    move-result-object p1

    iput-wide v4, p1, Lm6/g;->B:J

    iput-object v0, p0, Lcom/android/camera/module/Camera2Module;->mCaptureButtonStatus:Lrh/a;

    return-void

    :catchall_1
    move-exception p0

    :try_start_3
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0

    :cond_2
    return-void
.end method

.method private synthetic lambda$onCameraOpened$36()V
    .locals 1

    sget-object v0, Le2/m;->a:[I

    invoke-virtual {p0, v0}, Lcom/android/camera/module/y;->updatePreferenceTrampoline([I)V

    return-void
.end method

.method private static synthetic lambda$onCaptureCompleted$22()V
    .locals 3

    invoke-static {}, LR6/X0;->a()Ljava/util/Optional;

    move-result-object v0

    new-instance v1, LE1/y1;

    const/4 v2, 0x6

    invoke-direct {v1, v2}, LE1/y1;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private static synthetic lambda$onCaptureCompleted$23(LR6/y0;)V
    .locals 1

    sget-object v0, Le2/h;->f:Le2/h;

    invoke-interface {p0, v0}, LR6/y0;->onShot(Le2/h;)V

    return-void
.end method

.method private static synthetic lambda$onCaptureCompleted$24()V
    .locals 3

    invoke-static {}, LR6/d;->a()Ljava/util/Optional;

    move-result-object v0

    new-instance v1, LG3/j;

    const/4 v2, 0x6

    invoke-direct {v1, v2}, LG3/j;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private lambda$onFlashReady$9(Ljava/lang/Runnable;)V
    .locals 6

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v0

    const-class v1, Lv2/F0;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv2/F0;

    if-eqz v0, :cond_9

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    invoke-interface {v1}, Lk6/k;->T()Ll9/a;

    move-result-object v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->T()Ll9/a;

    move-result-object v1

    invoke-virtual {v1}, Ll9/a;->B()Landroid/hardware/camera2/CaptureResult;

    move-result-object v1

    iget-object v3, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v3}, Lk6/k;->c()Ll9/h;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lv2/F0;->h(Landroid/hardware/camera2/CaptureResult;Ll9/h;)V

    iget-object v3, v0, Lv2/F0;->b:Lja/e;

    iget v3, v3, Lja/e;->c:I

    const/4 v4, 0x1

    if-nez v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    if-eqz v3, :cond_2

    iput-boolean v2, p0, Lcom/android/camera/module/Camera2Module;->mNeedDelaySoundForCapture:Z

    iget v0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v0}, Lm6/x;->k(I)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getSuperNightCbImpl()Lm6/K;

    move-result-object v0

    invoke-virtual {v0, v2, v4, v2}, Lm6/K;->a(IZZ)V

    :cond_1
    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mNightManager:Lm6/x;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lm6/x;->l(Landroid/hardware/camera2/CaptureResult;Ll9/B1$a;)V

    goto :goto_1

    :cond_2
    invoke-virtual {v0}, Lv2/F0;->c()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mNeedDelaySoundForCapture:Z

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mNightManager:Lm6/x;

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->getPreviewSnapParam()Ll9/B1$a;

    move-result-object v3

    invoke-virtual {v0, v1, v3, v4}, Lm6/x;->h(Landroid/hardware/camera2/CaptureResult;Ll9/B1$a;Z)V

    :cond_3
    :goto_1
    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mNeedDelaySoundForCapture:Z

    if-eqz v0, :cond_4

    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Lcom/android/camera/module/Camera2Module;->playCameraSound(I)V

    :cond_4
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v0

    invoke-static {v0}, Lcom/android/camera/data/data/r;->U(I)Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    const-string v1, "Camera2Module"

    if-eqz v0, :cond_5

    iget v0, v0, Lm6/m;->D:I

    const v3, 0x48454946

    if-ne v0, v3, :cond_5

    const-string v0, "onFlashReady : Reset format for for night live shot!"

    invoke-static {v1, v0}, Lcom/android/camera/log/LogK;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    const/16 v3, 0x100

    iput v3, v0, Ll9/i0;->Y:I

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->getPreviewSnapParam()Ll9/B1$a;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput v3, v0, Ll9/B1$a;->m:I

    :cond_5
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    invoke-virtual {v0}, Ll9/i0;->a()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v3}, Lk6/k;->K0()Ll9/h0;

    move-result-object v3

    iget-object v3, v3, Ll9/h0;->a:Ll9/i0;

    invoke-virtual {v3}, Ll9/i0;->b()Ljava/lang/String;

    sget-object v3, Ll7/P;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    if-eqz v0, :cond_6

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lsv/i;->F(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_6
    const-string v3, ""

    :goto_2
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_8

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    const-string v5, "MV"

    if-nez v4, :cond_7

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7

    goto :goto_3

    :cond_7
    invoke-virtual {v5, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onFlashReady : Update image name for night live shot. title = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/android/camera/log/LogK;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v1

    const/16 v3, 0x17

    invoke-static {v3, v1}, LQh/h;->l(I[Ljava/lang/Object;)V

    const-string v1, ".jpg"

    invoke-static {v0, v1}, Ll7/P;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_8
    :goto_3
    if-eqz v0, :cond_9

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->isParallel()Z

    move-result v3

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->isRefuseOffer()Z

    move-result p0

    invoke-virtual {v1, v0, v3, p0, v2}, Ll9/h0;->X(Ljava/lang/String;ZZZ)V

    :cond_9
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private static synthetic lambda$onPictureTakenFinished$20(Landroid/os/Handler;)V
    .locals 1

    const/16 v0, 0x32

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method private lambda$onPreviewPixelsRead$19([BII)V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mAnchorPreviewCb:Ll9/a$a;

    sget-boolean v1, LPe/c;->j:Z

    sget-object v1, LPe/c$b;->a:LPe/c;

    iget-object v1, v1, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0, p2, p3, p1}, Ll9/a$a;->c(II[B)V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private synthetic lambda$onShutter$26(Ll9/x1;)V
    .locals 1

    iget-object p0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {p0}, Lcom/android/camera/module/f0;->Ui()LJu/A;

    move-result-object p0

    sget-object v0, LLu/c;->a:LLu/c;

    iget-boolean p1, p1, Ll9/x1;->f:Z

    xor-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-interface {p0, v0, p1}, LJu/A;->s1(LLu/c;[Ljava/lang/Object;)V

    return-void
.end method

.method private lambda$onShutter$27()V
    .locals 0

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    iget-object p0, p0, Ll9/h0;->a:Ll9/i0;

    invoke-virtual {p0}, Ll9/i0;->b()Ljava/lang/String;

    return-void
.end method

.method private synthetic lambda$onShutter$28(Ll9/x1;)V
    .locals 1

    iget-boolean v0, p1, Ll9/x1;->c:Z

    iget-boolean p1, p1, Ll9/x1;->d:Z

    invoke-virtual {p0, v0, p1}, Lcom/android/camera/module/Camera2Module;->playSoundOrReadPixel(ZZ)V

    return-void
.end method

.method private lambda$onShutter$29()V
    .locals 0

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    iget-object p0, p0, Ll9/h0;->a:Ll9/i0;

    invoke-virtual {p0}, Ll9/i0;->b()Ljava/lang/String;

    return-void
.end method

.method private synthetic lambda$onShutter$30(Ll9/x1;)V
    .locals 0

    iget-boolean p1, p1, Ll9/x1;->f:Z

    invoke-virtual {p0, p1}, Lcom/xiaomi/camera/module/PhotoBase;->playSoundNoPreviewThumbnail(Z)V

    return-void
.end method

.method private synthetic lambda$onShutter$31(Ll9/x1;)V
    .locals 0

    iget-boolean p1, p1, Ll9/x1;->f:Z

    invoke-virtual {p0, p1}, Lcom/xiaomi/camera/module/PhotoBase;->playSoundNoPreviewThumbnail(Z)V

    return-void
.end method

.method private static synthetic lambda$onSingleTapUp$41(LR6/v0;)V
    .locals 1

    const/4 v0, 0x1

    invoke-interface {p0, v0}, LR6/v0;->Dr(Z)V

    return-void
.end method

.method private lambda$onTiltShiftSwitched$42(ZLR6/v0;)V
    .locals 3

    invoke-interface {p2}, LR6/v0;->Zo()V

    const/4 v0, 0x2

    const/4 v1, 0x5

    filled-new-array {v0, v1}, [I

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/camera/module/y;->updatePreferenceTrampoline([I)V

    invoke-interface {p2}, LR6/v0;->Ea()V

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v0

    const-class v1, Lv2/E;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv2/E;

    iget-boolean v1, v0, Lv2/E;->f:Z

    if-eqz v1, :cond_0

    xor-int/lit8 p0, p1, 0x1

    invoke-interface {p2, p0}, LR6/v0;->Xa(Z)V

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->c()Ll9/h;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v2

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getActualCameraId()I

    move-result p0

    invoke-static {v2, p0, v1}, Lv2/E;->z(IILl9/h;)Z

    move-result p0

    iput-boolean p0, v0, Lv2/E;->f:Z

    if-eqz p0, :cond_1

    xor-int/lit8 p0, p1, 0x1

    invoke-interface {p2, p0}, LR6/v0;->Xa(Z)V

    :cond_1
    :goto_0
    invoke-interface {p2}, LR6/v0;->y7()V

    return-void
.end method

.method private static synthetic lambda$performKeyClicked$44(ZLR6/d;)V
    .locals 0

    invoke-interface {p1, p0}, LR6/d;->Ga(Z)V

    return-void
.end method

.method private static synthetic lambda$performKeyClicked$45(LR6/M0;)V
    .locals 1

    const/4 v0, 0x0

    invoke-interface {p0, v0}, LR6/M0;->Jk(Z)Z

    return-void
.end method

.method private static synthetic lambda$performKeyClicked$46(Landroid/view/KeyEvent;LR6/N;)Ljava/lang/Boolean;
    .locals 0

    invoke-interface {p1, p0}, LR6/N;->r6(Landroid/view/InputEvent;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$performKeyClicked$47(LR6/y0;)V
    .locals 1

    sget-object v0, Le2/h;->b:Le2/h;

    invoke-interface {p0, v0}, LR6/y0;->onShot(Le2/h;)V

    return-void
.end method

.method private static synthetic lambda$performKeyClicked$48(LR6/Z;)V
    .locals 1

    const/16 v0, 0x14

    invoke-interface {p0, v0}, LR6/Z;->o4(I)V

    return-void
.end method

.method private static synthetic lambda$performKeyClicked$49(Landroid/view/KeyEvent;LR6/N;)Ljava/lang/Boolean;
    .locals 0

    invoke-interface {p1, p0}, LR6/N;->r6(Landroid/view/InputEvent;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$performMiHandlePressed$51(Landroid/view/KeyEvent;LR6/N;)Ljava/lang/Boolean;
    .locals 0

    invoke-interface {p1, p0}, LR6/N;->rc(Landroid/view/KeyEvent;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$playCameraSound$10(LR6/Z;)V
    .locals 1

    const/16 v0, 0xbe

    invoke-interface {p0, v0}, LR6/Z;->o4(I)V

    return-void
.end method

.method private synthetic lambda$playCameraSound$11(LR6/l1;)V
    .locals 1

    iget-object p0, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {p0}, Lk6/g;->W()I

    move-result p0

    const/16 v0, 0x8c

    invoke-interface {p1, v0}, LR6/l1;->mo(I)I

    move-result p1

    if-nez p1, :cond_0

    const/16 p1, 0x78

    if-eq p0, p1, :cond_0

    const/16 p1, 0xa0

    if-eq p0, p1, :cond_0

    const/16 p1, 0x64

    if-eq p0, p1, :cond_0

    invoke-static {}, LR6/Z;->a()Ljava/util/Optional;

    move-result-object p0

    new-instance p1, LC3/b;

    const/16 v0, 0x10

    invoke-direct {p1, v0}, LC3/b;-><init>(I)V

    invoke-virtual {p0, p1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    :cond_0
    return-void
.end method

.method private static synthetic lambda$prepareForKeyCamera$43(Landroid/view/KeyEvent;Landroid/view/KeyEvent$DispatcherState;)Ljava/lang/Boolean;
    .locals 0

    invoke-virtual {p1, p0}, Landroid/view/KeyEvent$DispatcherState;->isTracking(Landroid/view/KeyEvent;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private lambda$prepareNormalCapture$2(LR6/Z;)V
    .locals 1

    iget-object p0, p0, Lcom/android/camera/module/y;->mAppStateMgr:Lk6/b;

    check-cast p0, Lk6/a;

    iget p0, p0, Lk6/a;->c:I

    const/4 v0, -0x1

    if-ne v0, p0, :cond_0

    const/4 p0, 0x0

    :cond_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, LR6/Z;->e5(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$prepareNormalCapture$3(LR6/v0;)[Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->D()Landroid/util/Size;

    move-result-object p0

    invoke-interface {p1, p0}, LR6/v0;->ko(Landroid/util/Size;)[Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$prepareNormalCapture$4()V
    .locals 1

    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lcom/android/camera/module/Camera2Module;->playCameraSound(I)V

    return-void
.end method

.method private lambda$setFrameAvailable$13()V
    .locals 13

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "ParallelManager"

    const-string v2, "initParallelSession: E"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    invoke-static {v1, v2, v4}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, v0, Lw6/b;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/module/Camera2Module;

    if-nez v1, :cond_0

    const-string v0, "ParallelManager"

    const-string v1, "initParallelSession: module is null"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_0
    iget-object v2, v0, Lw6/b;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/camera/module/Camera2Module;

    if-nez v2, :cond_1

    goto/16 :goto_3

    :cond_1
    invoke-virtual {v2}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v4

    invoke-virtual {v2}, Lcom/android/camera/module/Camera2Module;->getRawCallbackType()I

    move-result v5

    invoke-virtual {v2}, Lcom/android/camera/module/Camera2Module;->getGraphDescriptorBean()Lcom/xiaomi/engine/GraphDescriptorBean;

    move-result-object v6

    const-string v7, "ParallelManager"

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "configParallelSession: algorithmOutputSize = "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v9, v2, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v9, v9, Lm6/m;->A:Landroid/util/Size;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-array v9, v3, [Ljava/lang/Object;

    const-string v10, "ParallelManager"

    const-string v11, "configParallelSession:         pictureSize = "

    invoke-static {v7, v8, v9, v11}, LE1/c0;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v2}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v8

    invoke-interface {v8}, Lk6/k;->D()Landroid/util/Size;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-array v8, v3, [Ljava/lang/Object;

    const-string v9, "ParallelManager"

    const-string v11, "configParallelSession:          outputSize = "

    invoke-static {v10, v7, v8, v11}, LE1/c0;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v2, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v8, v8, Lm6/m;->B:Landroid/util/Size;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-array v8, v3, [Ljava/lang/Object;

    const-string v10, "ParallelManager"

    const-string v11, "configParallelSession:        outputFormat = "

    invoke-static {v9, v7, v8, v11}, LE1/c0;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v2, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget v8, v8, Lm6/m;->D:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-array v8, v3, [Ljava/lang/Object;

    invoke-static {v10, v7, v8}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v7, v2, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    invoke-virtual {v2}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v8

    invoke-interface {v8}, Lk6/k;->D()Landroid/util/Size;

    move-result-object v8

    iget-object v9, v7, Lm6/m;->A:Landroid/util/Size;

    if-eqz v9, :cond_2

    move-object v8, v9

    :cond_2
    sget-boolean v9, LPe/c;->j:Z

    sget-object v9, LPe/c$b;->a:LPe/c;

    invoke-virtual {v9}, LPe/c;->U2()Z

    move-result v10

    const/4 v11, 0x1

    const/16 v12, 0x23

    if-nez v10, :cond_3

    invoke-virtual {v9}, LPe/c;->C2()V

    goto :goto_0

    :cond_3
    const/16 v9, 0xa3

    if-ne v4, v9, :cond_4

    if-eqz v8, :cond_4

    new-instance v4, Lcom/xiaomi/engine/BufferFormat;

    invoke-virtual {v8}, Landroid/util/Size;->getWidth()I

    move-result v5

    invoke-virtual {v8}, Landroid/util/Size;->getHeight()I

    move-result v7

    invoke-direct {v4, v5, v7, v12, v6}, Lcom/xiaomi/engine/BufferFormat;-><init>(IIILcom/xiaomi/engine/GraphDescriptorBean;)V

    goto/16 :goto_2

    :cond_4
    :goto_0
    and-int/lit8 v9, v5, 0x28

    if-eqz v9, :cond_5

    move v9, v11

    goto :goto_1

    :cond_5
    move v9, v3

    :goto_1
    const/16 v10, 0x20

    if-eqz v9, :cond_7

    iget-object v9, v7, Lm6/m;->y:Landroid/util/Size;

    if-eqz v9, :cond_7

    const/16 v5, 0xad

    if-ne v4, v5, :cond_6

    new-instance v4, Lcom/xiaomi/engine/BufferFormat;

    iget-object v5, v7, Lm6/m;->y:Landroid/util/Size;

    invoke-virtual {v5}, Landroid/util/Size;->getWidth()I

    move-result v5

    iget-object v7, v7, Lm6/m;->y:Landroid/util/Size;

    invoke-virtual {v7}, Landroid/util/Size;->getHeight()I

    move-result v7

    invoke-direct {v4, v5, v7, v10, v6}, Lcom/xiaomi/engine/BufferFormat;-><init>(IIILcom/xiaomi/engine/GraphDescriptorBean;)V

    goto :goto_2

    :cond_6
    new-instance v4, Lcom/xiaomi/engine/BufferFormat;

    invoke-virtual {v8}, Landroid/util/Size;->getWidth()I

    move-result v5

    invoke-virtual {v8}, Landroid/util/Size;->getHeight()I

    move-result v7

    invoke-direct {v4, v5, v7, v12, v6}, Lcom/xiaomi/engine/BufferFormat;-><init>(IIILcom/xiaomi/engine/GraphDescriptorBean;)V

    goto :goto_2

    :cond_7
    and-int/lit8 v4, v5, 0x10

    if-eqz v4, :cond_9

    iget-object v4, v7, Lm6/m;->y:Landroid/util/Size;

    if-eqz v4, :cond_9

    new-instance v4, Lcom/xiaomi/engine/BufferFormat;

    invoke-virtual {v8}, Landroid/util/Size;->getWidth()I

    move-result v5

    invoke-virtual {v8}, Landroid/util/Size;->getHeight()I

    move-result v9

    invoke-direct {v4, v5, v9, v10, v6}, Lcom/xiaomi/engine/BufferFormat;-><init>(IIILcom/xiaomi/engine/GraphDescriptorBean;)V

    invoke-virtual {v4, v12}, Lcom/xiaomi/engine/BufferFormat;->setBufferFormat(I)V

    const-string v5, "configParallelSession: override output format to YUV_420_888"

    new-array v6, v3, [Ljava/lang/Object;

    const-string v9, "LoadStreamSizeBase"

    invoke-static {v9, v5, v6}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v5, v7, Lm6/m;->y:Landroid/util/Size;

    invoke-virtual {v8, v5}, Landroid/util/Size;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    sget-object v5, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    iget-object v5, v7, Lm6/m;->y:Landroid/util/Size;

    invoke-virtual {v5}, Landroid/util/Size;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8}, Landroid/util/Size;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "configParallelSession: input size: "

    const-string v8, ", output size: "

    invoke-static {v7, v5, v8, v6}, LE1/c0;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-array v6, v3, [Ljava/lang/Object;

    invoke-static {v9, v5, v6}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_8
    invoke-static {}, Lcom/android/camera/data/data/w;->e()V

    goto :goto_2

    :cond_9
    new-instance v4, Lcom/xiaomi/engine/BufferFormat;

    invoke-virtual {v8}, Landroid/util/Size;->getWidth()I

    move-result v5

    invoke-virtual {v8}, Landroid/util/Size;->getHeight()I

    move-result v7

    invoke-direct {v4, v5, v7, v12, v6}, Lcom/xiaomi/engine/BufferFormat;-><init>(IIILcom/xiaomi/engine/GraphDescriptorBean;)V

    :goto_2
    iget-object v5, v2, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v5, v5, Lm6/m;->z:Landroid/util/Size;

    if-eqz v5, :cond_a

    invoke-static {}, Lcom/android/camera/data/data/I;->H()Z

    move-result v5

    if-nez v5, :cond_a

    iget-object v2, v2, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v2, v2, Lm6/m;->z:Landroid/util/Size;

    invoke-virtual {v4, v2}, Lcom/xiaomi/engine/BufferFormat;->setDepthBufferSize(Landroid/util/Size;)V

    :cond_a
    const-string v2, "ParallelManager"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "configParallelSession: bufferFormat is "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-array v6, v3, [Ljava/lang/Object;

    invoke-static {v2, v5, v6}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object v2, LMp/g$c;->a:LMp/g;

    invoke-virtual {v2}, LMp/g;->a()LMp/g$b;

    move-result-object v2

    if-eqz v2, :cond_b

    invoke-virtual {v2, v4}, LMp/g$b;->b(Lcom/xiaomi/engine/BufferFormat;)V

    iget-object v2, v0, Lw6/b;->c:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iput-boolean v11, v0, Lw6/b;->b:Z

    monitor-exit v2

    goto :goto_3

    :catchall_0
    move-exception p0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_b
    :goto_3
    sget-object v2, LMp/g$c;->a:LMp/g;

    invoke-virtual {v2}, LMp/g;->a()LMp/g$b;

    move-result-object v2

    if-nez v2, :cond_c

    const-string v0, "ParallelManager"

    const-string v1, "initParallelSession: X. Null binder!"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_4

    :cond_c
    iget-boolean v4, v0, Lw6/b;->g:Z

    if-nez v4, :cond_d

    invoke-virtual {v0}, Lw6/b;->b()V

    :cond_d
    invoke-virtual {v1}, Lcom/android/camera/module/y;->getModuleCallback()Lcom/android/camera/module/f0;

    move-result-object v0

    if-eqz v0, :cond_e

    invoke-interface {v0}, Lcom/android/camera/module/f0;->G7()Ll7/l;

    move-result-object v0

    invoke-virtual {v2, v0}, LMp/g$b;->q(Ll7/l;)V

    :cond_e
    iget-object v0, v1, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v0, v0, Lm6/m;->B:Landroid/util/Size;

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v0

    iget-object v4, v1, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v4, v4, Lm6/m;->B:Landroid/util/Size;

    invoke-virtual {v4}, Landroid/util/Size;->getHeight()I

    move-result v4

    iget-object v1, v1, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget v1, v1, Lm6/m;->D:I

    invoke-static {}, LMp/g;->b()Lcom/xiaomi/camera/imagecodec/Reprocessor;

    move-result-object v5

    invoke-interface {v5, v0, v4, v1}, Lcom/xiaomi/camera/imagecodec/Reprocessor;->setOutputPictureSpec(III)V

    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    invoke-virtual {v0}, LPe/c;->x0()V

    invoke-virtual {v2}, LMp/g$b;->r()V

    const-string v0, "ParallelManager"

    const-string v1, "initParallelSession: X"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_4
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->checkIntentAndCapture()V

    return-void
.end method

.method private static lambda$setOrientationParameter$40(Ljava/lang/ref/Reference;)V
    .locals 1

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/camera/module/Camera2Module;

    if-eqz p0, :cond_0

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/module/y;->mAppStateMgr:Lk6/b;

    check-cast p0, Lk6/a;

    iget p0, p0, Lk6/a;->c:I

    invoke-virtual {v0, p0}, Ll9/h0;->B(I)V

    :cond_0
    return-void
.end method

.method private static synthetic lambda$setRemoteCapture$54(LR6/l1;)V
    .locals 1

    const/4 v0, -0x1

    invoke-interface {p0, v0}, LR6/l1;->Bc(I)V

    return-void
.end method

.method private static synthetic lambda$showPostCaptureAlert$32(LR6/v0;)V
    .locals 2

    const/4 v0, 0x0

    invoke-interface {p0, v0}, LR6/v0;->Wa(Z)V

    const/4 v1, 0x7

    invoke-interface {p0, v1}, LR6/v0;->zh(I)V

    invoke-interface {p0, v0}, LR6/v0;->Kl(Z)V

    return-void
.end method

.method private synthetic lambda$showPostCaptureAlert$33(LR6/Y0;)V
    .locals 2

    iget-object p0, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, LJu/m;

    const/4 v1, 0x6

    invoke-direct {v0, p1, v1}, LJu/m;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private lambda$showPostCaptureAlert$34(Ljava/util/Optional;)V
    .locals 1

    iget-object p0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/android/camera/module/f0;->vh()LH8/c;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    move-object v0, p0

    check-cast v0, Lcom/android/camera/ui/suspendshutter/V9SuspendShutterButton;

    iget-boolean v0, v0, Lcom/android/camera/ui/suspendshutter/V9SuspendShutterButton;->n:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    invoke-interface {p0, v0}, LH8/c;->setSuspendShutterVisibility(I)V

    :cond_1
    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, LR6/l0;

    invoke-interface {p0}, LR6/l0;->g()V

    return-void
.end method

.method private static synthetic lambda$startNormalCapture$5()V
    .locals 0

    return-void
.end method

.method private static lambda$startNormalCapture$6(Landroidx/fragment/app/l;)V
    .locals 11

    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    invoke-virtual {v0}, LPe/c;->j0()V

    invoke-static {}, Lcom/xiaomi/camera/basic/Global;->getApplication()Landroid/app/Application;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f14136a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {}, Lcom/xiaomi/camera/basic/Global;->getApplication()Landroid/app/Application;

    move-result-object v0

    const v1, 0x7f14062d

    invoke-virtual {v0, v1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v5

    new-instance v6, Lcom/android/camera/module/G;

    const/4 v0, 0x0

    invoke-direct {v6, v0}, Lcom/android/camera/module/G;-><init>(I)V

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v3, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v2, p0

    invoke-static/range {v2 .. v10}, LMr/B;->e(Landroid/content/Context;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;Ljava/lang/CharSequence;LJs/f;Ljava/lang/String;Ljava/lang/Runnable;)Lmiuix/appcompat/app/k;

    return-void
.end method

.method private static synthetic lambda$tryRemoveCountDownMessage$14(LR6/n1;)V
    .locals 1

    const/4 v0, 0x0

    invoke-interface {p0, v0}, LR6/n1;->Jj(Z)V

    return-void
.end method

.method private static synthetic lambda$updateDecodePreview$38(Lhi/e;Landroid/media/Image;Ll9/a;I)Z
    .locals 0

    invoke-virtual {p0, p1}, Lhi/e;->b(Landroid/media/Image;)V

    const/4 p0, 0x1

    return p0
.end method

.method private lambda$updateDecodePreview$39(Ll9/a;)V
    .locals 4

    const-string v0, "Camera2Module"

    const-string v1, "[WTP] mCacheImageDecoder#startDecode E"

    invoke-static {v0, v1}, Lcom/android/camera/log/Log;->v(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/camera/module/Camera2Module;->mCacheImageDecoder:Lw6/a;

    if-eqz v1, :cond_1

    const-string v1, "[WTP] mCacheImageDecoder#startDecode startDecode"

    invoke-static {v0, v1}, Lcom/android/camera/log/Log;->v(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    iget-object v1, p0, Lcom/android/camera/module/Camera2Module;->mCacheImageDecoder:Lw6/a;

    iget-object v1, v1, Lw6/a;->k:LB4/f;

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1}, Ll9/a;->g1(Ll9/a$k;LB4/f;)V

    :cond_0
    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mCacheImageDecoder:Lw6/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x0

    new-array v1, p1, [Ljava/lang/Object;

    const-string v2, "CacheImageDecoder"

    const-string/jumbo v3, "start decode"

    invoke-static {v2, v3, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p0, p0, Lw6/a;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "cache image start decode success"

    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {v2, p0, p1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    const-string p0, "[WTP] mCacheImageDecoder#startDecode X"

    invoke-static {v0, p0}, Lcom/android/camera/log/Log;->v(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$updateEnablePreviewThumbnail$25(Lcom/android/camera/module/f0;)V
    .locals 0

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->enabledPreviewThumbnail()Z

    move-result p0

    invoke-interface {p1, p0}, Lcom/android/camera/module/f0;->Lk(Z)V

    return-void
.end method

.method public static synthetic lg(LR6/d;)V
    .locals 0

    invoke-static {p0}, Lcom/android/camera/module/Camera2Module;->lambda$announceAccessAfterPictureTakenFinished$21(LR6/d;)V

    return-void
.end method

.method public static synthetic mm(Lcom/android/camera/module/Camera2Module;Ll9/x1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/camera/module/Camera2Module;->lambda$onShutter$28(Ll9/x1;)V

    return-void
.end method

.method private needZslSound(Ll9/B1;)Z
    .locals 3

    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    invoke-virtual {v0}, LPe/c;->r1()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean p0, p1, Ll9/B1;->c:Z

    return p0

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    iget v1, p1, Ll9/B1;->h:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    iget v1, p1, Ll9/B1;->f:I

    if-eqz v1, :cond_1

    iget v1, p1, Ll9/B1;->a:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    iget-boolean p1, p1, Ll9/B1;->c:Z

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lcom/android/camera/module/Camera2Module;->mNeedDelaySoundForCapture:Z

    if-nez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    move p1, v0

    :goto_0
    if-eqz p1, :cond_2

    iget p0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {p0}, Lm6/x;->f(I)Z

    move-result p0

    if-eqz p0, :cond_2

    return v0

    :cond_2
    return p1
.end method

.method private onCameraOpened()V
    .locals 10

    const/4 v0, 0x1

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->c()Ll9/h;

    move-result-object v1

    iget-object v2, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->b0()Z

    move-result v2

    const/16 v3, 0xab

    const/4 v4, 0x0

    if-nez v2, :cond_2

    iget v2, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v5, 0xa3

    if-eq v2, v5, :cond_0

    const/16 v5, 0xcd

    if-ne v2, v5, :cond_2

    :cond_0
    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v2

    if-nez v1, :cond_1

    move v5, v4

    goto :goto_0

    :cond_1
    invoke-virtual {v1, v4}, Ll9/h;->g(Z)I

    move-result v5

    :goto_0
    invoke-virtual {v2, v5}, Lcom/xiaomi/camera/effect/EffectController;->Y(I)V

    goto :goto_2

    :cond_2
    iget v2, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    if-ne v2, v3, :cond_4

    sget-boolean v2, LPe/c;->j:Z

    sget-object v2, LPe/c$b;->a:LPe/c;

    iget-object v2, v2, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v2

    if-nez v1, :cond_3

    move v5, v4

    goto :goto_1

    :cond_3
    invoke-virtual {v1, v0}, Ll9/h;->g(Z)I

    move-result v5

    :goto_1
    invoke-virtual {v2, v5}, Lcom/xiaomi/camera/effect/EffectController;->Y(I)V

    goto :goto_2

    :cond_4
    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v2

    invoke-virtual {v2, v4}, Lcom/xiaomi/camera/effect/EffectController;->Y(I)V

    :goto_2
    invoke-virtual {p0}, Lcom/android/camera/module/y;->initializeFocusManager()V

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->initZoomMapControllerIfNeeded()V

    new-instance v2, LG4/f;

    const/4 v5, 0x7

    invoke-direct {v2, p0, v5}, LG4/f;-><init>(Ljava/lang/Object;I)V

    const-string/jumbo v5, "updatePreferenceTrampoline(CAMERA_TYPES_INIT)"

    invoke-static {v5, v2}, LMr/o0;->b(Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->boostCameraForCapture()V

    iget-object v2, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v2, v2, Lw6/b;->e:Z

    if-eqz v2, :cond_9

    iget v2, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    if-ne v2, v3, :cond_8

    iget-object v2, v1, Ll9/h;->m0:[B

    if-nez v2, :cond_6

    sget-object v2, Lia/v0;->G:Lia/C0;

    invoke-virtual {v2}, Lia/C0;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ll9/h;->S0(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    sget v3, Lia/D0;->a:I

    iget-object v5, v1, Ll9/h;->d:Landroid/hardware/camera2/CameraCharacteristics;

    invoke-static {v5, v2, v3}, Lia/D0;->i(Landroid/hardware/camera2/CameraCharacteristics;Lia/C0;I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    iput-object v2, v1, Ll9/h;->m0:[B

    goto :goto_3

    :cond_5
    new-array v2, v4, [B

    iput-object v2, v1, Ll9/h;->m0:[B

    :cond_6
    :goto_3
    iget-object v2, v1, Ll9/h;->m0:[B

    iget-object v3, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v3}, Lk6/k;->T()Ll9/a;

    move-result-object v3

    iget v3, v3, Ll9/a;->a:I

    invoke-direct {p0, v3}, Lcom/android/camera/module/Camera2Module;->getCalibrationDataFileName(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v2, :cond_8

    array-length v5, v2

    if-nez v5, :cond_7

    goto :goto_4

    :cond_7
    array-length v5, v2

    invoke-static {v5, v3, v2}, LLr/b;->a(ILjava/lang/String;[B)Z

    :cond_8
    :goto_4
    iget-object v2, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    invoke-virtual {v2}, Lw6/b;->b()V

    :cond_9
    invoke-static {v1}, Ll9/i;->W1(Ll9/h;)Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-static {v1}, Ll9/i;->j(Ll9/h;)I

    move-result v2

    invoke-static {}, Lv6/f;->R()Lv6/f;

    move-result-object v3

    invoke-virtual {v3}, Lv6/f;->u()I

    move-result v3

    if-ne v2, v3, :cond_16

    iget-object v2, v1, Ll9/h;->P2:[Lja/y;

    if-nez v2, :cond_10

    sget-object v2, Lia/v0;->e1:Lia/C0;

    invoke-virtual {v2}, Lia/C0;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ll9/h;->S0(Ljava/lang/String;)Z

    move-result v3

    const-string v5, "CameraCapabilities"

    if-eqz v3, :cond_f

    const v3, 0xdead

    iget-object v6, v1, Ll9/h;->d:Landroid/hardware/camera2/CameraCharacteristics;

    invoke-static {v6, v2, v3}, Lia/D0;->i(Landroid/hardware/camera2/CameraCharacteristics;Lia/C0;I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    if-eqz v2, :cond_c

    array-length v3, v2

    const/16 v6, 0x8

    if-ge v3, v6, :cond_a

    goto :goto_7

    :cond_a
    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    :goto_5
    invoke-virtual {v2}, Ljava/nio/Buffer;->hasRemaining()Z

    move-result v6

    if-eqz v6, :cond_b

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v6

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v7

    new-array v8, v7, [B

    invoke-virtual {v2, v8}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    new-instance v9, Lja/y;

    invoke-direct {v9, v6, v7, v8}, Lja/y;-><init>(II[B)V

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_b
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Lja/y;

    move v6, v4

    :goto_6
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v6, v7, :cond_e

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lja/y;

    aput-object v7, v2, v6

    add-int/2addr v6, v0

    goto :goto_6

    :cond_c
    :goto_7
    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    if-nez v2, :cond_d

    move v2, v4

    goto :goto_8

    :cond_d
    array-length v2, v2

    :goto_8
    const-string v3, "Expected size should be 8, but got: "

    invoke-static {v2, v3}, LUs/c;->b(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    const-string v6, "SatFusionCalibrationData"

    invoke-static {v6, v2, v3}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v2, 0x0

    :cond_e
    iput-object v2, v1, Ll9/h;->P2:[Lja/y;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getSatFusionCalibrationDataArray: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Ll9/h;->P2:[Lja/y;

    invoke-static {v3}, Ljava/util/Arrays;->deepToString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {v5, v2, v3}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_9

    :cond_f
    const-string v2, "getSatFusionCalibrationInfoArray: tag undefined"

    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {v5, v2, v3}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v2, v4, [Lja/y;

    iput-object v2, v1, Ll9/h;->P2:[Lja/y;

    :cond_10
    :goto_9
    iget-object v1, v1, Ll9/h;->P2:[Lja/y;

    if-eqz v1, :cond_16

    array-length v2, v1

    if-nez v2, :cond_11

    goto :goto_d

    :cond_11
    array-length v2, v1

    :goto_a
    if-ge v4, v2, :cond_16

    aget-object v3, v1, v4

    iget v5, v3, Lja/y;->a:I

    const/16 v6, 0x14

    if-eq v5, v6, :cond_14

    const/16 v6, 0x15

    if-eq v5, v6, :cond_13

    const/high16 v6, 0x140000

    if-eq v5, v6, :cond_14

    const v6, 0x140017

    if-eq v5, v6, :cond_12

    const/high16 v6, 0x150000

    if-eq v5, v6, :cond_13

    const v6, 0x170014

    if-eq v5, v6, :cond_12

    const-string v6, "back_dual_camera_caldata_"

    invoke-static {v5, v6}, LUs/c;->b(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_b

    :cond_12
    const-string v6, "back_dual_camera_caldata_tut.bin"

    goto :goto_b

    :cond_13
    const-string v6, "back_dual_camera_caldata_wu.bin"

    goto :goto_b

    :cond_14
    const-string v6, "back_dual_camera_caldata.bin"

    :goto_b
    iget-object v7, v3, Lja/y;->c:[B

    iget v3, v3, Lja/y;->b:I

    invoke-static {v3, v6, v7}, LLr/b;->a(ILjava/lang/String;[B)Z

    move-result v7

    const-string v8, "CalibrationUtil"

    if-eqz v7, :cond_15

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v5, v6, v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "Sat fusion calibration data successfully saved: %d@%s@%d"

    invoke-static {v8, v5, v3}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_c

    :cond_15
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v5, v6, v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "Sat fusion calibration data not saved: %d@%s@%d"

    invoke-static {v8, v5, v3}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_c
    add-int/2addr v4, v0

    goto :goto_a

    :cond_16
    :goto_d
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->needKeepCoverView()Z

    move-result v0

    if-nez v0, :cond_17

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->startPreviewOnCameraOpened()V

    :cond_17
    invoke-virtual {p0}, Lcom/android/camera/module/y;->updateAutoHibernation()V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/camera/module/Camera2Module;->mOnResumeTime:J

    iget-object v0, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    iget-object p0, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    const/16 v0, 0x1f

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public static synthetic oo(Lcom/android/camera/module/Camera2Module;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->lambda$notifyFirstFrameArrived$37()V

    return-void
.end method

.method private performMiHandlePressed(ILandroid/view/KeyEvent;)V
    .locals 3
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportMiHandle"
        type = 0x0
    .end annotation

    invoke-static {}, LR6/N;->a()Ljava/util/Optional;

    move-result-object v0

    new-instance v1, LK4/M;

    const/4 v2, 0x1

    invoke-direct {v1, p2, v2}, LK4/M;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/android/camera/module/Camera2Module;->doKeyShutterLongPress(ILandroid/view/KeyEvent;Z)V

    return-void

    :cond_0
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0, p1, p2}, Lcom/android/camera/module/Camera2Module;->doKeyShutterSnap(ILandroid/view/KeyEvent;)V

    :cond_1
    return-void
.end method

.method public static synthetic po(Lcom/android/camera/module/Camera2Module;LR6/v0;)[Landroid/graphics/RectF;
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/camera/module/Camera2Module;->lambda$getDebugInfo$52(LR6/v0;)[Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method private prepareForKeyCamera(Landroid/view/KeyEvent;)Z
    .locals 2

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->startTracking()V

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getWindowOpt()Ljava/util/Optional;

    move-result-object p0

    new-instance v0, LE4/h;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, LE4/h;-><init>(I)V

    invoke-virtual {p0, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    new-instance v0, LR5/C;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, LR5/C;-><init>(I)V

    invoke-virtual {p0, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    new-instance v0, Lcom/android/camera/module/D;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/android/camera/module/D;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p0, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private prepareNoParallelQuickShotStatus(Ll9/B1$a;)V
    .locals 4
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0, p1}, Lk6/k;->G0(Ll9/B1$a;)Z

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->t()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move p1, v1

    goto :goto_1

    :cond_1
    :goto_0
    move p1, v0

    :goto_1
    iget-object v2, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v2, v2, Lw6/b;->e:Z

    if-nez v2, :cond_3

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->b0()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getFixTimeFrontCamera()J

    move-result-wide v2

    long-to-int p1, v2

    iput p1, p0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    goto :goto_2

    :cond_2
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getFixTimeBackCamera()J

    move-result-wide v2

    long-to-int p1, v2

    iput p1, p0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    :goto_2
    iget p1, p0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    if-gtz p1, :cond_3

    sget-boolean p1, LPe/c;->j:Z

    sget-object p1, LPe/c$b;->a:LPe/c;

    iget-object p1, p1, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {p1}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->K()I

    move-result p1

    iput p1, p0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    :cond_3
    iget p1, p0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    if-lez p1, :cond_4

    iget-object p1, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    const/16 v0, 0x4b

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p1, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    iget v2, p0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    int-to-long v2, v2

    invoke-virtual {p1, v0, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "prepareNoParallelQuickShotStatus: send MSG_FIXED_SNAP_SHOT_DELAY_TIME "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    const-string v2, "Camera2Module"

    invoke-static {v2, p1, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-boolean v1, p0, Lcom/android/camera/module/Camera2Module;->mDelayTimeReturned:Z

    return-void

    :cond_4
    iput-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mDelayTimeReturned:Z

    return-void
.end method

.method private prepareQuickShotStatus(Ll9/B1$a;)V
    .locals 8

    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    invoke-virtual {v0}, LPe/c;->r1()Z

    move-result v1

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-nez v1, :cond_1

    invoke-direct {p0, p1}, Lcom/android/camera/module/Camera2Module;->isNeedFixedShotTime(Ll9/B1$a;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget-boolean p1, p1, Lm6/t;->d:Z

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->b0()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getFixTimeFrontCamera()J

    move-result-wide v4

    long-to-int p1, v4

    iput p1, p0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getFixTimeBackCamera()J

    move-result-wide v4

    long-to-int p1, v4

    iput p1, p0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    :goto_0
    iget p1, p0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    if-gtz p1, :cond_2

    iget-object p1, v0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {p1}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->K()I

    move-result p1

    iput p1, p0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    goto :goto_1

    :cond_1
    iput v2, p0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    iput-boolean v3, p0, Lcom/android/camera/module/Camera2Module;->mIsHighQualityQuickShotEnabled:Z

    iput-boolean v3, p0, Lcom/android/camera/module/Camera2Module;->mIsQuickShotEnabled:Z

    iput-boolean v3, p0, Lcom/android/camera/module/Camera2Module;->mIsHighQualityQuickShotBurstShot:Z

    iput-boolean v3, p0, Lcom/android/camera/module/Camera2Module;->mIsMfHdrQuickShotEnabled:Z

    :cond_2
    :goto_1
    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->T()Ll9/a;

    move-result-object p1

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    if-eqz p1, :cond_7

    if-eqz v0, :cond_7

    invoke-virtual {p1}, Ll9/a;->t()Ll9/i0;

    move-result-object v1

    iget-boolean v4, p0, Lcom/android/camera/module/Camera2Module;->mIsHighQualityQuickShotEnabled:Z

    iput-boolean v4, v1, Ll9/i0;->m3:Z

    invoke-virtual {p1}, Ll9/a;->t()Ll9/i0;

    move-result-object v1

    iget-boolean v4, p0, Lcom/android/camera/module/Camera2Module;->mIsQuickShotEnabled:Z

    iput-boolean v4, v1, Ll9/i0;->n3:Z

    invoke-virtual {p1}, Ll9/a;->t()Ll9/i0;

    move-result-object v1

    iget-boolean v4, p0, Lcom/android/camera/module/Camera2Module;->mIsMfHdrQuickShotEnabled:Z

    iput-boolean v4, v1, Ll9/i0;->p2:Z

    invoke-virtual {v0}, Ll9/h;->a0()I

    move-result v0

    const/high16 v1, 0x200000

    and-int/2addr v0, v1

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Ll9/a;->x()I

    move-result v0

    if-lez v0, :cond_3

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    iget-boolean v4, v0, Ll9/i0;->Y0:Z

    if-eq v4, v1, :cond_4

    iput-boolean v1, v0, Ll9/i0;->Y0:Z

    goto :goto_2

    :cond_3
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    iget-boolean v4, v0, Ll9/i0;->Y0:Z

    if-eqz v4, :cond_4

    iput-boolean v3, v0, Ll9/i0;->Y0:Z

    :cond_4
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "fixShotTime: "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v4, v3, [Ljava/lang/Object;

    const-string v5, "Camera2Module"

    invoke-static {v5, v0, v4}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v0, p0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    if-eq v0, v2, :cond_5

    iput-boolean v1, p1, Ll9/a;->m:Z

    iget v0, p0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    if-lez v0, :cond_6

    iget-object v0, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x3b

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    iget v2, p0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    int-to-long v6, v2

    invoke-virtual {v0, v1, v6, v7}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ":send MSG_FIXED_SHOT2SHOT_TIME_OUT "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v3, [Ljava/lang/Object;

    invoke-static {v5, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_3

    :cond_5
    iput-boolean v3, p1, Ll9/a;->m:Z

    :cond_6
    :goto_3
    invoke-virtual {p1}, Ll9/a;->t()Ll9/i0;

    move-result-object p1

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isQuickShotMultiFrameToZsl()Z

    move-result p0

    iput-boolean p0, p1, Ll9/i0;->v3:Z

    :cond_7
    return-void
.end method

.method private processQuickViewParam(LSh/u;Ll9/q0;)V
    .locals 9

    iget-object p2, p2, Ll9/q0;->a:Ll9/x1;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    iget-boolean v2, p2, Ll9/x1;->a:Z

    if-eqz v2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-eqz p2, :cond_1

    iget-boolean v3, p2, Ll9/x1;->b:Z

    if-eqz v3, :cond_1

    move v3, v0

    goto :goto_1

    :cond_1
    move v3, v1

    :goto_1
    if-eqz p2, :cond_2

    iget-boolean v4, p2, Ll9/x1;->c:Z

    if-eqz v4, :cond_2

    move v4, v0

    goto :goto_2

    :cond_2
    move v4, v1

    :goto_2
    if-eqz p2, :cond_3

    iget-boolean v5, p2, Ll9/x1;->d:Z

    if-eqz v5, :cond_3

    move v5, v0

    goto :goto_3

    :cond_3
    move v5, v1

    :goto_3
    invoke-virtual {p0, v2, v3}, Lcom/android/camera/module/Camera2Module;->isNeedThumbnail(ZZ)Z

    move-result v6

    iget-object v7, p1, LSh/u;->b:LSh/a;

    iput-boolean v6, v7, LSh/a;->i:Z

    const-string v6, "onCaptureStart: quickShotAnimation: "

    const-string v7, ", anchorFrame: "

    const-string v8, ", doAnchor: "

    invoke-static {v6, v7, v2, v3, v8}, LDa/i;->d(Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, ", doAnchorPixel: "

    invoke-static {v3, v4, v6, v5}, LE1/d;->e(Ljava/lang/StringBuilder;ZLjava/lang/String;Z)Ljava/lang/String;

    move-result-object v3

    new-array v4, v1, [Ljava/lang/Object;

    const-string v5, "Camera2Module"

    invoke-static {v5, v3, v4}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez v2, :cond_6

    invoke-static {}, Lcom/android/camera/data/data/r;->m0()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->enabledPreviewThumbnail()Z

    move-result v2

    if-eqz v2, :cond_4

    sget-boolean v2, LPe/c;->j:Z

    sget-object v2, LPe/c$b;->a:LPe/c;

    invoke-virtual {v2}, LPe/c;->r1()Z

    move-result v2

    if-nez v2, :cond_4

    invoke-static {v1}, Lcom/android/camera/data/data/r;->P0(Z)V

    return-void

    :cond_4
    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->enabledPreviewThumbnail()Z

    move-result v2

    if-nez v2, :cond_6

    sget-boolean v2, LPe/c;->j:Z

    sget-object v2, LPe/c$b;->a:LPe/c;

    invoke-virtual {v2}, LPe/c;->s1()V

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v2

    invoke-virtual {v2}, Lv2/E0;->K()Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object p1, p1, LSh/u;->g:LSh/v;

    iget p1, p1, LSh/v;->a:I

    if-gt p1, v0, :cond_6

    :cond_5
    const-string/jumbo p1, "single capture shutter"

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v5, p1, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0, p2, v1}, Lcom/android/camera/module/Camera2Module;->onShutter(Ll9/x1;I)V

    invoke-static {v0}, Lcom/android/camera/data/data/r;->P0(Z)V

    :cond_6
    return-void
.end method

.method public static synthetic qg(Lcom/android/camera/module/Camera2Module;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->lambda$appendCacheImageDecoder$17()V

    return-void
.end method

.method public static synthetic qj(LR6/M0;)V
    .locals 0

    invoke-static {p0}, Lcom/android/camera/module/Camera2Module;->lambda$performKeyClicked$45(LR6/M0;)V

    return-void
.end method

.method private recordCurrentCameraInfo()V
    .locals 2

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, v0, Ll9/h;->d:Landroid/hardware/camera2/CameraCharacteristics;

    :goto_0
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_AVAILABLE_FOCAL_LENGTHS:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    iput-object v1, p0, Lcom/android/camera/module/Camera2Module;->mFocalLengths:[F

    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_AVAILABLE_APERTURES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    iput-object v0, p0, Lcom/android/camera/module/Camera2Module;->mApertures:[F

    return-void
.end method

.method private reportBlockSnapTimeoutDfs(J)V
    .locals 3

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object v1

    iget v2, v1, Lu2/V;->u:I

    invoke-virtual {v1, v2}, Lu2/V;->D(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "AppMoudle"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object v1

    invoke-virtual {v1}, Lu2/V;->L()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "Rear"

    goto :goto_0

    :cond_0
    const-string v1, "Front"

    :goto_0
    const-string v2, "Facing"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->getActualCameraId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string v1, "RoleId"

    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, LL7/l;->n:Ljava/lang/String;

    const-string v1, "Reason"

    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "CAPTURE_BLOCK"

    const-string v1, "Event"

    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const-string p1, "LookbackTime"

    invoke-virtual {v0, p1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const p0, 0x36d63de2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    invoke-static {p0, p1, p2, v0}, LJ2/f;->d(IJLjava/util/HashMap;)V

    return-void
.end method

.method private resetHandGesture()V
    .locals 2

    invoke-static {}, Lcom/android/camera/data/data/A;->W()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleCallback()Lcom/android/camera/module/f0;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleCallback()Lcom/android/camera/module/f0;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/module/f0;->R5()Lhi/e;

    move-result-object p0

    const-class v0, Lgi/c;

    invoke-virtual {p0, v0}, Lhi/e;->g(Ljava/lang/Class;)V

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Object;

    const-string v0, "Camera2Module"

    const-string v1, "resetHandGesture: done"

    invoke-static {v0, v1, p0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private resetSuperMoonStatus()V
    .locals 2

    iget v0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v1, 0xa3

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    invoke-static {v0}, Ll9/i;->a4(Ll9/h;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->b0()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->getSuperMoonIconStatus()I

    move-result p0

    iget v1, v0, Ll9/i0;->R1:I

    if-eq v1, p0, :cond_0

    iput p0, v0, Ll9/i0;->R1:I

    :cond_0
    return-void
.end method

.method public static synthetic rg(Lcom/android/camera/module/Camera2Module;Lrh/a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/camera/module/Camera2Module;->lambda$onButtonStatusFocused$8(Lrh/a;)V

    return-void
.end method

.method public static synthetic ro(LR6/d;)V
    .locals 0

    invoke-static {p0}, Lcom/android/camera/module/Camera2Module;->lambda$multiCapture$1(LR6/d;)V

    return-void
.end method

.method private sendDelayTimeMessage()V
    .locals 5
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "!isSupportMIVI2"
        type = 0x0
    .end annotation

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->b0()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getFixTimeFrontCamera()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getFixTimeBackCamera()J

    move-result-wide v0

    :goto_0
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    const/4 v3, 0x1

    if-lez v2, :cond_1

    iget-object v2, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    const/16 v4, 0x4b

    invoke-virtual {v2, v4}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v2, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    invoke-virtual {v2, v4, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    iput-boolean v3, p0, Lcom/android/camera/module/Camera2Module;->mDelayTimeMessageSent:Z

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/android/camera/module/Camera2Module;->mDelayTimeReturned:Z

    const-string p0, "HQQuickShot : send MSG_FIXED_SNAP_SHOT_DELAY_TIME "

    invoke-static {v0, v1, p0}, LEb/p;->c(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-array v0, v2, [Ljava/lang/Object;

    const-string v1, "Camera2Module"

    invoke-static {v1, p0, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_1
    iput-boolean v3, p0, Lcom/android/camera/module/Camera2Module;->mDelayTimeReturned:Z

    return-void
.end method

.method private setPictureOrientation()V
    .locals 2

    iget-object v0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {p0}, Lcom/android/camera/module/f0;->Al()LE1/P4;

    move-result-object p0

    iget-boolean p0, p0, LE1/P4;->d:Z

    check-cast v0, Lk6/a;

    iget p0, v0, Lk6/a;->c:I

    const/4 v1, -0x1

    if-ne p0, v1, :cond_0

    const/4 p0, 0x0

    :cond_0
    iput p0, v0, Lk6/a;->p:I

    :cond_1
    return-void
.end method

.method private setupPhotoSaveInterceptors(LSh/u;)V
    .locals 2

    new-instance v0, Lpq/a;

    invoke-direct {v0}, Lpq/f;-><init>()V

    invoke-virtual {p0, v0}, Lcom/android/camera/module/Camera2Module;->appendPhotoSaveInterceptors(Lpq/a;)V

    iput-object v0, p1, LSh/u;->m:Lpq/c;

    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setupPhotoSaveInterceptors: img="

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, LSh/u;->k:LSh/E;

    iget-object v1, v1, LSh/E;->g:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", chainHash="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", parallelTaskDataHash="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "Camera2Module"

    invoke-static {v0, p0, p1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic sf(Lcom/android/camera/module/Camera2Module;)Ljava/lang/Integer;
    .locals 0

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->lambda$generateDecoderParams$18()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private shouldApplyEdgeWideLDC()Z
    .locals 3

    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object v0

    const-string v1, "pref_camera_edge_wide_ldc_key"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, LXh/a;->h(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    return v2

    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->supportEdgeWideLDC()Z

    move-result p0

    return p0
.end method

.method private shouldDoMultiFrameCapture(Landroid/hardware/camera2/CaptureResult;Ll9/B1$a;)Z
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v3}, Lk6/k;->c()Ll9/h;

    move-result-object v3

    iget-object v4, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v4}, Lk6/k;->T()Ll9/a;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v4}, Ll9/a;->t()Ll9/i0;

    move-result-object v4

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_1

    iget v7, v4, Ll9/i0;->i0:I

    if-eqz v7, :cond_1

    move v7, v6

    goto :goto_1

    :cond_1
    move v7, v5

    :goto_1
    sget-boolean v8, LPe/c;->j:Z

    sget-object v8, LPe/c$b;->a:LPe/c;

    iget-object v9, v8, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v9}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->e()Z

    move-result v9

    if-eqz v9, :cond_2

    if-eqz v7, :cond_2

    goto :goto_2

    :cond_2
    iget-object v7, v0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {v7}, LE1/h4;->a()Z

    move-result v7

    if-eqz v7, :cond_3

    move v7, v6

    goto :goto_3

    :cond_3
    :goto_2
    move v7, v5

    :goto_3
    const-string v9, "Camera2Module"

    if-eqz v7, :cond_5

    if-eqz v2, :cond_5

    if-eqz v1, :cond_5

    sget-object v10, Lia/B0;->R:Lia/C0;

    const v11, 0xbabe

    invoke-static {v1, v10, v11}, Lia/D0;->l(Landroid/hardware/camera2/CaptureResult;Lia/C0;I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Byte;

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "preview trigger hdr "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    new-array v12, v5, [Ljava/lang/Object;

    invoke-static {v9, v11, v12}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v10, :cond_4

    invoke-virtual {v10}, Ljava/lang/Byte;->byteValue()B

    move-result v10

    if-eqz v10, :cond_4

    iput-boolean v6, v2, Ll9/B1$a;->a:Z

    iget-object v10, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-static {v10, v2, v1, v4}, Ll9/D1;->d(Lk6/k;Ll9/B1$a;Landroid/hardware/camera2/CaptureResult;Ll9/i0;)I

    move-result v1

    iput v1, v2, Ll9/B1$a;->b:I

    goto :goto_4

    :cond_4
    move v7, v5

    :cond_5
    :goto_4
    iget-object v1, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->T()Ll9/a;

    move-result-object v1

    invoke-virtual {v1}, Ll9/a;->t()Ll9/i0;

    move-result-object v1

    iput v5, v1, Ll9/i0;->h3:I

    iget-object v1, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->T()Ll9/a;

    move-result-object v1

    invoke-virtual {v1}, Ll9/a;->t()Ll9/i0;

    move-result-object v1

    iput v5, v1, Ll9/i0;->i3:I

    iget-object v1, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->T()Ll9/a;

    move-result-object v1

    iget-object v4, v8, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    if-eqz v1, :cond_6

    invoke-virtual {v4}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->g5()Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->T()Ll9/a;

    move-result-object v1

    invoke-virtual {v1}, Ll9/a;->W()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-static {v3}, Ll9/i;->u1(Ll9/h;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string/jumbo v0, "shouldDoMultiFrameCapture: return false in case of flash"

    new-array v1, v5, [Ljava/lang/Object;

    invoke-static {v9, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v5

    :cond_6
    iget v1, v0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v10, 0xa7

    if-ne v1, v10, :cond_7

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_7
    iget-boolean v1, v0, Lcom/android/camera/module/Camera2Module;->mUpscaleImageWithSR:Z

    if-eqz v1, :cond_8

    const-string/jumbo v0, "shouldDoMultiFrameCapture: SR is enabled for upscaling image"

    new-array v1, v5, [Ljava/lang/Object;

    invoke-static {v9, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v6

    :cond_8
    invoke-virtual {v4}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->t4()Z

    move-result v1

    const/16 v10, 0xab

    if-eqz v1, :cond_d

    iget-object v1, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    iget-boolean v1, v1, Ll9/i0;->x1:Z

    if-nez v1, :cond_d

    iget v1, v0, Lcom/android/camera/module/y;->mModuleIndex:I

    if-ne v1, v10, :cond_9

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move v1, v5

    goto :goto_5

    :cond_9
    const/16 v11, 0xba

    if-ne v1, v11, :cond_a

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_a
    move v1, v6

    :goto_5
    iget-boolean v11, v0, Lcom/android/camera/module/Camera2Module;->mHHTDisabled:Z

    if-nez v11, :cond_c

    iget-object v11, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v11}, Lk6/k;->b0()Z

    move-result v11

    if-nez v11, :cond_b

    if-eqz v1, :cond_c

    :cond_b
    move v1, v6

    goto :goto_6

    :cond_c
    move v1, v5

    :goto_6
    const-string/jumbo v11, "shouldDoMultiFrameCapture: isShouldDoHHT="

    const-string v12, ", isHHTDisabled="

    invoke-static {v11, v12, v1}, LE1/e0;->a(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-boolean v12, v0, Lcom/android/camera/module/Camera2Module;->mHHTDisabled:Z

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    new-array v12, v5, [Ljava/lang/Object;

    invoke-static {v9, v11, v12}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_7

    :cond_d
    move v1, v5

    :goto_7
    iget-object v11, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v11}, Lk6/k;->T()Ll9/a;

    move-result-object v11

    if-eqz v11, :cond_e

    iget-object v11, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v11}, Lk6/k;->K0()Ll9/h0;

    move-result-object v11

    iget-object v11, v11, Ll9/h0;->a:Ll9/i0;

    iget-boolean v11, v11, Ll9/i0;->x1:Z

    if-eqz v11, :cond_e

    move v11, v6

    goto :goto_8

    :cond_e
    move v11, v5

    :goto_8
    iget-object v12, v0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {v12}, LE1/h4;->b()Z

    move-result v12

    if-eqz v12, :cond_f

    if-nez v11, :cond_f

    move v12, v6

    goto :goto_9

    :cond_f
    move v12, v5

    :goto_9
    iget-object v13, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v13}, Lk6/k;->T()Ll9/a;

    move-result-object v13

    invoke-virtual {v0, v13, v3}, Lcom/android/camera/module/Camera2Module;->checkMotionStatus(Ll9/a;Ll9/h;)Z

    move-result v13

    const-string/jumbo v14, "shouldDoMultiFrameCapture: shouldDoSR: "

    const-string v15, ", isMotionExisted: "

    const-string v10, ", isSuperNightSePriority: "

    invoke-static {v14, v15, v12, v13, v10}, LDa/i;->d(Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    new-array v14, v5, [Ljava/lang/Object;

    invoke-static {v9, v10, v14}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/16 v10, 0xa3

    if-eqz v13, :cond_1b

    if-eqz v12, :cond_10

    iget v12, v0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v12}, Lcom/android/camera/data/data/k;->d0(I)Z

    move-result v12

    iput-boolean v12, v0, Lcom/android/camera/module/Camera2Module;->mMFNRReplaceSRWhenMotion:Z

    xor-int/2addr v12, v6

    invoke-virtual {v0, v6}, Lcom/android/camera/module/Camera2Module;->updateMfnr(Z)V

    new-instance v13, Ljava/lang/StringBuilder;

    const-string/jumbo v14, "shouldDoMultiFrameCapture: shouldDoSR\uff1a"

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    new-array v14, v5, [Ljava/lang/Object;

    invoke-static {v9, v13, v14}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_10
    iget v13, v0, Lcom/android/camera/module/y;->mModuleIndex:I

    sget-boolean v14, LPe/d;->i:Z

    if-eqz v14, :cond_12

    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object v15

    invoke-virtual {v15}, Lu2/V;->R()Z

    move-result v15

    if-nez v15, :cond_12

    :cond_11
    move v10, v5

    goto :goto_c

    :cond_12
    invoke-static {}, Lv6/f;->R()Lv6/f;

    move-result-object v15

    invoke-virtual {v15}, Lv6/f;->N()Ll9/h;

    move-result-object v15

    if-eqz v15, :cond_13

    invoke-virtual {v15}, Ll9/h;->h()I

    move-result v16

    and-int/lit8 v17, v16, 0x2

    if-eqz v17, :cond_13

    and-int/lit8 v16, v16, 0x1

    if-eqz v16, :cond_13

    if-ne v13, v10, :cond_13

    move/from16 v16, v6

    goto :goto_a

    :cond_13
    move/from16 v16, v5

    :goto_a
    if-eqz v15, :cond_14

    invoke-virtual {v15}, Ll9/h;->h()I

    move-result v15

    and-int/lit16 v10, v15, 0x200

    if-eqz v10, :cond_14

    and-int/lit16 v10, v15, 0x100

    if-eqz v10, :cond_14

    const/16 v10, 0xab

    if-ne v13, v10, :cond_14

    move v10, v6

    goto :goto_b

    :cond_14
    move v10, v5

    :goto_b
    if-nez v16, :cond_15

    if-eqz v10, :cond_11

    :cond_15
    move v10, v6

    :goto_c
    iget-object v13, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v13}, Lk6/k;->T()Ll9/a;

    move-result-object v13

    invoke-virtual {v13}, Ll9/a;->t()Ll9/i0;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v13, Ljava/lang/StringBuilder;

    const-string/jumbo v15, "shouldDoMultiFrameCapture: isMotionCapture\uff1a"

    invoke-direct {v13, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v15, " shouldDoSR: "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    new-array v15, v5, [Ljava/lang/Object;

    invoke-static {v9, v13, v15}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v14, :cond_1d

    if-nez v12, :cond_1d

    const/4 v13, 0x3

    const/4 v14, 0x4

    if-eqz v10, :cond_19

    invoke-virtual {v0}, Lcom/android/camera/module/Camera2Module;->needMixQuickShot()Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-virtual {v4}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->z3()Z

    move-result v1

    if-nez v1, :cond_16

    goto :goto_d

    :cond_16
    const-string/jumbo v0, "shouldDoMultiFrameCapture\uff1ause mfnr replace AIS"

    new-array v1, v5, [Ljava/lang/Object;

    invoke-static {v9, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v5

    :cond_17
    :goto_d
    if-eqz v7, :cond_18

    iget v1, v0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v1}, Lcom/android/camera/data/data/k;->s0(I)Z

    move-result v1

    if-eqz v1, :cond_18

    iget-object v0, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    invoke-virtual {v0}, Ll9/a;->t()Ll9/i0;

    move-result-object v0

    iput v14, v0, Ll9/i0;->h3:I

    const-string/jumbo v0, "shouldDoMultiFrameCapture\uff1aselect AIS2 in HDR & motion scenario"

    new-array v1, v5, [Ljava/lang/Object;

    invoke-static {v9, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v5

    :cond_18
    iget-object v0, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    invoke-virtual {v0}, Ll9/a;->t()Ll9/i0;

    move-result-object v0

    iput v13, v0, Ll9/i0;->h3:I

    const-string/jumbo v0, "shouldDoMultiFrameCapture\uff1aselect AIS1 in motion scenario"

    new-array v1, v5, [Ljava/lang/Object;

    invoke-static {v9, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v5

    :cond_19
    iget-object v15, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v15}, Lk6/k;->c()Ll9/h;

    move-result-object v15

    invoke-static {v15}, Lcom/android/camera/data/data/k;->W0(Ll9/h;)Z

    move-result v15

    if-eqz v15, :cond_1a

    iget-object v0, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    invoke-virtual {v0}, Ll9/a;->t()Ll9/i0;

    move-result-object v0

    iput v14, v0, Ll9/i0;->h3:I

    const-string/jumbo v0, "shouldDoMultiFrameCapture: select AIS2 in device that supports AIS2"

    new-array v1, v5, [Ljava/lang/Object;

    invoke-static {v9, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v5

    :cond_1a
    iget-object v14, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v14}, Lk6/k;->c()Ll9/h;

    move-result-object v14

    invoke-static {v14}, Lcom/android/camera/data/data/k;->U0(Ll9/h;)Z

    move-result v14

    if-eqz v14, :cond_1d

    iget-object v0, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    invoke-virtual {v0}, Ll9/a;->t()Ll9/i0;

    move-result-object v0

    iput v13, v0, Ll9/i0;->h3:I

    const-string/jumbo v0, "shouldDoMultiFrameCapture: select AIS1 in device that supports AIS1"

    new-array v1, v5, [Ljava/lang/Object;

    invoke-static {v9, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v5

    :cond_1b
    iget-boolean v10, v0, Lcom/android/camera/module/Camera2Module;->mMFNRReplaceSRWhenMotion:Z

    if-eqz v10, :cond_1c

    iput-boolean v5, v0, Lcom/android/camera/module/Camera2Module;->mMFNRReplaceSRWhenMotion:Z

    invoke-virtual {v0, v6}, Lcom/android/camera/module/Camera2Module;->updateMfnr(Z)V

    :cond_1c
    move v10, v5

    :cond_1d
    iget v13, v0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v14, 0xad

    if-ne v13, v14, :cond_20

    iget-object v2, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->b0()Z

    move-result v2

    if-eqz v2, :cond_1e

    invoke-virtual {v4}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->s4()Z

    move-result v3

    if-nez v3, :cond_1f

    :cond_1e
    if-nez v2, :cond_22

    invoke-virtual {v4}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->k4()Z

    move-result v2

    if-eqz v2, :cond_22

    :cond_1f
    move v2, v6

    goto :goto_e

    :cond_20
    const/16 v4, 0xa3

    if-eqz v11, :cond_21

    if-ne v13, v4, :cond_21

    if-eqz v2, :cond_21

    invoke-static {v3}, Ll9/i;->B4(Ll9/h;)Z

    move-result v3

    iput-boolean v3, v2, Ll9/B1$a;->O:Z

    move v2, v3

    goto :goto_e

    :cond_21
    if-ne v13, v4, :cond_22

    if-eqz v2, :cond_22

    invoke-virtual {v8}, LPe/c;->Y2()V

    iput-boolean v5, v0, Lcom/android/camera/module/Camera2Module;->mShouldDoMFNR:Z

    :cond_22
    move v2, v5

    :goto_e
    if-nez v7, :cond_24

    if-nez v1, :cond_24

    iget-boolean v1, v0, Lcom/android/camera/module/Camera2Module;->mShouldDoMFNR:Z

    if-nez v1, :cond_24

    if-nez v12, :cond_24

    if-nez v2, :cond_24

    if-eqz v10, :cond_23

    goto :goto_f

    :cond_23
    move v6, v5

    :cond_24
    :goto_f
    const-string/jumbo v1, "shouldDoMultiFrameCapture: "

    const-string v2, " | "

    invoke-static {v1, v2, v6}, LE1/e0;->a(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v0, v0, Lcom/android/camera/module/Camera2Module;->mShouldDoMFNR:Z

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v5, [Ljava/lang/Object;

    invoke-static {v9, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v6
.end method

.method private shouldEnableMfHdrQuickShot()Z
    .locals 3
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "supportMfHdrQuickShot"
        type = 0x0
    .end annotation

    sget-boolean p0, LPe/c;->j:Z

    sget-object p0, LPe/c$b;->a:LPe/c;

    invoke-virtual {p0}, LPe/c;->L2()V

    const/4 p0, 0x0

    new-array v0, p0, [Ljava/lang/Object;

    const-string v1, "Camera2Module"

    const-string/jumbo v2, "shouldEnableMfHdrQuickShot: no supportMfHdrQuickShot"

    invoke-static {v1, v2, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return p0
.end method

.method private shouldResetStatusToIdle(JZ)Z
    .locals 5

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Ll9/a;->S(J)Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0, p1, p2}, Ll9/a;->Y(J)Z

    move-result p1

    if-eqz p1, :cond_1

    move p1, v2

    goto :goto_1

    :cond_1
    move p1, v1

    :goto_1
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "mMultiSnapStatus: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget-boolean v0, v0, Lm6/t;->d:Z

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", mBlockQuickShot: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->needBlockQuickShot()Z

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", isQuickShot: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", isHighQualityQuickShot: "

    const-string v4, ", isParallel = "

    invoke-static {p2, p1, v0, v3, v4}, LE1/U2;->c(Ljava/lang/StringBuilder;ZLjava/lang/String;ZLjava/lang/String;)V

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v0, v0, Lw6/b;->e:Z

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", mFixedShot2ShotTime = "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-array v0, v1, [Ljava/lang/Object;

    const-string v4, "Camera2Module"

    invoke-static {v4, p2, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, LPe/c;->l0()Z

    move-result p2

    if-eqz p2, :cond_2

    if-nez p3, :cond_2

    iget-object p2, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget-boolean p2, p2, Lm6/t;->d:Z

    if-nez p2, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->needKeepCoverView()Z

    move-result p2

    if-nez p2, :cond_6

    iget-object p2, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget-boolean p2, p2, Lm6/t;->d:Z

    if-nez p2, :cond_6

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->needBlockQuickShot()Z

    move-result p2

    if-eqz p2, :cond_6

    iget p2, p0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    const/4 p3, -0x1

    if-ne p2, p3, :cond_6

    if-nez p1, :cond_6

    if-nez v3, :cond_6

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->getPreviewSnapParam()Ll9/B1$a;

    move-result-object p2

    invoke-interface {p1, p2}, Lk6/k;->G0(Ll9/B1$a;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-boolean p1, p0, Lcom/android/camera/module/Camera2Module;->mIsNeedWaitMtkQuickShotReturned:Z

    if-nez p1, :cond_6

    :cond_3
    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->getPreviewSnapParam()Ll9/B1$a;

    invoke-interface {p1}, Lk6/k;->t()Z

    move-result p1

    if-eqz p1, :cond_4

    sget-boolean p1, LPe/d;->l:Z

    if-nez p1, :cond_6

    :cond_4
    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->X0()Z

    move-result p0

    if-eqz p0, :cond_5

    sget-object p0, LPe/c$b;->a:LPe/c;

    iget-object p1, p0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {p1}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->g4()Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p0, p0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_5
    :goto_2
    return v2

    :cond_6
    return v1
.end method

.method private static shouldShotOneByOne(Ll9/a;)Z
    .locals 1

    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object v0

    invoke-virtual {v0}, Lu2/V;->T()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lk6/n;->a(Ll9/a;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private showPostCaptureAlert()V
    .locals 4

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->isCaptureAlertShown()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/module/y;->enableCameraControls(Z)V

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->p0()Lv6/q;

    move-result-object v1

    invoke-interface {v1}, Lv6/q;->c()V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/android/camera/module/y;->stopFaceDetection(Z)V

    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object v1

    invoke-virtual {v1}, Lu2/V;->O()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->pausePreview()V

    :cond_1
    invoke-static {}, LR6/v0;->a()Ljava/util/Optional;

    move-result-object v1

    new-instance v2, LC4/y;

    const/16 v3, 0x9

    invoke-direct {v2, v3}, LC4/y;-><init>(I)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    invoke-static {}, LR6/Y0;->a()Ljava/util/Optional;

    move-result-object v1

    new-instance v2, LC4/z;

    const/4 v3, 0x5

    invoke-direct {v2, p0, v3}, LC4/z;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    invoke-static {}, LR6/d0;->a()Ljava/util/Optional;

    move-result-object v1

    new-instance v2, LE1/c2;

    const/4 v3, 0x6

    invoke-direct {v2, v3}, LE1/c2;-><init>(I)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    invoke-static {}, LR6/l0;->a()Ljava/util/Optional;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v0, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    new-instance v2, LE1/O;

    const/4 v3, 0x6

    invoke-direct {v2, v3, p0, v1}, LE1/O;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_2
    new-array p0, v0, [Ljava/lang/Object;

    const-string v0, "Camera2Module"

    const-string/jumbo v1, "showPostCaptureAlert: lost BaseDelegate"

    invoke-static {v0, v1, p0}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private startPreviewOnCameraOpened()V
    .locals 2
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    :try_start_0
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->startPreview()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "Camera2Module"

    const-string v1, "Failed to start preview"

    invoke-static {v0, v1, p0}, Lcom/android/camera/log/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static trackFluencyCaptureStart()V
    .locals 3

    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, LCq/v;->d(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "FluencyTrackProxy.onCaptureStart error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, LE1/g0;->e(Ljava/lang/Exception;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "Camera2Module"

    invoke-static {v2, v0, v1}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private unregisterSensor()V
    .locals 2

    iget-object v0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v0}, Lk6/g;->u()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {v0}, Lcom/android/camera/module/f0;->Al()LE1/P4;

    move-result-object v0

    invoke-virtual {v0, v1}, LE1/P4;->m(Z)V

    :cond_0
    iget-object v0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {v0}, Lcom/android/camera/module/f0;->Al()LE1/P4;

    move-result-object v0

    invoke-virtual {v0, v1}, LE1/P4;->n(Z)V

    :cond_1
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/camera/module/Camera2Module;->mIsShowLyingDirectHintStatus:I

    iget-object p0, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    const/16 v0, 0x3a

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method private updateAiShutter()V
    .locals 2
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportAiShutter"
        type = 0x2
    .end annotation

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    invoke-static {v0}, Lcom/android/camera/data/data/k;->i1(Ll9/h;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget v0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v0}, Lcom/android/camera/data/data/k;->l0(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mIsAiShutterOn:Z

    iget v0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v0}, Lcom/android/camera/data/data/A;->O(I)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mIsAiShutterOn:Z

    invoke-static {v0}, Lcom/android/camera/data/data/k;->h(Z)B

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    iget-object p0, p0, Ll9/h0;->a:Ll9/i0;

    iget-byte v1, p0, Ll9/i0;->k2:B

    if-eq v0, v1, :cond_2

    iput-byte v0, p0, Ll9/i0;->k2:B

    :cond_2
    :goto_1
    return-void
.end method

.method private updateAlgorithmName()V
    .locals 4

    iget v0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v1, 0xab

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    invoke-static {v0}, Ll9/i;->m2(Ll9/h;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v0

    const-class v2, Lv2/j0;

    invoke-virtual {v0, v2}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv2/j0;

    iget-object v0, v0, Lv2/j0;->a:Lsh/a;

    iget v0, v0, Lsh/a;->j:I

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    invoke-static {v0}, Ll9/i;->p(Ll9/h;)I

    move-result v0

    :goto_0
    iget-object v2, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->K0()Ll9/h0;

    move-result-object v2

    iget-object v2, v2, Ll9/h0;->a:Ll9/i0;

    iget-boolean v2, v2, Ll9/i0;->i1:Z

    if-eqz v2, :cond_5

    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object v1

    invoke-virtual {v1}, Lu2/V;->N()Z

    move-result v1

    const/16 v2, 0xff

    if-ne v0, v2, :cond_1

    goto :goto_2

    :cond_1
    const/16 v3, 0x80

    if-eqz v1, :cond_2

    if-lt v0, v3, :cond_3

    if-ge v0, v2, :cond_3

    goto :goto_1

    :cond_2
    if-ltz v0, :cond_3

    if-ge v0, v3, :cond_3

    :goto_1
    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object v1

    invoke-virtual {v1}, Lu2/V;->N()Z

    move-result v1

    invoke-static {v0, v1}, LIa/b;->a(IZ)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_3
    :goto_2
    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    iget-object v0, v0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v0}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->D()I

    move-result v0

    if-lez v0, :cond_4

    const-string/jumbo v0, "soft-portrait-enc"

    goto :goto_4

    :cond_4
    const-string/jumbo v0, "soft-portrait"

    goto :goto_4

    :cond_5
    iget v2, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    if-eq v2, v1, :cond_8

    const/16 v1, 0x100

    if-ne v2, v1, :cond_6

    goto :goto_3

    :cond_6
    iget-object v0, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    iget v0, v0, LE1/h4;->b:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_7

    const-string v0, ""

    goto :goto_4

    :cond_7
    const-string v0, "HDR"

    goto :goto_4

    :cond_8
    :goto_3
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->c()Ll9/h;

    move-result-object v1

    if-eqz v1, :cond_9

    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object v1

    invoke-virtual {v1}, Lu2/V;->N()Z

    move-result v1

    invoke-static {v0, v1}, LIa/b;->a(IZ)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_9
    const-string v0, "portrait"

    :goto_4
    const-string/jumbo v1, "updateAlgorithmName:"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "Camera2Module"

    invoke-static {v3, v1, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/camera/module/Camera2Module;->mAlgorithmName:Ljava/lang/String;

    return-void
.end method

.method private updateAlgorithmPreviewFormat(I)V
    .locals 1

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->T()Ll9/a;

    move-result-object p0

    if-nez p0, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo p1, "updateAlgorithmPreviewFormat, device is null. "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x5

    invoke-static {p1, p0}, LE1/d;->d(ILjava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "Camera2Module"

    invoke-static {v0, p0, p1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Ll9/a;->t0(I)V

    return-void
.end method

.method private updateAlgorithmPreviewSize(Landroid/util/Size;)V
    .locals 1

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->T()Ll9/a;

    move-result-object p0

    if-nez p0, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo p1, "updateAlgorithmPreviewSize, device is null. "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x5

    invoke-static {p1, p0}, LE1/d;->d(ILjava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "Camera2Module"

    invoke-static {v0, p0, p1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Ll9/a;->u0(Landroid/util/Size;)V

    return-void
.end method

.method private updateAnchorFramePreview()Z
    .locals 1

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->supportAnchorFrameAsThumbnail()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mSupportAnchorFrame:Z

    return v0
.end method

.method private updateCameraConfig()V
    .locals 5

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    invoke-static {}, Lcom/android/camera/data/data/I;->H()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v1, v1, Lm6/m;->z:Landroid/util/Size;

    :goto_0
    iget-object v2, v0, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v2, Ll9/i0;->k:Landroid/util/Size;

    invoke-static {v2, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v0, Ll9/i0;->k:Landroid/util/Size;

    invoke-static {v2, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    iput-object v1, v0, Ll9/i0;->k:Landroid/util/Size;

    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getRawCallbackType()I

    move-result v0

    iput v0, p0, Lcom/android/camera/module/Camera2Module;->mRawCallbackType:I

    const-string v1, "Camera2Module"

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    iget-object v3, p0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v3, v3, Lm6/m;->y:Landroid/util/Size;

    if-nez v3, :cond_2

    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string/jumbo v3, "startPreview: force reset raw callback type from "

    const-string v4, " to 0"

    invoke-static {v0, v3, v4}, LFu/b2;->e(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v1, v0, v3}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput v2, p0, Lcom/android/camera/module/Camera2Module;->mRawCallbackType:I

    goto :goto_1

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "startPreview: set SensorRawImageSize with "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v3, v3, Lm6/m;->y:Landroid/util/Size;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v1, v0, v3}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    iget-object v3, p0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v3, v3, Lm6/m;->y:Landroid/util/Size;

    iget-object v4, v0, Ll9/h0;->a:Ll9/i0;

    iget-object v4, v4, Ll9/i0;->n:Landroid/util/Size;

    invoke-static {v4, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    invoke-virtual {v0, v3}, Ll9/i0;->C(Landroid/util/Size;)V

    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v0, v0, Lw6/b;->e:Z

    if-eqz v0, :cond_5

    iget v0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v3, 0xab

    if-ne v0, v3, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "startPreview: set SubPictureSize with "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v3, v3, Lm6/m;->v:Landroid/util/Size;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1, v0, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v1, v1, Lm6/m;->v:Landroid/util/Size;

    iget-object v2, v0, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v2, Ll9/i0;->o:Landroid/util/Size;

    invoke-static {v2, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    invoke-virtual {v0, v1}, Ll9/i0;->F(Landroid/util/Size;)V

    :cond_4
    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v0, v0, Lm6/m;->w:Landroid/util/Size;

    if-eqz v0, :cond_5

    invoke-static {v0}, LDw/f0;->u(Landroid/util/Size;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v0, v0, Lm6/m;->x:Landroid/util/Size;

    if-eqz v0, :cond_5

    invoke-static {v0}, LDw/f0;->u(Landroid/util/Size;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v1, v1, Lm6/m;->w:Landroid/util/Size;

    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    iput-object v1, v0, Ll9/i0;->z:Landroid/util/Size;

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v1, v1, Lm6/m;->x:Landroid/util/Size;

    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    iput-object v1, v0, Ll9/i0;->A:Landroid/util/Size;

    :cond_5
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->updateConfigQcfa()V

    return-void
.end method

.method private updateCaptureHint()V
    .locals 1
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportPixelModeCustomSize"
        type = 0x2
    .end annotation

    invoke-static {}, Lcom/android/camera/data/data/r;->m0()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v0

    invoke-virtual {v0}, Lv2/E0;->F()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    iget-object p0, p0, Ll9/h0;->a:Ll9/i0;

    sget-byte v0, Lia/z0;->Q3:B

    iput-byte v0, p0, Ll9/i0;->s3:B

    :cond_0
    return-void
.end method

.method private updateConfigQcfa()V
    .locals 5
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportedQcfa"
        type = 0x2
    .end annotation

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v1, v1, Lw6/b;->e:Z

    iget-object v2, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->Z0()Z

    move-result v2

    invoke-static {v0, v1, v2}, LMr/K;->b(Ll9/h;ZZ)Z

    move-result v0

    const-string v1, "[QCFA]startPreview: set qcfa enable "

    invoke-static {v1, v0}, LE1/a0;->c(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    const-string v4, "Camera2Module"

    invoke-static {v4, v1, v3}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    iput-boolean v0, v1, Ll9/i0;->w1:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "startPreview: set binning picture size with "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v1, v1, Lm6/m;->i:Landroid/util/Size;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v4, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v1, v1, Lm6/m;->i:Landroid/util/Size;

    iget-object v3, v0, Ll9/h0;->a:Ll9/i0;

    iget-object v3, v3, Ll9/i0;->l:Landroid/util/Size;

    invoke-static {v3, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    iget-object v3, v0, Ll9/i0;->l:Landroid/util/Size;

    invoke-static {v3, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    iput-object v1, v0, Ll9/i0;->l:Landroid/util/Size;

    :cond_0
    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string/jumbo v0, "startPreview: set binning picture size(1/16) with null"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v4, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, v0, Ll9/h0;->a:Ll9/i0;

    iget-object p0, p0, Ll9/i0;->m:Landroid/util/Size;

    const/4 v1, 0x0

    invoke-static {p0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    iget-object p0, v0, Ll9/h0;->a:Ll9/i0;

    iget-object v0, p0, Ll9/i0;->m:Landroid/util/Size;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iput-object v1, p0, Ll9/i0;->m:Landroid/util/Size;

    :cond_1
    return-void
.end method

.method private updateDecodePreview()V
    .locals 4

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ll9/a;->A()I

    move-result v1

    if-lez v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "updateDecodePreview: PreviewDecodeManager AlgorithmPreviewSize = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->K0()Ll9/h0;

    move-result-object v2

    iget-object v2, v2, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v2, Ll9/i0;->h:Landroid/util/Size;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "Camera2Module"

    invoke-static {v3, v1, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleCallback()Lcom/android/camera/module/f0;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/camera/module/f0;->R5()Lhi/e;

    move-result-object v1

    new-instance v2, LAm/a;

    const/4 v3, 0x5

    invoke-direct {v2, v1, v3}, LAm/a;-><init>(Ljava/lang/Object;I)V

    const/4 v1, 0x0

    invoke-virtual {v0, v2, v1}, Ll9/a;->g1(Ll9/a$k;LB4/f;)V

    :cond_0
    iget-boolean v1, p0, Lcom/android/camera/module/Camera2Module;->mSupportAnchorFrameAsThumbnail:Z

    if-eqz v1, :cond_1

    sget-object v1, Lcom/xiaomi/camera/rx/CameraSchedulers;->sCameraSetupScheduler:Lio/reactivex/v;

    new-instance v2, Lcom/android/camera/module/B;

    const/4 v3, 0x0

    invoke-direct {v2, v3, p0, v0}, Lcom/android/camera/module/B;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1, v2}, LL4/s;->i(Lio/reactivex/v;Ljava/lang/Runnable;)Lio/reactivex/disposables/c;

    :cond_1
    return-void
.end method

.method private updateEdgeWideLDC()V
    .locals 3

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->shouldApplyEdgeWideLDC()Z

    move-result p0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setEdgeWideLDC: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CameraConfigManager"

    invoke-static {v2, v1}, Lcom/android/camera/log/Log;->v(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Ll9/h0;->a:Ll9/i0;

    iget-boolean v2, v1, Ll9/i0;->I0:Z

    if-eq v2, p0, :cond_0

    iput-boolean p0, v1, Ll9/i0;->I0:Z

    invoke-virtual {v0}, Ll9/h0;->d()Ljava/util/Optional;

    move-result-object p0

    new-instance v1, LLh/i;

    const/16 v2, 0x8

    invoke-direct {v1, v0, v2}, LLh/i;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    :cond_0
    return-void
.end method

.method private updateEvValue()V
    .locals 3

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v0

    const-class v1, Lr2/M0;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/M0;

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->supportEvOverlap()Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {v0, v1}, Lr2/M0;->getComponentValue(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v1

    const-class v2, Lv2/E;

    invoke-virtual {v1, v2}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv2/E;

    iget-boolean v2, v1, Lv2/E;->f:Z

    if-eqz v2, :cond_1

    iget v0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {v1, v0}, Lr2/M0;->getComponentValue(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget v1, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {v0, v1}, Lr2/M0;->getComponentValue(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->c()Ll9/h;

    move-result-object v1

    invoke-static {v1}, Ll9/i;->t(Ll9/h;)F

    move-result v1

    iget-object v2, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    div-float/2addr v0, v1

    float-to-int v0, v0

    invoke-interface {v2, v0}, Lk6/k;->o(I)V

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    const/4 v1, 0x3

    invoke-interface {v0, v1}, Lk6/k;->W(I)V

    invoke-virtual {p0}, Lcom/android/camera/module/y;->setEvValue()V

    return-void
.end method

.method private updateFocusMode()V
    .locals 5

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->p0()Lv6/q;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getFocusMode()I

    move-result v2

    invoke-interface {v1, v2}, Lv6/q;->d(I)I

    move-result v1

    iget-object v2, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2, v1}, Lk6/k;->d(I)V

    if-nez v1, :cond_3

    invoke-static {}, Lcom/android/camera/data/data/r;->n()I

    move-result v1

    invoke-static {v0}, Ll9/i;->M(Ll9/h;)F

    move-result v2

    iget v3, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/android/camera/data/data/k;->n1(IZ)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v3

    const-class v4, Lr2/R0;

    invoke-virtual {v3, v4}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lr2/R0;

    iget v4, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v4}, Lcom/android/camera/data/data/r;->h(I)Ljava/lang/String;

    move-result-object v4

    iget-object v3, v3, Lr2/R0;->h:Ljava/util/HashMap;

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v2

    :cond_0
    iget v3, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v3}, Lcom/android/camera/module/g0;->l(I)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v0

    const-class v1, Lr2/e0;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/e0;

    sget v1, Lcom/android/camera/module/g0;->a:I

    invoke-virtual {v0, v1}, Lcom/android/camera/data/data/c;->getComponentValue(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    div-float/2addr v1, v0

    goto :goto_0

    :cond_1
    sget-boolean v3, LPe/d;->i:Z

    const/high16 v4, 0x447a0000    # 1000.0f

    if-eqz v3, :cond_2

    invoke-static {v0}, Ll9/i;->H(Ll9/h;)F

    move-result v0

    sub-float/2addr v2, v0

    int-to-float v1, v1

    mul-float/2addr v2, v1

    div-float/2addr v2, v4

    add-float v1, v2, v0

    goto :goto_0

    :cond_2
    int-to-float v0, v1

    mul-float/2addr v2, v0

    div-float v1, v2, v4

    :goto_0
    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    invoke-virtual {p0, v1}, Ll9/h0;->J(F)V

    :cond_3
    return-void
.end method

.method private updateHdrDegradeMFNR()V
    .locals 1
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    invoke-virtual {v0}, LPe/c;->D()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mIsHdrDegradeMFNREnabled:Z

    :cond_0
    return-void
.end method

.method private updateJpegQuality()V
    .locals 2

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/xiaomi/camera/module/PhotoBase;->getPhotoQuality(Z)I

    move-result p0

    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    invoke-virtual {v0, p0}, Ll9/i0;->t(I)V

    return-void
.end method

.method private updateMotionCapture()V
    .locals 8
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportMotionCaptureTip"
        type = 0x0
    .end annotation

    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    iget-object v1, v0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v1}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->R0()I

    move-result v1

    if-eqz v1, :cond_8

    iget v1, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v1}, Lcom/android/camera/data/data/A;->O(I)Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v1

    const-class v2, Lr2/K;

    invoke-virtual {v1, v2}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lr2/K;

    iget v2, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {v1, v2}, Lr2/K;->isSwitchOn(I)Z

    move-result v2

    invoke-static {}, Lzh/a;->b()Z

    move-result v3

    const-string/jumbo v4, "updateMotionCapture enable: "

    const-string v5, ", cloudMotionCaptureCompletelyClose: "

    invoke-static {v4, v5, v2, v3}, LE1/b0;->b(Ljava/lang/String;Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Object;

    const-string v7, "Camera2Module"

    invoke-static {v7, v4, v6}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v4, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v6, 0xab

    const/4 v7, 0x2

    if-ne v4, v6, :cond_1

    iget-boolean v1, v1, Lr2/K;->b:Z

    if-eqz v1, :cond_1

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    move v5, v7

    :goto_0
    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    invoke-virtual {p0, v5}, Ll9/h0;->c(B)V

    return-void

    :cond_1
    iget-object v0, v0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    const/4 v1, 0x4

    if-eqz v2, :cond_4

    invoke-virtual {v0}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->R0()I

    move-result v0

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    invoke-static {v0}, Ll9/i;->r0(Ll9/h;)Landroid/util/Range;

    move-result-object v0

    iget v2, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v2}, Lcom/android/camera/data/data/k;->O(I)F

    move-result v2

    if-eqz v0, :cond_2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/util/Range;->contains(Ljava/lang/Comparable;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    move v5, v1

    goto :goto_2

    :cond_3
    :goto_1
    move v5, v7

    goto :goto_2

    :cond_4
    if-eqz v3, :cond_5

    goto :goto_2

    :cond_5
    invoke-virtual {v0}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->R0()I

    move-result v0

    if-ne v0, v1, :cond_6

    goto :goto_1

    :cond_6
    const/4 v5, 0x1

    :goto_2
    iget v0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v1, 0x100

    if-ne v0, v1, :cond_7

    goto :goto_3

    :cond_7
    move v7, v5

    goto :goto_3

    :cond_8
    const/4 v7, -0x1

    :goto_3
    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    invoke-virtual {p0, v7}, Ll9/h0;->c(B)V

    return-void
.end method

.method private updateOutputSize(Ll9/q0;ZLandroid/util/Size;)Landroid/util/Size;
    .locals 3

    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    iget-object v1, v0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, LPe/c;->r1()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/android/camera/module/y;->isIn3OrMoreSatMode()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->U()Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_0
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->D()Landroid/util/Size;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/util/Size;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean v0, LPe/d;->i:Z

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v0, v0, Lm6/m;->A:Landroid/util/Size;

    if-eqz v0, :cond_2

    invoke-virtual {v0, p3}, Landroid/util/Size;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_2
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0, p3}, Lk6/k;->e(Landroid/util/Size;)V

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget p1, p1, Ll9/q0;->c:I

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    iget v2, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {v0, p3, p1, v1, v2}, Lm6/m;->q(Landroid/util/Size;ILk6/k;I)V

    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object p1, p1, Lm6/m;->B:Landroid/util/Size;

    if-nez p1, :cond_4

    goto :goto_1

    :cond_4
    move-object p3, p1

    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onCaptureStart: outputSize = "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Camera2Module"

    invoke-static {v0, p1}, Lcom/android/camera/log/LogK;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_7

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->c()Ll9/h;

    move-result-object p1

    invoke-static {p1}, Ll9/i;->C4(Ll9/h;)Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-static {}, Lcom/android/camera/data/data/r;->m0()Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->c()Ll9/h;

    move-result-object p1

    invoke-static {p1}, Ll9/i;->i1(Ll9/h;)Z

    move-result p1

    if-nez p1, :cond_7

    :cond_5
    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->A()I

    move-result p1

    const/16 p2, 0x5a

    if-eq p1, p2, :cond_6

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->A()I

    move-result p0

    const/16 p1, 0x10e

    if-ne p0, p1, :cond_7

    :cond_6
    new-instance p0, Landroid/util/Size;

    invoke-virtual {p3}, Landroid/util/Size;->getHeight()I

    move-result p1

    invoke-virtual {p3}, Landroid/util/Size;->getWidth()I

    move-result p2

    invoke-direct {p0, p1, p2}, Landroid/util/Size;-><init>(II)V

    const-string p1, "onCaptureStart: switched outputSize: "

    invoke-static {p1, p0}, LE1/k4;->c(Ljava/lang/String;Landroid/util/Size;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Object;

    invoke-static {v0, p1, p2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p0

    :cond_7
    return-object p3
.end method

.method private updateParallelTaskData(LSh/u;Ll9/q0;)V
    .locals 12

    iget-object v0, p2, Ll9/q0;->a:Ll9/x1;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget-boolean v0, v0, Ll9/x1;->a:Z

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    iget-object v3, p1, LSh/u;->b:LSh/a;

    iget v6, v3, LSh/a;->f:I

    iget v3, p2, Ll9/q0;->d:I

    if-lez v3, :cond_1

    :goto_1
    move v7, v3

    goto :goto_2

    :cond_1
    invoke-virtual {p0, v6}, Lcom/android/camera/module/Camera2Module;->getPictureFormatSuitableForShot(I)I

    move-result v3

    goto :goto_1

    :goto_2
    invoke-static {v7}, LSa/b;->c(I)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v4, "HEIC"

    goto :goto_3

    :cond_2
    const-string v4, "JPEG"

    :goto_3
    const-string/jumbo v5, "updateParallelTaskData: outputFormat = "

    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "Camera2Module"

    invoke-static {v5, v4}, Lcom/android/camera/log/LogK;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v8, p2, Ll9/q0;->b:Landroid/util/Size;

    invoke-direct {p0, p2, v3, v8}, Lcom/android/camera/module/Camera2Module;->updateOutputSize(Ll9/q0;ZLandroid/util/Size;)Landroid/util/Size;

    move-result-object v9

    invoke-virtual {p0, v3}, Lcom/xiaomi/camera/module/PhotoBase;->getPhotoQuality(Z)I

    move-result v10

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "updateParallelTaskData: outputQuality = "

    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v5, p2}, Lcom/android/camera/log/LogK;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object p2

    const-class v3, Lr2/h0;

    invoke-virtual {p2, v3}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lr2/h0;

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Lr2/h0;->B()Z

    move-result v3

    if-eqz v3, :cond_3

    const/16 p2, 0xc8

    goto :goto_4

    :cond_3
    invoke-virtual {p2}, Lr2/h0;->I()Z

    move-result p2

    if-eqz p2, :cond_4

    const/16 p2, 0x32

    goto :goto_4

    :cond_4
    move p2, v2

    :goto_4
    iget-object v3, p1, LSh/u;->a:LSh/D;

    iput p2, v3, LSh/D;->l:I

    :cond_5
    iget p2, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v3, 0xaf

    if-ne p2, v3, :cond_6

    sget-boolean p2, LPe/c;->j:Z

    sget-object p2, LPe/c$b;->a:LPe/c;

    invoke-virtual {p2}, LPe/c;->Y1()V

    :cond_6
    iget-object p2, p1, LSh/u;->g:LSh/v;

    if-nez v0, :cond_7

    new-instance v0, Lcom/android/camera/module/Camera2Module$d;

    invoke-direct {v0, p0}, Lcom/android/camera/module/Camera2Module$d;-><init>(Lcom/android/camera/module/Camera2Module;)V

    iput-object v0, p2, LSh/v;->r:LSh/u$a;

    :cond_7
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    invoke-static {v0}, Ll9/i;->e3(Ll9/h;)Z

    move-result v0

    iget-object v11, p1, LSh/u;->j:LSh/C;

    iput-boolean v0, v11, LSh/C;->h:Z

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-object v0, v0, Lw6/b;->f:Lm6/q;

    iput-object v0, p2, LSh/v;->d:LSh/B;

    move-object v4, p0

    move-object v5, p1

    invoke-direct/range {v4 .. v10}, Lcom/android/camera/module/Camera2Module;->getParallelTaskDataParameter(LSh/u;IILandroid/util/Size;Landroid/util/Size;I)LSh/u;

    invoke-static {}, Lcom/android/camera/data/data/r;->g0()Z

    move-result p0

    iput-boolean p0, v11, LSh/C;->a:Z

    iget p0, v4, Lcom/android/camera/module/y;->mModuleIndex:I

    iget-object p1, v5, LSh/u;->b:LSh/a;

    iput p0, p1, LSh/a;->g:I

    sget-boolean p0, LPe/c;->j:Z

    sget-object p0, LPe/c$b;->a:LPe/c;

    invoke-virtual {p0}, LPe/c;->C1()Z

    move-result p1

    if-eqz p1, :cond_8

    iget p1, v4, Lcom/android/camera/module/y;->mModuleIndex:I

    if-ne p1, v3, :cond_8

    move p1, v1

    goto :goto_5

    :cond_8
    move p1, v2

    :goto_5
    invoke-static {}, Lcom/android/camera/data/data/A;->L()Z

    move-result v0

    if-eqz v0, :cond_9

    if-nez p1, :cond_9

    move p1, v1

    goto :goto_6

    :cond_9
    move p1, v2

    :goto_6
    iget-object v0, v5, LSh/u;->l:LSh/G;

    iput-boolean p1, v0, LSh/G;->d:Z

    invoke-virtual {v4}, Lcom/android/camera/module/y;->isWCGOn()Z

    move-result p1

    iput-boolean p1, v0, LSh/G;->c:Z

    invoke-virtual {v4}, Lcom/android/camera/module/y;->isWCGOn()Z

    move-result p1

    if-eqz p1, :cond_a

    invoke-static {}, LFn/b;->i()[B

    move-result-object p1

    goto :goto_7

    :cond_a
    const/4 p1, 0x0

    :goto_7
    invoke-virtual {v5, p1}, LSh/u;->D([B)V

    iget-object p1, v4, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->c()Ll9/h;

    move-result-object p1

    if-eqz p1, :cond_b

    iget-object p1, v4, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->c()Ll9/h;

    move-result-object p1

    invoke-static {p1}, Ll9/i;->Z0(Ll9/h;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, v4, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->c()Ll9/h;

    move-result-object p1

    invoke-static {p1}, Ll9/i;->j(Ll9/h;)I

    move-result p1

    invoke-static {}, Lv6/f;->R()Lv6/f;

    move-result-object v0

    invoke-virtual {v0}, Lv6/f;->u()I

    move-result v0

    if-ne p1, v0, :cond_b

    move p1, v1

    goto :goto_8

    :cond_b
    move p1, v2

    :goto_8
    iget-object v0, v5, LSh/u;->d:LSh/f;

    iput-boolean p1, v0, LSh/f;->d:Z

    invoke-virtual {v5, v2}, LSh/u;->F(Z)V

    invoke-virtual {p0}, LPe/c;->P2()Z

    move-result p0

    if-eqz p0, :cond_c

    iput-boolean v1, p2, LSh/v;->h:Z

    :cond_c
    invoke-virtual {v4}, Lcom/android/camera/module/Camera2Module;->getZoomManager()Lh9/a;

    move-result-object p0

    invoke-interface {p0}, Lh9/a;->g1()F

    move-result p0

    iput p0, p2, LSh/v;->m:F

    invoke-direct {v4, v5}, Lcom/android/camera/module/Camera2Module;->setupPhotoSaveInterceptors(LSh/u;)V

    return-void
.end method

.method private updatePictureAndPreviewSize()V
    .locals 27

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->T()Ll9/a;

    move-result-object v1

    const-string v2, "Camera2Module"

    const/4 v3, 0x0

    if-nez v1, :cond_0

    const-string/jumbo v0, "updatePictureAndPreviewSize: cameraDevice is null"

    new-array v1, v3, [Ljava/lang/Object;

    invoke-static {v2, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_0
    iget v4, v0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v5, 0xab

    if-ne v4, v5, :cond_1

    invoke-virtual {v0}, Lcom/android/camera/module/Camera2Module;->updatePortraitBokehRole()V

    :cond_1
    new-instance v4, Lm6/m$a;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v0}, Lcom/android/camera/module/Camera2Module;->getRawCallbackType()I

    move-result v6

    iput v6, v4, Lm6/m$a;->a:I

    invoke-virtual {v0, v6}, Lcom/android/camera/module/Camera2Module;->requireRaw(I)Z

    move-result v6

    iput-boolean v6, v4, Lm6/m$a;->b:Z

    iget-object v6, v0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v6, v6, Lw6/b;->e:Z

    iput-boolean v6, v4, Lm6/m$a;->c:Z

    iget v6, v0, Lcom/android/camera/module/y;->mModuleIndex:I

    iput v6, v4, Lm6/m$a;->d:I

    iget v6, v0, Lcom/android/camera/module/y;->mOperatingMode:I

    iput v6, v4, Lm6/m$a;->e:I

    invoke-virtual {v0}, Lcom/android/camera/module/y;->isHeicPreferred()Z

    move-result v6

    iput-boolean v6, v4, Lm6/m$a;->f:Z

    invoke-virtual {v0}, Lcom/android/camera/module/Camera2Module;->isCupCaptureEnabled()Z

    move-result v6

    iput-boolean v6, v4, Lm6/m$a;->g:Z

    iget-object v6, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v6}, Lk6/k;->Z0()Z

    move-result v6

    iput-boolean v6, v4, Lm6/m$a;->i:Z

    iget-object v6, v0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v6, v6, Lw6/b;->e:Z

    if-nez v6, :cond_3

    sget-boolean v6, LPe/c;->j:Z

    sget-object v6, LPe/c$b;->a:LPe/c;

    invoke-virtual {v6}, LPe/c;->r1()Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_0

    :cond_2
    move v6, v3

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v6, 0x1

    :goto_1
    invoke-static {v6}, LMr/K;->a(Z)I

    move-result v6

    iput v6, v4, Lm6/m$a;->h:I

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v6

    check-cast v6, Lk6/a;

    iget-boolean v6, v6, Lk6/a;->i:Z

    iput-boolean v6, v4, Lm6/m$a;->j:Z

    invoke-virtual {v1}, Ll9/a;->E()[I

    move-result-object v6

    iput-object v6, v4, Lm6/m$a;->k:[I

    iget-object v6, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v6}, Lk6/k;->c()Ll9/h;

    move-result-object v6

    iput-object v6, v4, Lm6/m$a;->p:Ll9/h;

    iget-object v6, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v6}, Lk6/k;->n0()I

    move-result v6

    iput v6, v4, Lm6/m$a;->l:I

    iget-object v6, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v6}, Lk6/k;->getActualCameraId()I

    move-result v6

    iput v6, v4, Lm6/m$a;->u:I

    iget-object v6, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v6, 0x2

    iput v6, v4, Lm6/m$a;->m:I

    invoke-virtual {v1}, Ll9/a;->R()Z

    move-result v8

    iput-boolean v8, v4, Lm6/m$a;->n:Z

    iget-object v8, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v8}, Lk6/k;->b0()Z

    move-result v8

    iput-boolean v8, v4, Lm6/m$a;->o:Z

    iput-object v1, v4, Lm6/m$a;->q:Ll9/a;

    iget-object v8, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v8}, Lk6/k;->K0()Ll9/h0;

    move-result-object v8

    iget-object v8, v8, Ll9/h0;->a:Ll9/i0;

    invoke-virtual {v8}, Ll9/i0;->c()Z

    move-result v8

    iput-boolean v8, v4, Lm6/m$a;->r:Z

    iget-object v8, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v8}, Lk6/k;->w()Z

    move-result v8

    iput-boolean v8, v4, Lm6/m$a;->s:Z

    invoke-virtual {v1}, Ll9/a;->l()I

    move-result v1

    iput v1, v4, Lm6/m$a;->t:I

    iget-object v1, v0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iput-object v4, v1, Lm6/m;->E:Lm6/m$a;

    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    iput-object v8, v1, Lm6/m;->F:Ljava/util/HashMap;

    iget-object v1, v0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-boolean v8, v4, Lm6/m$a;->f:Z

    if-eqz v8, :cond_4

    const v8, 0x48454946

    goto :goto_2

    :cond_4
    const/16 v8, 0x100

    :goto_2
    iput v8, v1, Lm6/m;->D:I

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {v8}, LSa/b;->c(I)Z

    move-result v1

    const-string v8, "JPEG"

    const-string v10, "HEIC"

    if-eqz v1, :cond_5

    move-object v1, v10

    goto :goto_3

    :cond_5
    move-object v1, v8

    :goto_3
    const-string/jumbo v11, "updateSize: use "

    const-string v12, " as preferred output image format"

    invoke-static {v11, v1, v12}, LGg/j;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-array v11, v3, [Ljava/lang/Object;

    invoke-static {v2, v1, v11}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    invoke-virtual {v1}, Lm6/m;->i()V

    iget-object v1, v0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v11, v1, Lm6/m;->E:Lm6/m$a;

    iget-object v12, v11, Lm6/m$a;->p:Ll9/h;

    iget-object v11, v1, Lm6/m;->F:Ljava/util/HashMap;

    sget-object v13, Lm6/m$b;->a:Lm6/m$b;

    invoke-virtual {v11, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/util/Size;

    iget v14, v12, Ll9/h;->b:I

    const-class v15, Landroid/graphics/SurfaceTexture;

    invoke-virtual {v12, v14, v15}, Ll9/h;->k0(ILjava/lang/Class;)Ljava/util/List;

    move-result-object v18

    invoke-virtual {v11}, Landroid/util/Size;->getWidth()I

    move-result v14

    invoke-virtual {v11}, Landroid/util/Size;->getHeight()I

    move-result v11

    invoke-static {v14, v11, v12}, Lcom/android/camera/data/data/k;->N(IILl9/h;)F

    move-result v11

    invoke-static {v12}, Ll9/i;->O3(Ll9/h;)Z

    move-result v14

    const/16 v22, 0x0

    if-eqz v14, :cond_6

    iget-object v14, v1, Lm6/m;->E:Lm6/m$a;

    iget v14, v14, Lm6/m$a;->d:I

    invoke-static {v12, v11, v14}, Ll9/i;->a0(Ll9/h;FI)Landroid/util/Size;

    move-result-object v14

    goto :goto_4

    :cond_6
    move-object/from16 v14, v22

    :goto_4
    iget-object v15, v1, Lm6/m;->E:Lm6/m$a;

    iget-object v6, v15, Lm6/m$a;->p:Ll9/h;

    iget v7, v15, Lm6/m$a;->d:I

    const/16 v3, 0xe7

    const/16 v9, 0xa3

    if-eq v7, v9, :cond_14

    if-eq v7, v5, :cond_c

    const/16 v5, 0xad

    if-eq v7, v5, :cond_b

    if-eq v7, v3, :cond_b

    const/16 v5, 0x100

    if-eq v7, v5, :cond_9

    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Lm6/m;->m(Z)I

    move-result v6

    if-eqz v6, :cond_8

    iget-object v5, v1, Lm6/m;->E:Lm6/m$a;

    iget v7, v5, Lm6/m$a;->d:I

    iget v5, v5, Lm6/m$a;->l:I

    new-instance v14, Landroid/util/Size;

    invoke-direct {v14, v6, v6}, Landroid/util/Size;-><init>(II)V

    const/16 v21, 0x0

    move/from16 v17, v5

    move/from16 v16, v7

    move/from16 v19, v11

    move-object/from16 v20, v14

    invoke-static/range {v16 .. v21}, Lm6/m;->f(IILjava/util/List;FLandroid/util/Size;Z)Landroid/util/Size;

    move-result-object v14

    :cond_7
    :goto_5
    move-object v7, v14

    move/from16 v6, v19

    :goto_6
    const/4 v5, 0x1

    goto/16 :goto_9

    :cond_8
    move/from16 v19, v11

    iget-object v5, v1, Lm6/m;->E:Lm6/m$a;

    iget v6, v5, Lm6/m$a;->d:I

    iget v5, v5, Lm6/m$a;->l:I

    const/16 v20, 0x0

    const/16 v21, 0x0

    move/from16 v17, v5

    move/from16 v16, v6

    invoke-static/range {v16 .. v21}, Lm6/m;->f(IILjava/util/List;FLandroid/util/Size;Z)Landroid/util/Size;

    move-result-object v14

    goto :goto_5

    :cond_9
    move/from16 v24, v5

    move/from16 v19, v11

    invoke-static/range {v24 .. v24}, Lcom/android/camera/data/data/I;->a0(I)Z

    move-result v5

    if-eqz v5, :cond_d

    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Lm6/m;->m(Z)I

    move-result v6

    if-eqz v6, :cond_a

    iget-object v5, v1, Lm6/m;->E:Lm6/m$a;

    iget v7, v5, Lm6/m$a;->d:I

    iget v5, v5, Lm6/m$a;->l:I

    new-instance v11, Landroid/util/Size;

    invoke-direct {v11, v6, v6}, Landroid/util/Size;-><init>(II)V

    const/16 v21, 0x0

    move/from16 v17, v5

    move/from16 v16, v7

    move-object/from16 v20, v11

    invoke-static/range {v16 .. v21}, Lm6/m;->f(IILjava/util/List;FLandroid/util/Size;Z)Landroid/util/Size;

    move-result-object v14

    goto :goto_5

    :cond_a
    iget-object v5, v1, Lm6/m;->E:Lm6/m$a;

    iget v6, v5, Lm6/m$a;->d:I

    iget v5, v5, Lm6/m$a;->l:I

    const/16 v20, 0x0

    const/16 v21, 0x0

    move/from16 v17, v5

    move/from16 v16, v6

    invoke-static/range {v16 .. v21}, Lm6/m;->f(IILjava/util/List;FLandroid/util/Size;Z)Landroid/util/Size;

    move-result-object v14

    goto :goto_5

    :cond_b
    move/from16 v19, v11

    if-nez v14, :cond_7

    iget v5, v15, Lm6/m$a;->l:I

    const/16 v20, 0x0

    const/16 v21, 0x0

    move/from16 v17, v5

    move/from16 v16, v7

    invoke-static/range {v16 .. v21}, Lm6/m;->f(IILjava/util/List;FLandroid/util/Size;Z)Landroid/util/Size;

    move-result-object v14

    goto :goto_5

    :cond_c
    move/from16 v19, v11

    :cond_d
    if-eqz v14, :cond_e

    sget-boolean v5, LPe/c;->j:Z

    sget-object v5, LPe/c$b;->a:LPe/c;

    iget-object v5, v5, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_5

    :cond_e
    invoke-static {v6}, Ll9/i;->m2(Ll9/h;)Z

    move-result v5

    if-eqz v5, :cond_10

    iget-object v5, v1, Lm6/m;->E:Lm6/m$a;

    iget v5, v5, Lm6/m$a;->d:I

    invoke-static {v5}, Lcom/android/camera/data/data/k;->O(I)F

    move-result v5

    iget-object v6, v1, Lm6/m;->E:Lm6/m$a;

    iget v6, v6, Lm6/m$a;->d:I

    invoke-static {v6}, Lcom/android/camera/data/data/r;->w(I)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v1, Lm6/m;->E:Lm6/m$a;

    iget v7, v7, Lm6/m$a;->d:I

    invoke-static {v7}, Lcom/android/camera/data/data/k;->k1(I)Z

    move-result v7

    if-eqz v7, :cond_f

    invoke-static {}, Ll9/i;->s2()Z

    move-result v7

    if-nez v7, :cond_f

    const/4 v7, 0x1

    goto :goto_7

    :cond_f
    const/4 v7, 0x0

    :goto_7
    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v11

    const-class v14, Lv2/j0;

    invoke-virtual {v11, v14}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lv2/j0;

    invoke-virtual {v11, v6, v5, v7}, Lv2/j0;->g(Ljava/lang/String;FZ)Landroid/util/Size;

    move-result-object v14

    if-nez v14, :cond_7

    iget-object v5, v1, Lm6/m;->E:Lm6/m$a;

    iget v6, v5, Lm6/m$a;->d:I

    iget v5, v5, Lm6/m$a;->l:I

    const/16 v20, 0x0

    const/16 v21, 0x0

    move/from16 v17, v5

    move/from16 v16, v6

    invoke-static/range {v16 .. v21}, Lm6/m;->f(IILjava/util/List;FLandroid/util/Size;Z)Landroid/util/Size;

    move-result-object v14

    goto/16 :goto_5

    :cond_10
    move/from16 v5, v19

    invoke-static {v6}, Ll9/i;->N3(Ll9/h;)Z

    move-result v7

    if-eqz v7, :cond_11

    invoke-static {v5, v6}, Ll9/i;->i(FLl9/h;)Landroid/util/Size;

    move-result-object v14

    :cond_11
    if-nez v14, :cond_13

    iget-object v6, v1, Lm6/m;->E:Lm6/m$a;

    iget-boolean v7, v6, Lm6/m$a;->o:Z

    if-nez v7, :cond_12

    iget v7, v6, Lm6/m$a;->d:I

    iget v6, v6, Lm6/m$a;->l:I

    const/16 v20, 0x0

    const/16 v21, 0x0

    move/from16 v19, v5

    move/from16 v17, v6

    move/from16 v16, v7

    invoke-static/range {v16 .. v21}, Lm6/m;->f(IILjava/util/List;FLandroid/util/Size;Z)Landroid/util/Size;

    move-result-object v14

    goto/16 :goto_5

    :cond_12
    move/from16 v19, v5

    iget v5, v6, Lm6/m$a;->d:I

    iget v6, v6, Lm6/m$a;->l:I

    const/16 v20, 0x0

    const/16 v21, 0x0

    move/from16 v16, v5

    move/from16 v17, v6

    invoke-static/range {v16 .. v21}, Lm6/m;->f(IILjava/util/List;FLandroid/util/Size;Z)Landroid/util/Size;

    move-result-object v14

    goto/16 :goto_5

    :cond_13
    move v6, v5

    move-object v7, v14

    goto/16 :goto_6

    :cond_14
    move/from16 v19, v11

    const/4 v5, 0x1

    invoke-virtual {v1, v5}, Lm6/m;->m(Z)I

    move-result v6

    if-eqz v6, :cond_15

    iget-object v7, v1, Lm6/m;->E:Lm6/m$a;

    iget v11, v7, Lm6/m$a;->d:I

    iget v7, v7, Lm6/m$a;->l:I

    new-instance v14, Landroid/util/Size;

    invoke-direct {v14, v6, v6}, Landroid/util/Size;-><init>(II)V

    const/16 v21, 0x0

    move/from16 v17, v7

    move/from16 v16, v11

    move-object/from16 v20, v14

    invoke-static/range {v16 .. v21}, Lm6/m;->f(IILjava/util/List;FLandroid/util/Size;Z)Landroid/util/Size;

    move-result-object v14

    :goto_8
    move-object v7, v14

    move/from16 v6, v19

    goto :goto_9

    :cond_15
    if-eqz v14, :cond_16

    sget-object v6, LPe/c$b;->a:LPe/c;

    iget-object v6, v6, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_8

    :cond_16
    iget-object v6, v1, Lm6/m;->E:Lm6/m$a;

    iget v7, v6, Lm6/m$a;->d:I

    iget v6, v6, Lm6/m$a;->l:I

    const/16 v20, 0x0

    const/16 v21, 0x0

    move/from16 v17, v6

    move/from16 v16, v7

    invoke-static/range {v16 .. v21}, Lm6/m;->f(IILjava/util/List;FLandroid/util/Size;Z)Landroid/util/Size;

    move-result-object v14

    move/from16 v6, v19

    move-object v7, v14

    :goto_9
    iget-object v11, v1, Lm6/m;->F:Ljava/util/HashMap;

    sget-object v14, Lm6/m$b;->b:Lm6/m$b;

    invoke-virtual {v11, v14, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Ll9/i;->y1()Z

    move-result v11

    const-string v14, "LoadStreamSizeBase"

    if-eqz v11, :cond_23

    iget-object v11, v1, Lm6/m;->E:Lm6/m$a;

    move-object v15, v13

    iget v13, v11, Lm6/m$a;->d:I

    if-eq v13, v9, :cond_17

    const/16 v5, 0xa8

    if-eq v13, v5, :cond_17

    if-eq v13, v3, :cond_17

    const/16 v5, 0xe6

    if-ne v13, v5, :cond_18

    :cond_17
    move-object v5, v10

    move-object v10, v14

    move-object v9, v15

    goto :goto_b

    :cond_18
    const/16 v5, 0xab

    if-ne v13, v5, :cond_1b

    sget v3, LSa/c;->X:I

    const/4 v5, 0x2

    if-ne v3, v5, :cond_1a

    move-object v5, v10

    float-to-double v9, v6

    invoke-static {}, LK2/b;->a0()Z

    move-result v17

    move-wide/from16 v25, v9

    move-object v9, v15

    move-wide/from16 v15, v25

    move-object v10, v14

    move-object/from16 v14, v18

    invoke-static/range {v12 .. v17}, Lm6/m;->e(Ll9/h;ILjava/util/List;DZ)Landroid/util/Size;

    move-result-object v3

    if-nez v3, :cond_19

    const-string v3, "getLivePhotoSize, for portrait, do not get limitSize, use preview size: "

    invoke-static {v3, v7}, LE1/k4;->c(Ljava/lang/String;Landroid/util/Size;)Ljava/lang/String;

    move-result-object v3

    const/4 v11, 0x0

    new-array v12, v11, [Ljava/lang/Object;

    invoke-static {v10, v3, v12}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    move-object v3, v7

    :cond_19
    iget-object v11, v1, Lm6/m;->E:Lm6/m$a;

    invoke-static {v3, v11}, Lm6/m;->c(Landroid/util/Size;Lm6/m$a;)Landroid/util/Size;

    move-result-object v3

    :goto_a
    move-object/from16 v23, v5

    goto/16 :goto_f

    :cond_1a
    move-object v5, v10

    move-object v10, v14

    move-object v9, v15

    invoke-static {v7, v11}, Lm6/m;->c(Landroid/util/Size;Lm6/m$a;)Landroid/util/Size;

    move-result-object v3

    goto :goto_a

    :cond_1b
    move-object v5, v10

    move-object v10, v14

    move-object v9, v15

    move-object/from16 v23, v5

    move-object/from16 v3, v22

    goto/16 :goto_f

    :goto_b
    float-to-double v14, v6

    invoke-static {}, LK2/b;->a0()Z

    move-result v17

    move-wide v15, v14

    move-object/from16 v14, v18

    invoke-static/range {v12 .. v17}, Lm6/m;->e(Ll9/h;ILjava/util/List;DZ)Landroid/util/Size;

    move-result-object v11

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v13

    const-class v14, Lv2/e0;

    invoke-virtual {v13, v14}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lv2/e0;

    iget-object v14, v1, Lm6/m;->E:Lm6/m$a;

    iget v14, v14, Lm6/m$a;->d:I

    invoke-static {v14}, Lcom/android/camera/data/data/r;->h(I)Ljava/lang/String;

    iget-object v15, v1, Lm6/m;->E:Lm6/m$a;

    iget v15, v15, Lm6/m$a;->d:I

    invoke-static {v15}, Lcom/android/camera/data/data/k;->B(I)Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eq v14, v3, :cond_1c

    goto :goto_c

    :cond_1c
    sget-boolean v13, LPe/c;->j:Z

    sget-object v13, LPe/c$b;->a:LPe/c;

    iget-object v13, v13, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_c
    if-nez v11, :cond_1d

    const-string v11, "getLivePhotoSize, do not get limitSize, use preview size: "

    invoke-static {v11, v7}, LE1/k4;->c(Ljava/lang/String;Landroid/util/Size;)Ljava/lang/String;

    move-result-object v11

    const/4 v13, 0x0

    new-array v14, v13, [Ljava/lang/Object;

    invoke-static {v10, v11, v14}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    move-object v11, v7

    :cond_1d
    iget-object v13, v1, Lm6/m;->E:Lm6/m$a;

    invoke-static {v11, v13}, Lm6/m;->c(Landroid/util/Size;Lm6/m$a;)Landroid/util/Size;

    move-result-object v13

    iget-object v14, v1, Lm6/m;->E:Lm6/m$a;

    iget v15, v14, Lm6/m$a;->d:I

    if-ne v15, v3, :cond_20

    iget-object v3, v14, Lm6/m$a;->p:Ll9/h;

    invoke-static {v3}, Ll9/i;->A(Ll9/h;)[Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_1f

    array-length v14, v3

    if-lez v14, :cond_1f

    const v14, 0x3faaaaaa

    sub-float v14, v6, v14

    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v14

    float-to-double v14, v14

    const-wide v16, 0x3f947ae147ae147bL    # 0.02

    cmpg-double v14, v14, v16

    if-gez v14, :cond_1e

    new-instance v14, Landroid/util/Size;

    const/16 v23, 0x2

    aget-object v15, v3, v23

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    const/16 v16, 0x3

    aget-object v3, v3, v16

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-direct {v14, v15, v3}, Landroid/util/Size;-><init>(II)V

    goto :goto_d

    :cond_1e
    new-instance v14, Landroid/util/Size;

    const/4 v15, 0x6

    aget-object v15, v3, v15

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    const/16 v16, 0x7

    aget-object v3, v3, v16

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-direct {v14, v15, v3}, Landroid/util/Size;-><init>(II)V

    goto :goto_d

    :cond_1f
    move-object/from16 v14, v22

    :goto_d
    const-string v3, "getLivePhotoSize, livePhotoUpScaleSize: "

    invoke-static {v3, v14}, LE1/k4;->c(Ljava/lang/String;Landroid/util/Size;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v23, v5

    const/4 v15, 0x0

    new-array v5, v15, [Ljava/lang/Object;

    invoke-static {v10, v3, v5}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v14, :cond_21

    move-object v3, v14

    goto :goto_e

    :cond_20
    move-object/from16 v23, v5

    :cond_21
    move-object v3, v13

    :goto_e
    invoke-static {}, Lcom/android/camera/data/data/r;->T()Z

    move-result v5

    if-eqz v5, :cond_22

    invoke-static {}, Ll9/i;->B()I

    move-result v5

    const/16 v13, 0xfa

    if-ne v5, v13, :cond_22

    invoke-static {v12}, Ll9/i;->e3(Ll9/h;)Z

    move-result v5

    if-nez v5, :cond_22

    invoke-virtual {v1, v11}, Lm6/m;->l(Landroid/util/Size;)V

    :cond_22
    :goto_f
    if-eqz v3, :cond_24

    iget-object v5, v1, Lm6/m;->F:Ljava/util/HashMap;

    sget-object v11, Lm6/m$b;->P:Lm6/m$b;

    invoke-virtual {v5, v11, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v11, "getLivePhotoSize\uff0c videoSize: "

    invoke-direct {v5, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    new-array v11, v5, [Ljava/lang/Object;

    invoke-static {v10, v3, v11}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_10

    :cond_23
    move-object/from16 v23, v10

    move-object v9, v13

    move-object v10, v14

    :cond_24
    :goto_10
    iget-object v3, v1, Lm6/m;->E:Lm6/m$a;

    iget v5, v3, Lm6/m$a;->d:I

    const/16 v11, 0xa3

    if-ne v5, v11, :cond_26

    iget-boolean v5, v3, Lm6/m$a;->o:Z

    if-nez v5, :cond_26

    iget-object v3, v3, Lm6/m$a;->p:Ll9/h;

    invoke-static {v3}, Ll9/i;->O3(Ll9/h;)Z

    move-result v3

    if-nez v3, :cond_26

    iget-object v3, v1, Lm6/m;->E:Lm6/m$a;

    iget v3, v3, Lm6/m$a;->l:I

    const/16 v21, 0x1

    const/16 v16, 0xa3

    const/16 v20, 0x0

    move/from16 v17, v3

    move/from16 v19, v6

    invoke-static/range {v16 .. v21}, Lm6/m;->f(IILjava/util/List;FLandroid/util/Size;Z)Landroid/util/Size;

    move-result-object v3

    move-object/from16 v14, v18

    move/from16 v5, v19

    if-eqz v3, :cond_25

    sget-boolean v6, LPe/c;->j:Z

    sget-object v6, LPe/c$b;->a:LPe/c;

    invoke-virtual {v6}, LPe/c;->b1()V

    move-object v7, v3

    :cond_25
    float-to-double v5, v5

    invoke-virtual {v1, v14, v7, v5, v6}, Lm6/m;->n(Ljava/util/List;Landroid/util/Size;D)V

    goto :goto_11

    :cond_26
    move v5, v6

    move-object/from16 v14, v18

    float-to-double v5, v5

    invoke-virtual {v1, v14, v7, v5, v6}, Lm6/m;->n(Ljava/util/List;Landroid/util/Size;D)V

    :goto_11
    iget-object v1, v0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v1, v1, Lw6/b;->e:Z

    if-nez v1, :cond_28

    invoke-static {}, LPe/c;->l0()Z

    move-result v1

    if-eqz v1, :cond_27

    goto :goto_12

    :cond_27
    const/4 v7, 0x0

    goto :goto_13

    :cond_28
    :goto_12
    const/4 v7, 0x1

    :goto_13
    iput-boolean v7, v4, Lm6/m$a;->c:Z

    iget-object v1, v0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    invoke-virtual {v1}, Lm6/m;->r()V

    iget-object v3, v1, Lm6/m;->E:Lm6/m$a;

    iget-object v3, v3, Lm6/m$a;->p:Ll9/h;

    iget-object v4, v1, Lm6/m;->F:Ljava/util/HashMap;

    invoke-virtual {v4, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/Size;

    iget-object v5, v1, Lm6/m;->E:Lm6/m$a;

    iget-boolean v5, v5, Lm6/m$a;->j:Z

    if-eqz v5, :cond_2b

    invoke-virtual {v4}, Landroid/util/Size;->getWidth()I

    move-result v4

    const/16 v5, 0x1004

    if-le v4, v5, :cond_2b

    iget-object v4, v1, Lm6/m;->E:Lm6/m$a;

    iget v4, v4, Lm6/m$a;->h:I

    iget v5, v3, Ll9/h;->b:I

    invoke-virtual {v3, v4, v5}, Ll9/h;->j0(II)Ljava/util/List;

    move-result-object v11

    :try_start_0
    iget-object v4, v1, Lm6/m;->E:Lm6/m$a;

    iget v14, v4, Lm6/m$a;->d:I

    iget v15, v4, Lm6/m$a;->l:I

    iget-object v4, v4, Lm6/m$a;->p:Ll9/h;

    const/4 v12, 0x1

    const/16 v13, 0x1004

    move-object/from16 v16, v4

    invoke-static/range {v11 .. v16}, LE1/l4;->i(Ljava/util/List;IIIILl9/h;)V

    iget-object v4, v1, Lm6/m;->E:Lm6/m$a;

    iget v4, v4, Lm6/m$a;->d:I

    sget-object v5, LE1/l4;->a:Ljava/util/ArrayList;

    invoke-static {v4, v5}, LE1/l4;->d(ILjava/util/List;)Landroid/util/Size;

    move-result-object v22
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_14
    move-object/from16 v4, v22

    goto :goto_15

    :catch_0
    const-string/jumbo v4, "updateSize: No find tempSize for tripartite used"

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Object;

    invoke-static {v10, v4, v6}, Lcom/android/camera/log/Log;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_14

    :goto_15
    if-eqz v4, :cond_2b

    invoke-virtual {v4}, Landroid/util/Size;->getWidth()I

    move-result v5

    const/16 v6, 0xbb8

    if-lt v5, v6, :cond_2b

    iget-object v5, v1, Lm6/m;->E:Lm6/m$a;

    iget-boolean v5, v5, Lm6/m$a;->c:Z

    if-eqz v5, :cond_2a

    iget v5, v3, Ll9/h;->b:I

    const/16 v6, 0x100

    invoke-virtual {v3, v6, v5}, Ll9/h;->j0(II)Ljava/util/List;

    move-result-object v3

    invoke-static {}, Lcom/android/camera/data/data/r;->g0()Z

    move-result v5

    if-eqz v5, :cond_29

    invoke-virtual {v4}, Landroid/util/Size;->getWidth()I

    move-result v5

    invoke-virtual {v4}, Landroid/util/Size;->getHeight()I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    new-instance v6, Landroid/util/Size;

    invoke-direct {v6, v5, v5}, Landroid/util/Size;-><init>(II)V

    goto :goto_16

    :cond_29
    move-object v6, v4

    :goto_16
    invoke-interface {v3, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2b

    invoke-virtual {v1, v4}, Lm6/m;->l(Landroid/util/Size;)V

    iput-object v6, v1, Lm6/m;->B:Landroid/util/Size;

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string/jumbo v1, "updateSize: algoUp picture size for tripartite (JPEG): "

    invoke-static {v1, v6}, LE1/k4;->c(Ljava/lang/String;Landroid/util/Size;)Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x0

    new-array v3, v5, [Ljava/lang/Object;

    invoke-static {v10, v1, v3}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_17

    :cond_2a
    invoke-virtual {v1, v4}, Lm6/m;->l(Landroid/util/Size;)V

    :cond_2b
    :goto_17
    iget-object v1, v0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v1, v1, Lm6/m;->F:Ljava/util/HashMap;

    invoke-direct {v0, v1}, Lcom/android/camera/module/Camera2Module;->updateSizeResult(Ljava/util/Map;)V

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    iget-object v1, v0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v1, v1, Lw6/b;->e:Z

    if-eqz v1, :cond_2c

    const-string v8, "YUV"

    goto :goto_18

    :cond_2c
    iget-object v1, v0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget v1, v1, Lm6/m;->D:I

    invoke-static {v1}, LSa/b;->c(I)Z

    move-result v1

    if-eqz v1, :cond_2d

    move-object/from16 v8, v23

    :cond_2d
    :goto_18
    iget-object v1, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->D()Landroid/util/Size;

    move-result-object v1

    iget-object v3, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v3}, Lk6/k;->a()Landroid/util/Size;

    move-result-object v3

    iget-object v4, v0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v4, v4, Lm6/m;->y:Landroid/util/Size;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "updateSize: picture size ("

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "): "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", preview size: "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", sensor raw image size: "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x0

    new-array v3, v5, [Ljava/lang/Object;

    invoke-static {v2, v1, v3}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->a()Landroid/util/Size;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v1

    iget-object v2, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->a()Landroid/util/Size;

    move-result-object v2

    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/android/camera/module/y;->updateCameraScreenNailSize(II)V

    invoke-virtual {v0}, Lcom/android/camera/module/Camera2Module;->checkDisplayOrientation()V

    return-void
.end method

.method private updateSRAndMFNR()V
    .locals 2

    iget-object v0, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {v0}, LE1/h4;->a()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    iget-object v0, v0, Ll9/i0;->Q0:Ldv/c;

    sget-boolean v1, LPe/c;->j:Z

    sget-object v1, LPe/c$b;->a:LPe/c;

    invoke-virtual {v1}, LPe/c;->D2()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ldv/c;->b()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isSuperResolutionHDR()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    new-instance v0, Ldv/c;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ldv/c;-><init>(I)V

    invoke-virtual {p0, v0}, Ll9/h0;->M(Ldv/c;)V

    :cond_0
    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateSuperResolution()V

    return-void
.end method

.method private updateShotDetermine()V
    .locals 1
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    const/4 v0, 0x0

    .line 1
    invoke-direct {p0, v0, v0}, Lcom/android/camera/module/Camera2Module;->updateShotDetermine(Landroid/hardware/camera2/CaptureResult;Ll9/B1$a;)V

    return-void
.end method

.method private updateShotDetermine(Landroid/hardware/camera2/CaptureResult;Ll9/B1$a;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 2
    invoke-virtual {v0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v5

    const/4 v13, 0x0

    const/16 v2, 0xab

    if-ne v5, v2, :cond_1

    .line 3
    iget-object v3, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v3}, Lk6/k;->b0()Z

    move-result v3

    if-nez v3, :cond_0

    .line 4
    sget-boolean v3, LPe/c;->j:Z

    .line 5
    sget-object v3, LPe/c$b;->a:LPe/c;

    .line 6
    iget-object v3, v3, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    .line 7
    invoke-virtual {v3}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->j4()Z

    move-result v3

    :goto_0
    move v12, v3

    goto :goto_1

    .line 8
    :cond_0
    sget-boolean v3, LPe/c;->j:Z

    .line 9
    sget-object v3, LPe/c$b;->a:LPe/c;

    .line 10
    iget-object v3, v3, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    .line 11
    invoke-virtual {v3}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->r4()Z

    move-result v3

    goto :goto_0

    :cond_1
    move v12, v13

    .line 12
    :goto_1
    iget-object v3, v0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    invoke-virtual {v0}, Lcom/android/camera/module/Camera2Module;->isParallelSessionEnable()Z

    move-result v4

    .line 13
    iput-boolean v4, v3, Lw6/b;->e:Z

    .line 14
    invoke-virtual {v0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v3

    check-cast v3, Lk6/a;

    .line 15
    iget-boolean v3, v3, Lk6/a;->i:Z

    const/4 v14, 0x1

    if-nez v3, :cond_3

    .line 16
    iget-object v3, v0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    .line 17
    iget-boolean v3, v3, Lw6/b;->e:Z

    if-nez v3, :cond_2

    .line 18
    sget-boolean v3, LPe/c;->j:Z

    .line 19
    sget-object v3, LPe/c$b;->a:LPe/c;

    .line 20
    iget-object v3, v3, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    .line 21
    invoke-virtual {v3}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->T4()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 22
    invoke-virtual {v0}, Lcom/android/camera/module/Camera2Module;->enablePreviewAsThumbnail()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v3

    invoke-static {v3}, Lcom/android/camera/data/data/r;->U(I)Z

    move-result v3

    if-nez v3, :cond_2

    move v3, v14

    goto :goto_2

    :cond_2
    move v3, v13

    :goto_2
    iput-boolean v3, v0, Lcom/android/camera/module/Camera2Module;->mEnableShot2Gallery:Z

    :cond_3
    const/4 v3, 0x2

    if-ne v5, v2, :cond_7

    .line 23
    iget-object v2, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->c()Ll9/h;

    move-result-object v2

    .line 24
    invoke-static {v2}, Ll9/i;->H1(Ll9/h;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 25
    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v2

    .line 26
    const-class v4, Lv2/F0;

    invoke-virtual {v2, v4}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lv2/F0;

    if-eqz v2, :cond_5

    .line 27
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "isMiviSuperNightBokehUseCase: mode = "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v2, Lv2/F0;->b:Lja/e;

    if-nez v2, :cond_4

    const-string v6, "null"

    goto :goto_3

    .line 28
    :cond_4
    iget v6, v2, Lja/e;->c:I

    .line 29
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    :goto_3
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-array v6, v13, [Ljava/lang/Object;

    const-string v7, "ImageModuleUtil"

    invoke-static {v7, v4, v6}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v2, :cond_5

    .line 30
    invoke-virtual {v2}, Lja/e;->b()Z

    move-result v4

    if-nez v4, :cond_6

    .line 31
    iget v2, v2, Lja/e;->c:I

    if-ne v2, v3, :cond_5

    goto :goto_4

    :cond_5
    move v2, v13

    goto :goto_5

    :cond_6
    :goto_4
    move v2, v14

    :goto_5
    move v10, v2

    goto :goto_6

    .line 32
    :cond_7
    invoke-virtual {v0, v1}, Lcom/android/camera/module/Camera2Module;->isSatMultipleRawUseCase(Ll9/B1$a;)Z

    move-result v2

    goto :goto_5

    .line 33
    :goto_6
    sget-boolean v2, LPe/c;->j:Z

    .line 34
    sget-object v15, LPe/c$b;->a:LPe/c;

    .line 35
    invoke-virtual {v15}, LPe/c;->r1()Z

    move-result v2

    if-eqz v2, :cond_8

    const/4 v3, 0x3

    :goto_7
    move v8, v3

    goto :goto_8

    .line 36
    :cond_8
    iget-object v2, v0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    .line 37
    iget-boolean v2, v2, Lw6/b;->e:Z

    if-eqz v2, :cond_9

    goto :goto_7

    :cond_9
    move v8, v14

    .line 38
    :goto_8
    iget-object v2, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->T()Ll9/a;

    move-result-object v2

    if-nez v2, :cond_a

    return-void

    .line 39
    :cond_a
    new-instance v3, Lx6/e;

    move-object v4, v3

    invoke-virtual {v2}, Ll9/a;->t()Ll9/i0;

    move-result-object v3

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v6

    check-cast v6, Lk6/a;

    .line 40
    iget-boolean v6, v6, Lk6/a;->i:Z

    .line 41
    iget-object v7, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v7}, Lk6/k;->n0()I

    move-result v7

    .line 42
    iget-object v9, v0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    .line 43
    iget-boolean v9, v9, Lw6/b;->e:Z

    .line 44
    invoke-direct/range {p0 .. p2}, Lcom/android/camera/module/Camera2Module;->shouldDoMultiFrameCapture(Landroid/hardware/camera2/CaptureResult;Ll9/B1$a;)Z

    move-result v9

    iget-object v11, v0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    .line 45
    iget-boolean v11, v11, Lm6/t;->d:Z

    .line 46
    iget v2, v2, Ll9/a;->a:I

    move/from16 v16, v7

    move v7, v2

    move-object v2, v4

    move v4, v6

    move/from16 v6, v16

    invoke-direct/range {v2 .. v12}, Lx6/e;-><init>(Ll9/i0;ZIIIIZZZZ)V

    .line 47
    invoke-direct {v0}, Lcom/android/camera/module/Camera2Module;->isCupCaptureRequired()Z

    move-result v3

    .line 48
    iput-boolean v3, v2, Lx6/e;->l:Z

    .line 49
    invoke-virtual {v0}, Lcom/android/camera/module/Camera2Module;->getRawCallbackType()I

    move-result v3

    .line 50
    iput v3, v2, Lx6/e;->k:I

    if-eqz v1, :cond_b

    .line 51
    iget-boolean v1, v1, Ll9/B1$a;->a:Z

    if-eqz v1, :cond_b

    move v1, v14

    goto :goto_9

    :cond_b
    move v1, v13

    :goto_9
    iput-boolean v1, v2, Lx6/e;->n:Z

    .line 52
    iget v1, v0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v3, 0xa7

    if-ne v1, v3, :cond_c

    .line 53
    iget-object v1, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->c()Ll9/h;

    move-result-object v1

    invoke-static {v1}, Ll9/i;->m1(Ll9/h;)Z

    move-result v1

    .line 54
    iput-boolean v1, v2, Lx6/e;->m:Z

    .line 55
    :cond_c
    invoke-virtual {v15}, LPe/c;->s1()V

    .line 56
    new-instance v1, Lx6/c;

    .line 57
    invoke-direct {v1, v2}, Lfa/b;-><init>(Ljava/lang/Object;)V

    .line 58
    new-instance v3, Lx6/a;

    .line 59
    invoke-direct {v3, v2}, Lfa/b;-><init>(Ljava/lang/Object;)V

    .line 60
    new-instance v4, Lx6/d;

    .line 61
    invoke-direct {v4, v2}, Lfa/b;-><init>(Ljava/lang/Object;)V

    .line 62
    new-instance v5, Lx6/f;

    .line 63
    invoke-direct {v5, v2}, Lfa/b;-><init>(Ljava/lang/Object;)V

    .line 64
    new-instance v6, Lx6/b;

    .line 65
    invoke-direct {v6, v2}, Lfa/b;-><init>(Ljava/lang/Object;)V

    .line 66
    iput-object v3, v1, Lfa/b;->b:Lfa/b;

    .line 67
    iput-object v4, v3, Lfa/b;->b:Lfa/b;

    .line 68
    iput-object v5, v4, Lfa/b;->b:Lfa/b;

    .line 69
    iput-object v6, v5, Lfa/b;->b:Lfa/b;

    .line 70
    invoke-virtual {v1}, Lfa/b;->f()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-nez v1, :cond_d

    move v1, v13

    goto :goto_a

    .line 71
    :cond_d
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 72
    :goto_a
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "enableParallel="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    .line 73
    iget-boolean v3, v3, Lw6/b;->e:Z

    .line 74
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " enableShot2Gallery="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, v0, Lcom/android/camera/module/Camera2Module;->mEnableShot2Gallery:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " shotType="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v3, v13, [Ljava/lang/Object;

    const-string v4, "Camera2Module"

    invoke-static {v4, v2, v3}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 75
    iget-object v2, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->K0()Ll9/h0;

    move-result-object v2

    invoke-virtual {v2, v1}, Ll9/h0;->Y(I)V

    .line 76
    iget-object v1, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    iget-boolean v2, v0, Lcom/android/camera/module/Camera2Module;->mEnableShot2Gallery:Z

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 77
    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "setShot2Gallery: isShot2Gallery="

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v5, v13, [Ljava/lang/Object;

    const-string v6, "CameraConfigManager"

    invoke-static {v6, v3, v5}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 78
    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    .line 79
    iput-boolean v2, v1, Ll9/i0;->a1:Z

    .line 80
    invoke-virtual {v0}, Lcom/android/camera/module/Camera2Module;->isHighQualityQuickShotAndQuickShotMixedUseSupport()Z

    move-result v1

    .line 81
    invoke-static {}, LPe/c;->l0()Z

    move-result v2

    if-eqz v2, :cond_e

    .line 82
    iget-object v2, v0, Lcom/android/camera/module/Camera2Module;->mCameraAction:Lm6/e;

    invoke-virtual {v2}, Lm6/e;->M()Z

    move-result v2

    goto :goto_c

    .line 83
    :cond_e
    iget-object v2, v15, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    .line 84
    invoke-virtual {v2}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->z3()Z

    move-result v2

    if-eqz v2, :cond_10

    .line 85
    invoke-virtual {v0}, Lcom/android/camera/module/Camera2Module;->needMixQuickShot()Z

    move-result v2

    if-eqz v2, :cond_f

    if-eqz v1, :cond_f

    goto :goto_b

    :cond_f
    move v14, v13

    :goto_b
    move v2, v14

    goto :goto_c

    :cond_10
    move v2, v1

    .line 86
    :goto_c
    const-string v3, "HQQuickShot | needMixQuickShot:"

    const-string v5, ", isMixQuickShotSupport:"

    .line 87
    invoke-static {v3, v5, v2, v1}, LE1/b0;->b(Ljava/lang/String;Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v1

    .line 88
    new-array v3, v13, [Ljava/lang/Object;

    invoke-static {v4, v1, v3}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 89
    iget-object v0, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    .line 90
    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    .line 91
    iput-boolean v2, v0, Ll9/i0;->o3:Z

    return-void
.end method

.method private updateSizeResult(Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lm6/m$b;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lm6/m$b;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iget-object v2, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v2, Ll9/i0;->w:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    iput-object v0, v1, Ll9/i0;->w:Landroid/util/Size;

    goto :goto_0

    :pswitch_1
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/camera/module/Camera2Module;->updateAlgorithmPreviewFormat(I)V

    goto :goto_0

    :pswitch_2
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    invoke-direct {p0, v0}, Lcom/android/camera/module/Camera2Module;->updateAlgorithmPreviewSize(Landroid/util/Size;)V

    goto :goto_0

    :pswitch_3
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iget-object v2, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v2, Ll9/i0;->n:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    invoke-virtual {v1, v0}, Ll9/i0;->C(Landroid/util/Size;)V

    goto :goto_0

    :pswitch_4
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    invoke-virtual {v1, v0}, Ll9/i0;->z(Landroid/util/Size;)V

    goto :goto_0

    :pswitch_5
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iget-object v2, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v2, Ll9/i0;->K:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v1, Ll9/i0;->K:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iput-object v0, v1, Ll9/i0;->K:Landroid/util/Size;

    goto/16 :goto_0

    :pswitch_6
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iget-object v2, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v2, Ll9/i0;->v:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v1, Ll9/i0;->v:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iput-object v0, v1, Ll9/i0;->v:Landroid/util/Size;

    goto/16 :goto_0

    :pswitch_7
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iget-object v2, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v2, Ll9/i0;->u:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v1, Ll9/i0;->u:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iput-object v0, v1, Ll9/i0;->u:Landroid/util/Size;

    goto/16 :goto_0

    :pswitch_8
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v1, Ll9/i0;->P:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iput-object v0, v1, Ll9/i0;->P:Landroid/util/Size;

    goto/16 :goto_0

    :pswitch_9
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iget-object v2, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v2, Ll9/i0;->t:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v1, Ll9/i0;->t:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iput-object v0, v1, Ll9/i0;->t:Landroid/util/Size;

    goto/16 :goto_0

    :pswitch_a
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iget-object v2, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v2, Ll9/i0;->I:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v1, Ll9/i0;->I:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iput-object v0, v1, Ll9/i0;->I:Landroid/util/Size;

    goto/16 :goto_0

    :pswitch_b
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iget-object v2, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v2, Ll9/i0;->H:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v1, Ll9/i0;->H:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iput-object v0, v1, Ll9/i0;->H:Landroid/util/Size;

    goto/16 :goto_0

    :pswitch_c
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v1, Ll9/i0;->O:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iput-object v0, v1, Ll9/i0;->O:Landroid/util/Size;

    goto/16 :goto_0

    :pswitch_d
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iget-object v2, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v2, Ll9/i0;->s:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v1, Ll9/i0;->s:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iput-object v0, v1, Ll9/i0;->s:Landroid/util/Size;

    goto/16 :goto_0

    :pswitch_e
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iget-object v2, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v2, Ll9/i0;->G:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v1, Ll9/i0;->G:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iput-object v0, v1, Ll9/i0;->G:Landroid/util/Size;

    goto/16 :goto_0

    :pswitch_f
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iget-object v2, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v2, Ll9/i0;->F:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v1, Ll9/i0;->F:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iput-object v0, v1, Ll9/i0;->F:Landroid/util/Size;

    goto/16 :goto_0

    :pswitch_10
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v1, Ll9/i0;->N:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iput-object v0, v1, Ll9/i0;->N:Landroid/util/Size;

    goto/16 :goto_0

    :pswitch_11
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iget-object v2, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v2, Ll9/i0;->r:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v1, Ll9/i0;->r:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iput-object v0, v1, Ll9/i0;->r:Landroid/util/Size;

    goto/16 :goto_0

    :pswitch_12
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lja/d;

    iget-object v2, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v2, Ll9/i0;->x:Lja/d;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v1, Ll9/i0;->x:Lja/d;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iput-object v0, v1, Ll9/i0;->x:Lja/d;

    goto/16 :goto_0

    :pswitch_13
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iget-object v2, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v2, Ll9/i0;->E:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    invoke-virtual {v1, v0}, Ll9/i0;->o(Landroid/util/Size;)V

    goto/16 :goto_0

    :pswitch_14
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iget-object v2, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v2, Ll9/i0;->D:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    invoke-virtual {v1, v0}, Ll9/i0;->p(Landroid/util/Size;)V

    goto/16 :goto_0

    :pswitch_15
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    invoke-virtual {v1, v0}, Ll9/i0;->B(Landroid/util/Size;)V

    goto/16 :goto_0

    :pswitch_16
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iget-object v2, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v2, Ll9/i0;->q:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    invoke-virtual {v1, v0}, Ll9/i0;->L(Landroid/util/Size;)V

    goto/16 :goto_0

    :pswitch_17
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iget-object v2, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v2, Ll9/i0;->C:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v1, Ll9/i0;->C:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iput-object v0, v1, Ll9/i0;->C:Landroid/util/Size;

    goto/16 :goto_0

    :pswitch_18
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iget-object v2, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v2, Ll9/i0;->B:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v1, Ll9/i0;->B:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iput-object v0, v1, Ll9/i0;->B:Landroid/util/Size;

    goto/16 :goto_0

    :pswitch_19
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    invoke-virtual {v1, v0}, Ll9/i0;->A(Landroid/util/Size;)V

    goto/16 :goto_0

    :pswitch_1a
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    iget-object v2, v1, Ll9/h0;->a:Ll9/i0;

    iget-object v2, v2, Ll9/i0;->p:Landroid/util/Size;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    invoke-virtual {v1, v0}, Ll9/i0;->I(Landroid/util/Size;)V

    goto/16 :goto_0

    :pswitch_1b
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Size;

    invoke-interface {v1, v2}, Lk6/k;->G(Landroid/util/Size;)V

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    invoke-virtual {v1, v0}, Ll9/h0;->S(Landroid/util/Size;)V

    goto/16 :goto_0

    :pswitch_1c
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Size;

    invoke-interface {v1, v0}, Lk6/k;->e(Landroid/util/Size;)V

    goto/16 :goto_0

    :cond_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private updateSwMfnr()V
    .locals 4

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isUseSwMfnr()Z

    move-result v0

    const-string/jumbo v1, "setSwMfnr to "

    invoke-static {v1, v0}, LE1/a0;->c(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "Camera2Module"

    invoke-static {v3, v1, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    iget-object v1, p0, Ll9/h0;->a:Ll9/i0;

    iget-boolean v2, v1, Ll9/i0;->h1:Z

    if-eq v2, v0, :cond_0

    iput-boolean v0, v1, Ll9/i0;->h1:Z

    invoke-virtual {p0}, Ll9/h0;->d()Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Ll9/s;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Ll9/s;-><init>(Ll9/h0;I)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    :cond_0
    return-void
.end method

.method private updateThumbSettingWhenShutter(Ll9/x1;I)V
    .locals 1
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "!isSupportMIVI2"
        type = 0x0
    .end annotation

    const/4 v0, 0x1

    if-eq v0, p2, :cond_0

    if-eqz p1, :cond_0

    iget-boolean p2, p1, Ll9/x1;->a:Z

    invoke-virtual {p0, p2}, Lcom/android/camera/module/Camera2Module;->updateEnablePreviewThumbnail(Z)V

    iget-boolean p1, p1, Ll9/x1;->b:Z

    if-nez p1, :cond_0

    iget-boolean p1, p0, Lcom/android/camera/module/Camera2Module;->mSupportAnchorFrame:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->enabledPreviewThumbnail()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string p2, "Camera2Module"

    const-string v0, "onShutter remove thumbnail path for not anchorframe and previewthumbnail"

    invoke-static {p2, v0, p1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    iget-object p0, p0, Ll9/h0;->a:Ll9/i0;

    invoke-virtual {p0}, Ll9/i0;->b()Ljava/lang/String;

    :cond_0
    return-void
.end method

.method private updateVideoSize()V
    .locals 4
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isPadOrFoldingPhone"
        type = 0x0
    .end annotation

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->a()Landroid/util/Size;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, LK2/e;->E()Z

    move-result v1

    if-eqz v1, :cond_1

    sget-boolean v1, LPe/c;->j:Z

    sget-object v1, LPe/c$b;->a:LPe/c;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LPe/c;->t0()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Landroid/util/Size;

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v2

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v0

    invoke-direct {v1, v2, v0}, Landroid/util/Size;-><init>(II)V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->F()I

    move-result v1

    rem-int/lit16 v1, v1, 0xb4

    if-nez v1, :cond_2

    new-instance v1, Landroid/util/Size;

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v0

    invoke-direct {v1, v2, v0}, Landroid/util/Size;-><init>(II)V

    goto :goto_0

    :cond_2
    new-instance v1, Landroid/util/Size;

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v2

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v0

    invoke-direct {v1, v2, v0}, Landroid/util/Size;-><init>(II)V

    :goto_0
    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setVideoSize "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "LoadStreamSizeBase"

    invoke-static {v3, v0, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-object v1, p0, Lm6/m;->C:Landroid/util/Size;

    return-void
.end method

.method public static synthetic vh(LR6/v0;)V
    .locals 0

    invoke-static {p0}, Lcom/android/camera/module/Camera2Module;->lambda$onSingleTapUp$41(LR6/v0;)V

    return-void
.end method

.method public static synthetic vl(Landroid/view/KeyEvent;Landroid/view/KeyEvent$DispatcherState;)Ljava/lang/Boolean;
    .locals 0

    invoke-static {p0, p1}, Lcom/android/camera/module/Camera2Module;->lambda$prepareForKeyCamera$43(Landroid/view/KeyEvent;Landroid/view/KeyEvent$DispatcherState;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic vp()V
    .locals 0

    invoke-static {}, Lcom/android/camera/module/Camera2Module;->lambda$onCaptureCompleted$24()V

    return-void
.end method

.method public static synthetic wi(Ljava/util/concurrent/atomic/AtomicBoolean;LR6/Z;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/android/camera/module/Camera2Module;->lambda$isTransitQueueFull$12(Ljava/util/concurrent/atomic/AtomicBoolean;LR6/Z;)V

    return-void
.end method

.method public static synthetic xl(Lcom/android/camera/module/Camera2Module;Ll9/x1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/camera/module/Camera2Module;->lambda$onShutter$26(Ll9/x1;)V

    return-void
.end method


# virtual methods
.method public announceAccessAfterPictureTakenFinished(Z)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-static {}, LR6/d;->a()Ljava/util/Optional;

    move-result-object p0

    new-instance p1, LG3/s;

    const/16 v0, 0x8

    invoke-direct {p1, v0}, LG3/s;-><init>(I)V

    invoke-virtual {p0, p1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    :cond_0
    return-void
.end method

.method public appendModuleExternalASD(Lcom/android/camera/module/interceptor/base/a;)V
    .locals 4

    invoke-super {p0, p1}, Lcom/android/camera/module/y;->appendModuleExternalASD(Lcom/android/camera/module/interceptor/base/a;)V

    new-instance v0, Ls6/Y;

    invoke-direct {v0}, Lcom/android/camera/module/interceptor/base/i;-><init>()V

    invoke-virtual {p1, v0}, Lcom/android/camera/module/interceptor/base/a;->a(Lcom/android/camera/module/interceptor/base/i;)V

    new-instance v0, Ls6/C0;

    iget-object v1, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {v1}, Lcom/android/camera/module/f0;->q0()LE1/A3;

    move-result-object v1

    :goto_0
    invoke-virtual {p0}, Lcom/android/camera/module/y;->isPreviewNeedMirror()Z

    move-result v2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Ls6/C0;-><init>(ZLJu/c;Z)V

    invoke-virtual {p1, v0}, Lcom/android/camera/module/interceptor/base/a;->a(Lcom/android/camera/module/interceptor/base/i;)V

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mZoomMapController:Lk9/j;

    if-eqz v0, :cond_1

    new-instance v0, Ls6/F0;

    invoke-direct {v0}, Ls6/F0;-><init>()V

    invoke-virtual {p1, v0}, Lcom/android/camera/module/interceptor/base/a;->a(Lcom/android/camera/module/interceptor/base/i;)V

    :cond_1
    new-instance v0, Ls6/O;

    invoke-direct {v0}, Lcom/android/camera/module/interceptor/base/k;-><init>()V

    invoke-virtual {p1, v0}, Lcom/android/camera/module/interceptor/base/a;->a(Lcom/android/camera/module/interceptor/base/i;)V

    new-instance v0, Ls6/t0;

    invoke-direct {v0}, Lcom/android/camera/module/interceptor/base/k;-><init>()V

    invoke-virtual {p1, v0}, Lcom/android/camera/module/interceptor/base/a;->a(Lcom/android/camera/module/interceptor/base/i;)V

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isSupportNightOrLLSASD()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ls6/T;

    invoke-direct {v0}, Lcom/android/camera/module/interceptor/base/k;-><init>()V

    invoke-virtual {p1, v0}, Lcom/android/camera/module/interceptor/base/a;->a(Lcom/android/camera/module/interceptor/base/i;)V

    :cond_2
    new-instance v0, Ls6/i;

    invoke-direct {v0}, Lcom/android/camera/module/interceptor/base/k;-><init>()V

    invoke-virtual {p1, v0}, Lcom/android/camera/module/interceptor/base/a;->a(Lcom/android/camera/module/interceptor/base/i;)V

    new-instance v0, Ls6/P;

    invoke-direct {v0}, Ls6/P;-><init>()V

    invoke-virtual {p1, v0}, Lcom/android/camera/module/interceptor/base/a;->a(Lcom/android/camera/module/interceptor/base/i;)V

    new-instance v0, Ls6/h;

    invoke-direct {v0}, Lcom/android/camera/module/interceptor/base/i;-><init>()V

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Ls6/h;->i:J

    invoke-virtual {p1, v0}, Lcom/android/camera/module/interceptor/base/a;->a(Lcom/android/camera/module/interceptor/base/i;)V

    new-instance v0, Ls6/a;

    invoke-direct {v0}, Ls6/a;-><init>()V

    invoke-virtual {p1, v0}, Lcom/android/camera/module/interceptor/base/a;->a(Lcom/android/camera/module/interceptor/base/i;)V

    new-instance v0, Ls6/N;

    iget-object v1, p0, Lcom/android/camera/module/Camera2Module;->mHdrManager:Lp6/a;

    invoke-direct {v0, v1}, Ls6/N;-><init>(Ll9/a$h;)V

    invoke-virtual {p1, v0}, Lcom/android/camera/module/interceptor/base/a;->a(Lcom/android/camera/module/interceptor/base/i;)V

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isSupportNightOrLLSASD()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ls6/y0;

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getSuperNightCbImpl()Lm6/K;

    move-result-object v1

    invoke-direct {v0, v1}, Ls6/y0;-><init>(Lm6/K;)V

    invoke-virtual {p1, v0}, Lcom/android/camera/module/interceptor/base/a;->a(Lcom/android/camera/module/interceptor/base/i;)V

    :cond_3
    new-instance v0, Ls6/W;

    invoke-direct {v0}, Ls6/W;-><init>()V

    invoke-virtual {p1, v0}, Lcom/android/camera/module/interceptor/base/a;->a(Lcom/android/camera/module/interceptor/base/i;)V

    new-instance v0, Ls6/K;

    iget-object v1, p0, Lcom/android/camera/module/y;->mFlashAsdManager:Lk6/h;

    check-cast v1, Ln6/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v0, v1}, Ls6/K;-><init>(Lcom/android/camera/module/X;)V

    invoke-virtual {p1, v0}, Lcom/android/camera/module/interceptor/base/a;->a(Lcom/android/camera/module/interceptor/base/i;)V

    new-instance v0, Ls6/Z;

    invoke-direct {v0}, Lcom/android/camera/module/interceptor/base/k;-><init>()V

    invoke-virtual {p1, v0}, Lcom/android/camera/module/interceptor/base/a;->a(Lcom/android/camera/module/interceptor/base/i;)V

    new-instance v0, Ls6/x;

    sget-object v1, Lcom/android/camera/c$b;->a:Lcom/android/camera/c;

    invoke-direct {v0, v1}, Ls6/x;-><init>(Lcom/android/camera/c;)V

    invoke-virtual {p1, v0}, Lcom/android/camera/module/interceptor/base/a;->a(Lcom/android/camera/module/interceptor/base/i;)V

    new-instance v0, Ls6/S;

    invoke-direct {v0}, Lcom/android/camera/module/interceptor/base/k;-><init>()V

    invoke-virtual {p1, v0}, Lcom/android/camera/module/interceptor/base/a;->a(Lcom/android/camera/module/interceptor/base/i;)V

    new-instance v0, Ls6/Q;

    invoke-direct {v0}, Lcom/android/camera/module/interceptor/base/i;-><init>()V

    invoke-virtual {p1, v0}, Lcom/android/camera/module/interceptor/base/a;->a(Lcom/android/camera/module/interceptor/base/i;)V

    new-instance v0, Ls6/u0;

    invoke-direct {v0}, Lcom/android/camera/module/interceptor/base/k;-><init>()V

    invoke-virtual {p1, v0}, Lcom/android/camera/module/interceptor/base/a;->a(Lcom/android/camera/module/interceptor/base/i;)V

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    invoke-static {v0}, Ll9/i;->J2(Ll9/h;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object v0

    const-string v1, "pref_camera_dirt_detection"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, LXh/a;->h(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Ls6/E;

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mDirtDetection:Lm6/c;

    invoke-direct {v0, p0}, Ls6/E;-><init>(Ll9/a$e;)V

    invoke-virtual {p1, v0}, Lcom/android/camera/module/interceptor/base/a;->a(Lcom/android/camera/module/interceptor/base/i;)V

    :cond_4
    return-void
.end method

.method public appendPhotoSaveInterceptors(Lpq/a;)V
    .locals 0

    return-void
.end method

.method public appendPreviewDecoder(Lhi/e;Lhi/f;LMr/i;)V
    .locals 1

    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    iget-object v0, v0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v0}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->E2()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/android/camera/data/data/A;->W()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->getHandGestureDecoderFactory()Lgi/c;

    move-result-object p0

    invoke-virtual {p1, p0, p2}, Lhi/e;->d(Lhi/c;Lhi/f;)V

    const/4 p0, 0x4

    filled-new-array {p0}, [I

    move-result-object p0

    invoke-virtual {p3, p0}, LMr/i;->a([I)V

    :cond_0
    return-void
.end method

.method public declared-synchronized beforeCameraClosed(Ll9/a;)V
    .locals 2

    monitor-enter p0

    :try_start_0
    invoke-super {p0, p1}, Lcom/xiaomi/camera/module/PhotoBase;->beforeCameraClosed(Ll9/a;)V

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget-boolean v0, v0, Lm6/t;->d:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ll9/a;->f()V

    iget-object p1, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iput-boolean v1, p1, Lm6/t;->d:Z

    invoke-virtual {p1}, Lm6/t;->f()V

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    :goto_0
    iget-object p1, p0, Lcom/android/camera/module/Camera2Module;->mNightManager:Lm6/x;

    invoke-virtual {p1}, Lm6/x;->i()V

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object p1

    sget v0, Li3/b;->N:I

    invoke-virtual {p1, v0, v1}, Lcom/xiaomi/camera/effect/EffectController;->Z(IZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public beforeGotoGallery()V
    .locals 1

    invoke-super {p0}, Lcom/android/camera/module/y;->beforeGotoGallery()V

    invoke-static {}, LK4/b;->a()Ljava/util/Optional;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Optional;->isPresent()Z

    move-result p0

    if-eqz p0, :cond_0

    sget-boolean p0, LSa/c;->i:Z

    if-nez p0, :cond_0

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object p0

    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lv2/E0;->L(I)V

    :cond_0
    return-void
.end method

.method public calculateTimeout()J
    .locals 2

    invoke-static {}, Lcom/android/camera/data/data/I;->W()Z

    move-result p0

    if-eqz p0, :cond_0

    const-wide/16 v0, 0x5dc0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x2ee0

    return-wide v0
.end method

.method public canDragOutSuspendButton()Z
    .locals 0
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->checkDragCondition()Z

    move-result p0

    return p0
.end method

.method public bridge synthetic canMoveWhenProcessing()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public checkDisplayOrientation()V
    .locals 2

    invoke-virtual {p0}, Lcom/android/camera/module/y;->isCreated()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-super {p0}, Lcom/android/camera/module/y;->checkDisplayOrientation()V

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->p0()Lv6/q;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->p0()Lv6/q;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->F()I

    move-result v1

    invoke-interface {v0, v1}, Lv6/q;->a(I)V

    :cond_1
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->updateVideoSize()V

    return-void
.end method

.method public checkDragCondition()Z
    .locals 2

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isLongExpCaptureInCaptureMode()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    iget-boolean v0, v0, Ll9/i0;->l0:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->w0()I

    move-result v0

    const/4 v1, 0x3

    if-eq v1, v0, :cond_1

    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v0

    check-cast v0, Lk6/a;

    iget-boolean v0, v0, Lk6/a;->i:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {v0}, LR6/l1;->isShooting()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {p0}, LR6/l1;->isInCountDown()Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public checkIntentAndCapture()V
    .locals 6

    iget-object v0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    if-eqz v0, :cond_5

    invoke-interface {v0}, Lcom/android/camera/module/f0;->R7()LMr/n;

    move-result-object v1

    invoke-virtual {v1}, LMr/n;->c()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Lcom/android/camera/module/f0;->R7()LMr/n;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getActivity()Landroidx/fragment/app/l;

    move-result-object v2

    invoke-virtual {v1, v2}, LMr/n;->r(Landroidx/fragment/app/l;)Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getActivity()Landroidx/fragment/app/l;

    move-result-object v1

    const-string v2, "Camera2Module"

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/app/Activity;->hasWindowFocus()Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_1

    sget-boolean v3, LPe/d;->m:Z

    if-nez v3, :cond_1

    invoke-interface {v0}, Lcom/android/camera/module/f0;->R7()LMr/n;

    move-result-object v3

    iget-object v3, v3, LMr/n;->a:Landroid/content/Intent;

    if-nez v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    const-string v5, "focus_not_required"

    invoke-virtual {v3, v5, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v3

    :goto_0
    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "android.intent.extra.CAMERA_OPEN_ONLY"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    invoke-interface {v0}, Lcom/android/camera/module/f0;->R3()Z

    move-result v1

    if-nez v1, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "checkIntentAndCapture: MSG_STILL_CAPTURE, mHandler: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {v2, v1, v3}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p0, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    if-eqz p0, :cond_2

    const/16 v1, 0x35

    const-wide/16 v2, 0x3e8

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_2
    invoke-interface {v0}, Lcom/android/camera/module/f0;->X5()V

    return-void

    :cond_3
    :goto_1
    invoke-interface {v0}, Lcom/android/camera/module/f0;->isActivityPaused()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    if-nez v1, :cond_4

    const-string v0, "current = null"

    goto :goto_2

    :cond_4
    invoke-virtual {v1}, Landroid/app/Activity;->hasWindowFocus()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    :goto_2
    filled-new-array {p0, v0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "checkIntentAndCapture: reject by dialog. pause:%b , focus:%b"

    invoke-static {v2, v0, p0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_5
    return-void
.end method

.method public checkMoreFrameCaptureLockAFAE()Z
    .locals 7
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "supportMoreFrameCaptureLockAFAE"
        type = 0x0
    .end annotation

    .line 5
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 6
    new-array p0, v1, [Ljava/lang/Object;

    const-string v0, "Camera2Module"

    const-string v2, "mCamera2Device == null, return"

    invoke-static {v0, v2, p0}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v1

    .line 7
    :cond_0
    sget-boolean v2, LPe/c;->j:Z

    .line 8
    sget-object v2, LPe/c$b;->a:LPe/c;

    .line 9
    iget-object v3, v2, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    .line 10
    invoke-virtual {v3}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->I4()Z

    move-result v3

    if-nez v3, :cond_1

    goto/16 :goto_1

    .line 11
    :cond_1
    invoke-virtual {v0}, Ll9/a;->t()Ll9/i0;

    move-result-object v3

    .line 12
    iget-boolean v3, v3, Ll9/i0;->W0:Z

    .line 13
    iget-object v2, v2, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    if-eqz v3, :cond_2

    .line 14
    invoke-virtual {v2}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->O3()Z

    move-result v3

    if-eqz v3, :cond_2

    goto/16 :goto_1

    .line 15
    :cond_2
    iget-object v3, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {v3}, LE1/h4;->a()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_4

    iget-object v3, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v3}, Lk6/k;->b0()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 16
    invoke-virtual {v2}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->j()Z

    move-result v3

    if-eqz v3, :cond_4

    :cond_3
    move v3, v4

    goto :goto_0

    :cond_4
    move v3, v1

    .line 17
    :goto_0
    invoke-static {}, Lcom/android/camera/module/g0;->m()Z

    move-result v5

    if-nez v5, :cond_5

    iget-object v5, p0, Lcom/android/camera/module/Camera2Module;->mNightManager:Lm6/x;

    .line 18
    iget-boolean v6, v5, Lm6/x;->f:Z

    if-nez v6, :cond_5

    if-nez v3, :cond_5

    .line 19
    iget-boolean v5, v5, Lm6/x;->m:Z

    if-nez v5, :cond_5

    .line 20
    invoke-virtual {v0}, Ll9/a;->t()Ll9/i0;

    move-result-object v5

    .line 21
    iget-boolean v5, v5, Ll9/i0;->W0:Z

    if-nez v5, :cond_5

    goto :goto_1

    .line 22
    :cond_5
    iget-object v5, p0, Lcom/android/camera/module/Camera2Module;->mNightManager:Lm6/x;

    .line 23
    iget-boolean v5, v5, Lm6/x;->m:Z

    if-eqz v5, :cond_6

    if-nez v3, :cond_6

    goto :goto_1

    .line 24
    :cond_6
    invoke-static {}, Lcom/android/camera/module/g0;->m()Z

    move-result v3

    if-nez v3, :cond_a

    iget-object v3, p0, Lcom/android/camera/module/Camera2Module;->mNightManager:Lm6/x;

    .line 25
    iget-boolean v3, v3, Lm6/x;->f:Z

    if-eqz v3, :cond_7

    goto :goto_2

    .line 26
    :cond_7
    iget-object v2, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {v2}, LE1/h4;->a()Z

    move-result v2

    if-eqz v2, :cond_8

    .line 27
    iget-object v2, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->c()Ll9/h;

    move-result-object v2

    invoke-virtual {v0, v2}, Ll9/a;->y1(Ll9/h;)Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_1

    .line 28
    :cond_8
    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->S()Z

    move-result p0

    if-eqz p0, :cond_9

    :goto_1
    return v1

    :cond_9
    return v4

    .line 29
    :cond_a
    :goto_2
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return v1
.end method

.method public checkMotionStatus(Ll9/a;Ll9/h;)Z
    .locals 4
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportMotionCaptureType"
        type = 0x2
    .end annotation

    const/4 p2, 0x0

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ll9/a;->B()Landroid/hardware/camera2/CaptureResult;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-static {p1}, Ll9/p0;->m(Landroid/hardware/camera2/CaptureResult;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "tag of motion capture type is: "

    invoke-static {v2, v1}, LE1/R2;->d(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object v1

    new-array v2, p2, [Ljava/lang/Object;

    const-string v3, "Camera2Module"

    invoke-static {v3, v1, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    const/4 v2, 0x4

    if-eq v0, v2, :cond_0

    move v2, p2

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    iget-object v3, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v3}, Lk6/k;->T()Ll9/a;

    move-result-object v3

    invoke-virtual {v3}, Ll9/a;->t()Ll9/i0;

    move-result-object v3

    iput v0, v3, Ll9/i0;->i3:I

    if-nez v2, :cond_1

    sget-object v0, Lia/B0;->Z:Lia/C0;

    const v2, 0xbabe

    invoke-static {p1, v0, v2}, Lia/D0;->l(Landroid/hardware/camera2/CaptureResult;Lia/C0;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    if-eqz p1, :cond_2

    aget p1, p1, p2

    if-ne p1, v1, :cond_2

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->T()Ll9/a;

    move-result-object p0

    invoke-virtual {p0}, Ll9/a;->t()Ll9/i0;

    move-result-object p0

    iget-byte p0, p0, Ll9/i0;->k2:B

    if-eqz p0, :cond_2

    :cond_1
    return v1

    :cond_2
    return p2
.end method

.method public checkSuperResolutionValid()Z
    .locals 6
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    const-string v1, "Camera2Module"

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_0

    const-string/jumbo p0, "updateSuperResolution: null camera device"

    new-array v0, v2, [Ljava/lang/Object;

    invoke-static {v1, p0, v0}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v3

    :cond_0
    iget-object v4, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v4}, Lk6/k;->b0()Z

    move-result v4

    if-eqz v4, :cond_1

    return v3

    :cond_1
    iget v0, v0, Ll9/a;->a:I

    invoke-static {v0}, Lv6/f;->f0(I)Z

    move-result v4

    if-eqz v4, :cond_2

    const-string p0, "SR force off for ultra wide camera"

    new-array v0, v2, [Ljava/lang/Object;

    invoke-static {v1, p0, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v3

    :cond_2
    invoke-static {v0}, Lv6/f;->d0(I)Z

    move-result v4

    if-eqz v4, :cond_3

    sget-object v4, LPe/c$b;->a:LPe/c;

    iget-object v4, v4, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v4}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->F4()Z

    move-result v4

    if-nez v4, :cond_3

    const-string p0, "HAL doesn\'t support SR in macro mode."

    new-array v0, v2, [Ljava/lang/Object;

    invoke-static {v1, p0, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v3

    :cond_3
    invoke-static {v0}, Lv6/f;->d0(I)Z

    move-result v0

    const-string v4, "macro camera prefers MFNR to SR"

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    invoke-static {v0}, Ll9/i;->F1(Ll9/h;)Z

    move-result v0

    if-eqz v0, :cond_4

    new-array p0, v2, [Ljava/lang/Object;

    invoke-static {v1, v4, p0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v3

    :cond_4
    sget-object v0, LPe/c$b;->a:LPe/c;

    invoke-virtual {v0}, LPe/c;->Z2()Z

    move-result v5

    if-eqz v5, :cond_5

    iget p0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {p0}, Lcom/android/camera/data/data/k;->M0(I)Z

    move-result p0

    if-eqz p0, :cond_5

    new-array p0, v2, [Ljava/lang/Object;

    invoke-static {v1, v4, p0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v3

    :cond_5
    iget-object p0, v0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {p0}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->l3()Z

    move-result v0

    if-eqz v0, :cond_6

    sget-boolean v0, LPe/c;->j:Z

    invoke-virtual {p0}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->l3()Z

    move-result p0

    if-eqz p0, :cond_6

    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object p0

    const-string v0, "pref_camera_sr_enable_key"

    invoke-virtual {p0, v0, v3}, LXh/a;->h(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_6

    return v2

    :cond_6
    const-string p0, "SR is disabled"

    new-array v0, v2, [Ljava/lang/Object;

    invoke-static {v1, p0, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v3
.end method

.method public closeCamera()V
    .locals 4

    invoke-super {p0}, Lcom/xiaomi/camera/module/PhotoBase;->closeCamera()V

    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mSupportAnchorFrameAsThumbnail:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mCacheImageDecoder:Lw6/a;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "CacheImageDecoder"

    const-string v3, "quit"

    invoke-static {v2, v3, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object v1, Lcom/xiaomi/camera/rx/CameraSchedulers;->sCameraWorkScheduler:Lio/reactivex/v;

    new-instance v2, LE1/C0;

    const/16 v3, 0xb

    invoke-direct {v2, v0, v3}, LE1/C0;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1, v2}, LL4/s;->i(Lio/reactivex/v;Ljava/lang/Runnable;)Lio/reactivex/disposables/c;

    :cond_0
    sget-boolean v0, LPe/d;->i:Z

    if-eqz v0, :cond_1

    invoke-static {}, LSh/c;->a()LSh/c;

    move-result-object v0

    sget-wide v1, LH5/a;->a:J

    invoke-virtual {v0, v1, v2}, LSh/c;->d(J)V

    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleCallback()Lcom/android/camera/module/f0;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/module/f0;->Ui()LJu/A;

    move-result-object p0

    invoke-interface {p0}, LJu/A;->clear()V

    return-void
.end method

.method public consumePreference(I)Z
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_21

    const/4 v2, 0x2

    if-eq p1, v2, :cond_20

    const/4 v2, 0x3

    if-eq p1, v2, :cond_1f

    const/4 v2, 0x4

    if-eq p1, v2, :cond_1e

    const/16 v2, 0x37

    if-eq p1, v2, :cond_1d

    const/16 v2, 0x38

    if-eq p1, v2, :cond_1c

    const/16 v2, 0x3b

    if-eq p1, v2, :cond_1b

    const/16 v2, 0x3c

    if-eq p1, v2, :cond_1a

    const/16 v2, 0x5e

    if-eq p1, v2, :cond_c

    const/16 v2, 0x5f

    if-eq p1, v2, :cond_b

    const/16 v2, 0x65

    if-eq p1, v2, :cond_a

    const/16 v2, 0x66

    if-eq p1, v2, :cond_9

    const/16 v2, 0x71

    if-eq p1, v2, :cond_8

    const/16 v2, 0x72

    if-eq p1, v2, :cond_7

    const/16 v2, 0x86

    if-eq p1, v2, :cond_6

    const/16 v2, 0x87

    if-eq p1, v2, :cond_5

    const/16 v2, 0x96

    if-eq p1, v2, :cond_2

    const/16 v2, 0x97

    if-eq p1, v2, :cond_1

    sparse-switch p1, :sswitch_data_0

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    packed-switch p1, :pswitch_data_2

    packed-switch p1, :pswitch_data_3

    packed-switch p1, :pswitch_data_4

    packed-switch p1, :pswitch_data_5

    packed-switch p1, :pswitch_data_6

    invoke-super {p0, p1}, Lcom/android/camera/module/y;->consumePreference(I)Z

    move-result v2

    if-nez v2, :cond_1e

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0, p1}, Lk6/k;->f1(I)Z

    move-result p0

    if-eqz p0, :cond_0

    goto/16 :goto_5

    :cond_0
    return v0

    :pswitch_0
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateStyleTexture()V

    return v1

    :pswitch_1
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateStyleTemperature()V

    return v1

    :pswitch_2
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateStyleTune()V

    return v1

    :pswitch_3
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateStyleTone()V

    return v1

    :pswitch_4
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getApertureManager()LU1/f;

    move-result-object p0

    invoke-interface {p0}, LU1/f;->M()V

    return v1

    :pswitch_5
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateAiScene()V

    return v1

    :pswitch_6
    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->K0()Ll9/h0;

    move-result-object p1

    iget-object p0, p0, Lcom/android/camera/module/y;->mAppStateMgr:Lk6/b;

    check-cast p0, Lk6/a;

    iget p0, p0, Lk6/a;->c:I

    invoke-virtual {p1, p0}, Ll9/h0;->B(I)V

    return v1

    :pswitch_7
    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object p1

    const-string v0, "pref_camera_mfnr_sat_enable_key"

    invoke-virtual {p1, v0, v1}, LXh/a;->h(Ljava/lang/String;Z)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/camera/module/Camera2Module;->updateMfnr(Z)V

    return v1

    :pswitch_8
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->updateFocusMode()V

    return v1

    :pswitch_9
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateBeauty()V

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->O()V

    return v1

    :pswitch_a
    invoke-virtual {p0}, Lcom/android/camera/module/y;->setEvValue()V

    return v1

    :pswitch_b
    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mHdrManager:Lp6/a;

    invoke-virtual {p0}, Lp6/a;->i()V

    return v1

    :pswitch_c
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateFlashPreference()V

    return v1

    :pswitch_d
    invoke-static {}, Lcom/android/camera/data/data/A;->c()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/camera/module/y;->updateAntiBanding(Ljava/lang/String;)V

    return v1

    :pswitch_e
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateStyleNoise()V

    return v1

    :pswitch_f
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateStyleSoftLight()V

    return v1

    :pswitch_10
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateStyleVignette()V

    return v1

    :pswitch_11
    invoke-virtual {p0}, Lcom/android/camera/module/y;->updateSunriseSunsetTimestamp()V

    return v1

    :pswitch_12
    invoke-virtual {p0}, Lcom/android/camera/module/y;->updateOpMode()V

    return v1

    :pswitch_13
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateESPDisplay()V

    return v1

    :pswitch_14
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateSoftLightRing()V

    return v1

    :pswitch_15
    invoke-virtual {p0}, Lcom/android/camera/module/y;->idleManuallyFocus()V

    return v1

    :pswitch_16
    invoke-virtual {p0}, Lcom/android/camera/module/y;->updateFocusDistance()V

    return v1

    :pswitch_17
    invoke-virtual {p0}, Lcom/android/camera/module/y;->setFocusDistanceByGear()V

    return v1

    :pswitch_18
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->updateMotionCapture()V

    return v1

    :pswitch_19
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateSharpness()V

    return v1

    :pswitch_1a
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateSaturation()V

    return v1

    :pswitch_1b
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateContrast()V

    return v1

    :pswitch_1c
    invoke-virtual {p0}, Lcom/android/camera/module/y;->focusCenter()V

    return v1

    :pswitch_1d
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getZoomManager()Lh9/a;

    move-result-object p0

    invoke-interface {p0}, Lh9/a;->a0()V

    return v1

    :pswitch_1e
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->updateDecodePreview()V

    return v1

    :pswitch_1f
    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->K0()Ll9/h0;

    move-result-object p1

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isZslPreferred()Z

    move-result p0

    invoke-virtual {p1, p0}, Ll9/h0;->G(Z)V

    return v1

    :sswitch_0
    invoke-virtual {p0}, Lcom/android/camera/module/y;->updateSessionParams()V

    return v1

    :sswitch_1
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateCvType()V

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateFilter()V

    return v1

    :sswitch_2
    invoke-virtual {p0}, Lcom/android/camera/module/y;->updateSecondScreenFlashPreference()V

    return v1

    :sswitch_3
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateIsoRange()V

    return v1

    :sswitch_4
    invoke-virtual {p0}, Lcom/android/camera/module/y;->updateFoldState()V

    return v1

    :sswitch_5
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateStyleVibrance()V

    return v1

    :sswitch_6
    invoke-virtual {p0}, Lcom/android/camera/module/y;->updateTrackFocus()V

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateTrackEye()V

    return v1

    :sswitch_7
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateHighQualityPreferred()V

    return v1

    :sswitch_8
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->updateAiShutter()V

    return v1

    :sswitch_9
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateASD()V

    return v1

    :sswitch_a
    invoke-virtual {p0}, Lcom/android/camera/module/y;->updateThermalLevel()V

    return v1

    :sswitch_b
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->updateEvValue()V

    return v1

    :sswitch_c
    invoke-virtual {p0}, Lcom/android/camera/module/y;->updateUltraWideLDC()V

    return v1

    :sswitch_d
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->updateShotDetermine()V

    return v1

    :sswitch_e
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->updateSwMfnr()V

    return v1

    :sswitch_f
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateSuperResolution()V

    return v1

    :sswitch_10
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->updateJpegQuality()V

    return v1

    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateLiteGalleryStatus()V

    return v1

    :cond_2
    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mHdrManager:Lp6/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object p1

    const-class v0, Lr2/C;

    invoke-virtual {p1, v0}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lr2/C;

    if-eqz p1, :cond_1e

    invoke-virtual {p1}, Lcom/android/camera/data/data/c;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    goto/16 :goto_5

    :cond_3
    iget-object p0, p0, Lp6/a;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/camera/module/Camera2Module;

    if-nez p0, :cond_4

    goto/16 :goto_5

    :cond_4
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v0

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v2

    invoke-static {v2}, Ll9/i;->p3(Ll9/h;)Z

    move-result v2

    if-eqz v2, :cond_1e

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result p0

    invoke-virtual {p1, p0}, Lr2/C;->getComponentValue(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p1

    invoke-static {p0}, Lr2/C;->m(Ljava/lang/String;)I

    move-result p0

    iget-object v0, p1, Ll9/h0;->a:Ll9/i0;

    iget v2, v0, Ll9/i0;->V0:I

    if-eq v2, p0, :cond_1e

    iput p0, v0, Ll9/i0;->V0:I

    invoke-virtual {p1}, Ll9/h0;->d()Ljava/util/Optional;

    move-result-object p0

    new-instance v0, Ll9/m;

    invoke-direct {v0, p1, v1}, Ll9/m;-><init>(Ll9/h0;I)V

    invoke-virtual {p0, v0}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return v1

    :cond_5
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->updateEdgeWideLDC()V

    return v1

    :cond_6
    invoke-virtual {p0}, Lcom/android/camera/module/y;->updateCloseFocus()V

    return v1

    :cond_7
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getExposureModeManager()LU1/g;

    move-result-object p0

    invoke-interface {p0}, LU1/g;->q()V

    return v1

    :cond_8
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->setFaceAEStrategy()V

    return v1

    :cond_9
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updatePortraitRepairEnable()V

    return v1

    :cond_a
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->updateCaptureHint()V

    return v1

    :cond_b
    invoke-virtual {p0, p0}, Lcom/android/camera/module/y;->initializeMetaDataCallback(Lcom/android/camera/module/y;)V

    return v1

    :cond_c
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getImageCameraMgr()Lm6/f;

    move-result-object p1

    iget p0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {p0}, Lcom/android/camera/data/data/r;->j0(I)Z

    move-result p0

    iget-object v2, p1, Lk6/e;->N:Ll9/h;

    iget-object v3, p1, Lk6/e;->a:Ll9/a;

    iget-object v4, p1, Lk6/e;->b:Lcom/android/camera/module/y;

    invoke-interface {v4}, Lcom/android/camera/module/e0;->getModuleIndex()I

    move-result v4

    const/16 v5, 0xa3

    if-eq v4, v5, :cond_e

    iget-object v4, p1, Lk6/e;->b:Lcom/android/camera/module/y;

    invoke-interface {v4}, Lcom/android/camera/module/e0;->getModuleIndex()I

    move-result v4

    const/16 v5, 0xab

    if-ne v4, v5, :cond_d

    invoke-static {v2}, Ll9/i;->H1(Ll9/h;)Z

    move-result v4

    if-nez v4, :cond_e

    :cond_d
    iget-object v4, p1, Lk6/e;->b:Lcom/android/camera/module/y;

    invoke-interface {v4}, Lcom/android/camera/module/e0;->getModuleIndex()I

    move-result v4

    const/16 v5, 0xaf

    if-ne v4, v5, :cond_1e

    invoke-static {v2}, Ll9/i;->N1(Ll9/h;)Z

    move-result v4

    if-eqz v4, :cond_1e

    :cond_e
    invoke-static {v2}, Ll9/i;->X2(Ll9/h;)Z

    move-result v2

    if-eqz v2, :cond_10

    iget-object p0, p1, Lk6/e;->J:Ll9/h0;

    iget-object p1, p1, Lk6/e;->N:Ll9/h;

    invoke-static {p1}, Ll9/i;->M1(Ll9/h;)Z

    move-result p1

    if-eqz p1, :cond_f

    invoke-static {}, Lcom/android/camera/data/data/A;->Y()Z

    move-result p1

    if-nez p1, :cond_f

    move v0, v1

    :cond_f
    invoke-virtual {p0, v0}, Ll9/h0;->O(Z)V

    return v1

    :cond_10
    iget-object v2, p1, Lk6/e;->N:Ll9/h;

    invoke-static {v2}, Ll9/i;->L1(Ll9/h;)Z

    move-result v2

    if-eqz v2, :cond_1e

    invoke-static {}, Lcom/android/camera/data/data/A;->J()Z

    move-result v2

    const-string/jumbo v4, "updateAsdNightPreferred isAsdNightOn ="

    invoke-static {v4, v2}, LE1/a0;->c(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v4

    new-array v5, v0, [Ljava/lang/Object;

    const-string v6, "ImageModuleCameraManager"

    invoke-static {v6, v4, v5}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v3, :cond_1e

    iget-object v3, p1, Lk6/e;->J:Ll9/h0;

    xor-int/lit8 v4, v2, 0x1

    invoke-virtual {v3, v4}, Ll9/h0;->O(Z)V

    invoke-static {}, Lcom/android/camera/data/data/I;->l0()Z

    move-result v3

    if-nez v3, :cond_12

    sget-boolean v3, LPe/c;->j:Z

    sget-object v3, LPe/c$b;->a:LPe/c;

    invoke-virtual {v3}, LPe/c;->q1()V

    iget-object v3, p1, Lk6/e;->b:Lcom/android/camera/module/y;

    invoke-interface {v3}, Lcom/android/camera/module/e0;->getModuleIndex()I

    move-result v3

    invoke-static {v3}, Lcom/android/camera/data/data/k;->M0(I)Z

    move-result v3

    if-nez v3, :cond_12

    iget-object v3, p1, Lk6/e;->J:Ll9/h0;

    iget-object v3, v3, Ll9/h0;->a:Ll9/i0;

    iget v3, v3, Ll9/i0;->j0:I

    if-ne v3, v1, :cond_11

    goto :goto_0

    :cond_11
    move v3, v0

    goto :goto_1

    :cond_12
    :goto_0
    move v3, v1

    :goto_1
    iget-object v4, p1, Lk6/e;->J:Ll9/h0;

    if-nez p0, :cond_14

    if-eqz v3, :cond_13

    goto :goto_2

    :cond_13
    move p0, v0

    goto :goto_3

    :cond_14
    :goto_2
    move p0, v1

    :goto_3
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "setMiviNightIconDisabled: "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v5, v0, [Ljava/lang/Object;

    const-string v6, "CameraConfigManager"

    invoke-static {v6, v3, v5}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v3, v4, Ll9/h0;->a:Ll9/i0;

    iget-boolean v5, v3, Ll9/i0;->T0:Z

    if-eq v5, p0, :cond_15

    iput-boolean p0, v3, Ll9/i0;->T0:Z

    :cond_15
    invoke-virtual {v4}, Ll9/h0;->d()Ljava/util/Optional;

    move-result-object p0

    new-instance v3, Ll9/D;

    invoke-direct {v3, v4, v0}, Ll9/D;-><init>(Ll9/h0;I)V

    invoke-virtual {p0, v3}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    iget-object p0, p1, Lk6/e;->N:Ll9/h;

    invoke-static {p0}, Ll9/i;->M1(Ll9/h;)Z

    move-result p0

    if-eqz p0, :cond_18

    iget-object p0, p1, Lk6/e;->J:Ll9/h0;

    if-nez v2, :cond_17

    iget-object p1, p1, Lk6/e;->b:Lcom/android/camera/module/y;

    invoke-interface {p1}, Lcom/android/camera/module/e0;->getModuleIndex()I

    move-result p1

    invoke-static {p1}, Lcom/android/camera/data/data/k;->e1(I)Z

    move-result p1

    if-eqz p1, :cond_16

    goto :goto_4

    :cond_16
    const/16 v0, 0xa

    :cond_17
    :goto_4
    invoke-virtual {p0, v0}, Ll9/h0;->Q(I)V

    return v1

    :cond_18
    if-eqz v2, :cond_19

    iget-object p0, p1, Lk6/e;->J:Ll9/h0;

    invoke-virtual {p0, v1}, Ll9/h0;->q(I)V

    return v1

    :cond_19
    iget-object p0, p1, Lk6/e;->J:Ll9/h0;

    const p1, 0x11111110

    invoke-virtual {p0, p1}, Ll9/h0;->p(I)V

    return v1

    :cond_1a
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateCinematicPhoto()V

    return v1

    :cond_1b
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateOnTripMode()V

    return v1

    :cond_1c
    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mNightManager:Lm6/x;

    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1}, Lm6/x;->l(Landroid/hardware/camera2/CaptureResult;Ll9/B1$a;)V

    return v1

    :cond_1d
    invoke-virtual {p0}, Lcom/android/camera/module/y;->updateModuleRelated()V

    :cond_1e
    :goto_5
    return v1

    :cond_1f
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object p0

    invoke-interface {p0, v0}, Lk6/k;->C0(Z)V

    return v1

    :cond_20
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateFilter()V

    return v1

    :cond_21
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->updatePictureAndPreviewSize()V

    return v1

    :sswitch_data_0
    .sparse-switch
        0x7 -> :sswitch_10
        0x1e -> :sswitch_f
        0x2a -> :sswitch_e
        0x2c -> :sswitch_d
        0x2f -> :sswitch_c
        0x3f -> :sswitch_b
        0x42 -> :sswitch_a
        0x46 -> :sswitch_9
        0x52 -> :sswitch_8
        0x54 -> :sswitch_7
        0x56 -> :sswitch_6
        0x79 -> :sswitch_5
        0x92 -> :sswitch_4
        0x9a -> :sswitch_3
        0x9c -> :sswitch_2
        0xa3 -> :sswitch_1
        0xcafe -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x16
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x80
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x89
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x9f
        :pswitch_10
        :pswitch_f
        :pswitch_e
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x9
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x22
        :pswitch_7
        :pswitch_6
        :pswitch_5
    .end packed-switch

    :pswitch_data_6
    .packed-switch 0x68
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public consumeWatermarkCoordinate(J)V
    .locals 0
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    return-void
.end method

.method public createCameraManager()Lk6/e;
    .locals 1

    .line 2
    new-instance v0, Lm6/f;

    invoke-direct {v0, p0}, Lm6/f;-><init>(Lcom/android/camera/module/Camera2Module;)V

    return-object v0
.end method

.method public bridge synthetic createCameraManager()Lk6/k;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->createCameraManager()Lk6/e;

    move-result-object p0

    return-object p0
.end method

.method public createFaceBeautyAnimatorManager()V
    .locals 2
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportFacePossEnable"
        type = 0x2
    .end annotation

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    invoke-static {v0}, Ll9/i;->r1(Ll9/h;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {v0}, Ll9/i;->k5(Ll9/h;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    if-eqz v0, :cond_1

    sget-object v1, Lia/z0;->E3:Lia/C0;

    invoke-virtual {v1}, Lia/C0;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ll9/h;->S0(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object v0

    invoke-virtual {v0}, Lu2/V;->M()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->b0()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Lo6/d;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lo6/d;-><init>(Lcom/android/camera/module/Camera2Module;Z)V

    iput-object v0, p0, Lcom/android/camera/module/Camera2Module;->mFaceAnim:Lo6/d;

    invoke-virtual {v0}, Lo6/d;->init()V

    :cond_1
    :goto_0
    return-void
.end method

.method public doAttach()V
    .locals 18
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    move-object/from16 v0, p0

    const-string v1, "crop-temp"

    iget-object v2, v0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getActivity()Landroidx/fragment/app/l;

    move-result-object v3

    iget-object v4, v0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v4}, Lk6/g;->s()Z

    move-result v4

    const-string v5, "Camera2Module"

    const/4 v6, 0x0

    if-nez v4, :cond_9

    if-eqz v2, :cond_9

    if-nez v3, :cond_0

    goto/16 :goto_7

    :cond_0
    invoke-interface {v2}, Lcom/android/camera/module/f0;->G7()Ll7/l;

    move-result-object v4

    iget-object v4, v4, Ll7/l;->k:LSh/u;

    const/4 v7, 0x0

    if-nez v4, :cond_1

    move-object v4, v7

    goto :goto_0

    :cond_1
    iget-object v4, v4, LSh/u;->a:LSh/D;

    iget-object v4, v4, LSh/D;->i:LVh/e;

    :goto_0
    invoke-virtual {v0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v8

    check-cast v8, Lk6/a;

    iget-boolean v8, v8, Lk6/a;->m:Z

    const/4 v9, 0x1

    if-eqz v8, :cond_3

    const-string v8, "check width & height"

    new-array v11, v6, [Ljava/lang/Object;

    invoke-static {v5, v8, v11}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-interface {v2}, Lcom/android/camera/module/f0;->G7()Ll7/l;

    move-result-object v8

    iget-object v8, v8, Ll7/l;->k:LSh/u;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-static {v11, v12}, LE1/N3;->a(J)Ljava/lang/String;

    move-result-object v11

    iget-object v12, v8, LSh/u;->k:LSh/E;

    iput-object v11, v12, LSh/E;->j:Ljava/lang/String;

    iput-object v7, v12, LSh/E;->k:Ljava/lang/String;

    iput-object v7, v12, LSh/E;->n:Landroid/net/Uri;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    iget-object v14, v8, LSh/u;->a:LSh/D;

    iput-wide v12, v14, LSh/D;->g:J

    iget-object v12, v8, LSh/u;->k:LSh/E;

    iput-boolean v6, v12, LSh/E;->o:Z

    iget-object v13, v14, LSh/D;->i:LVh/e;

    iget-object v15, v8, LSh/u;->e:Lcom/xiaomi/camera/core/ExifData;

    invoke-virtual {v15, v13}, Lcom/xiaomi/camera/core/ExifData;->getExif(LVh/e;)Lvf/b;

    move-result-object v13

    invoke-virtual {v8}, LSh/u;->j()Landroid/util/Size;

    move-result-object v15

    invoke-virtual {v15}, Landroid/util/Size;->getWidth()I

    move-result v15

    invoke-virtual {v8}, LSh/u;->j()Landroid/util/Size;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Landroid/util/Size;->getHeight()I

    move-result v16

    sget-object v17, Ll7/e;->b:Ljava/lang/Long;

    invoke-virtual {v13}, Lvf/b;->t()I

    move-result v13

    iget v10, v14, LSh/D;->d:I

    add-int/2addr v10, v13

    rem-int/lit16 v10, v10, 0xb4

    if-nez v10, :cond_2

    move/from16 v10, v16

    goto :goto_1

    :cond_2
    move v10, v15

    move/from16 v15, v16

    :goto_1
    iput v15, v14, LSh/D;->a:I

    iput v10, v14, LSh/D;->b:I

    iput v6, v14, LSh/D;->c:I

    iput-object v11, v12, LSh/E;->j:Ljava/lang/String;

    iput-object v7, v12, LSh/E;->k:Ljava/lang/String;

    iput-object v7, v12, LSh/E;->n:Landroid/net/Uri;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    iput-wide v10, v14, LSh/D;->g:J

    iput-boolean v9, v12, LSh/E;->m:Z

    iget-object v10, v8, LSh/u;->b:LSh/a;

    iput-boolean v6, v10, LSh/a;->h:Z

    const/4 v11, -0x1

    iput v11, v10, LSh/a;->k:I

    new-instance v10, Ll7/o;

    invoke-direct {v10, v8}, Ll7/Q;-><init>(LSh/u;)V

    invoke-interface {v2}, Lcom/android/camera/module/f0;->G7()Ll7/l;

    move-result-object v11

    invoke-virtual {v11, v10}, Ll7/l;->r(Ll7/B;)V

    sget-object v10, Lio/reactivex/schedulers/a;->c:Lio/reactivex/v;

    new-instance v11, LH6/b;

    const/16 v12, 0xb

    invoke-direct {v11, v8, v12}, LH6/b;-><init>(Ljava/lang/Object;I)V

    invoke-static {v10, v11}, LL4/s;->i(Lio/reactivex/v;Ljava/lang/Runnable;)Lio/reactivex/disposables/c;

    :cond_3
    invoke-virtual {v0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v8

    check-cast v8, Lk6/a;

    iget-object v8, v8, Lk6/a;->l:Ljava/lang/String;

    if-nez v8, :cond_5

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v1

    check-cast v1, Lk6/a;

    iget-object v1, v1, Lk6/a;->k:Landroid/net/Uri;

    if-eqz v1, :cond_4

    :try_start_0
    invoke-static {}, Lcom/xiaomi/camera/basic/Global;->getApplication()Landroid/app/Application;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v0

    check-cast v0, Lk6/a;

    iget-object v0, v0, Lk6/a;->k:Landroid/net/Uri;

    invoke-virtual {v1, v0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v7

    invoke-static {v4, v7}, LFu/p;->p(LVh/e;Ljava/io/OutputStream;)V

    invoke-virtual {v7}, Ljava/io/OutputStream;->flush()V

    invoke-virtual {v7}, Ljava/io/OutputStream;->close()V

    const/4 v11, -0x1

    invoke-virtual {v3, v11}, Landroid/app/Activity;->setResult(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_2
    invoke-virtual {v3}, Landroid/app/Activity;->finish()V

    invoke-static {v7}, LMr/a0;->a(Ljava/io/Closeable;)V

    goto/16 :goto_5

    :catchall_0
    move-exception v0

    goto :goto_3

    :catch_0
    move-exception v0

    :try_start_1
    const-string v1, "Exception when doAttach: "

    invoke-static {v5, v1, v0}, Lcom/android/camera/log/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :goto_3
    invoke-virtual {v3}, Landroid/app/Activity;->finish()V

    invoke-static {v7}, LMr/a0;->a(Ljava/io/Closeable;)V

    throw v0

    :cond_4
    invoke-static {v4}, LMr/j;->f(LVh/e;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {v4}, Lvf/a;->d(LVh/e;)Lvf/b;

    move-result-object v1

    sget-object v4, Ll7/e;->b:Ljava/lang/Long;

    invoke-virtual {v1}, Lvf/b;->t()I

    move-result v1

    invoke-static {v1, v0}, LMr/j;->m(ILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v4, "inline-data"

    invoke-direct {v1, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v4, "data"

    invoke-virtual {v1, v4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object v0

    const/4 v11, -0x1

    invoke-virtual {v3, v11, v0}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    invoke-virtual {v3}, Landroid/app/Activity;->finish()V

    goto :goto_5

    :cond_5
    :try_start_2
    invoke-static {}, Lcom/xiaomi/camera/basic/Global;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5, v1}, Landroid/content/Context;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    invoke-static {}, Lcom/xiaomi/camera/basic/Global;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v8, v1, v6}, Landroid/content/Context;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object v1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    invoke-static {v4, v1}, LFu/p;->p(LVh/e;Ljava/io/OutputStream;)V

    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-static {v5}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v5

    check-cast v5, Lk6/a;

    iget-object v5, v5, Lk6/a;->l:Ljava/lang/String;

    const-string v6, "circle"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    const-string v5, "circleCrop"

    const-string/jumbo v6, "true"

    invoke-virtual {v4, v5, v6}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    invoke-virtual {v0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v5

    check-cast v5, Lk6/a;

    iget-object v5, v5, Lk6/a;->k:Landroid/net/Uri;

    if-eqz v5, :cond_7

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v0

    check-cast v0, Lk6/a;

    iget-object v0, v0, Lk6/a;->k:Landroid/net/Uri;

    const-string v5, "output"

    invoke-virtual {v4, v5, v0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    goto :goto_4

    :cond_7
    const-string v0, "return-data"

    invoke-virtual {v4, v0, v9}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    :goto_4
    new-instance v0, Landroid/content/Intent;

    const-string v5, "com.android.camera.action.CROP"

    invoke-direct {v0, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {v0, v4}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    const/16 v1, 0x3e8

    invoke-virtual {v3, v0, v1}, Ld/i;->startActivityForResult(Landroid/content/Intent;I)V

    :goto_5
    invoke-interface {v2}, Lcom/android/camera/module/f0;->G7()Ll7/l;

    move-result-object v0

    iget-object v0, v0, Ll7/l;->k:LSh/u;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, LSh/u;->t()V

    :cond_8
    return-void

    :catchall_1
    move-exception v0

    goto :goto_6

    :catchall_2
    move-exception v0

    move-object v7, v1

    goto :goto_6

    :catch_1
    move-object v7, v1

    :catch_2
    :try_start_5
    invoke-virtual {v3, v6}, Landroid/app/Activity;->setResult(I)V

    invoke-virtual {v3}, Landroid/app/Activity;->finish()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    invoke-static {v7}, LMr/a0;->a(Ljava/io/Closeable;)V

    return-void

    :goto_6
    invoke-static {v7}, LMr/a0;->a(Ljava/io/Closeable;)V

    throw v0

    :cond_9
    :goto_7
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "doAttach, isPaused: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v0}, Lk6/g;->s()Z

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", callback: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v6, [Ljava/lang/Object;

    invoke-static {v5, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public doLaterReleaseIfNeed()V
    .locals 6

    iget-object v0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    const-string v1, "Camera2Module"

    const/4 v2, 0x0

    if-nez v0, :cond_0

    const-string p0, "doLaterReleaseIfNeed: mActivity is null..."

    new-array v0, v2, [Ljava/lang/Object;

    invoke-static {v1, p0, v0}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_0
    iget-object v3, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v3}, Lk6/k;->T()Ll9/a;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ll9/a;->Z()Z

    move-result v4

    if-eqz v4, :cond_1

    iget-object v4, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v4, v4, Lw6/b;->e:Z

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Ll9/a;->x()I

    move-result v4

    if-lez v4, :cond_1

    goto :goto_2

    :cond_1
    iget-object v4, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    if-eqz v4, :cond_2

    const/16 v5, 0x32

    invoke-virtual {v4, v5}, Landroid/os/Handler;->removeMessages(I)V

    :cond_2
    invoke-interface {v0}, Lcom/android/camera/module/f0;->isActivityPaused()Z

    move-result v4

    if-eqz v4, :cond_5

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ll9/a;->Z()Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 v3, 0x1

    goto :goto_0

    :cond_3
    move v3, v2

    :goto_0
    if-eqz v3, :cond_4

    const-string v4, "doLaterRelease"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1, v4, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    :cond_4
    const-string v4, "doLaterRelease but session is closed"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1, v4, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_1
    invoke-interface {v0, p0, v3}, Lcom/android/camera/module/f0;->hi(Lcom/android/camera/module/e0;Z)V

    return-void

    :cond_5
    invoke-virtual {p0}, Lcom/android/camera/module/y;->isDeparted()Z

    move-result v0

    if-eqz v0, :cond_6

    const-string p0, "doLaterReleaseIfNeed: isDeparted..."

    new-array v0, v2, [Ljava/lang/Object;

    invoke-static {v1, p0, v0}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_6
    iget-object v0, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->doLaterReleaseCheckTexture()V

    :cond_7
    :goto_2
    return-void
.end method

.method public enablePreviewAsThumbnail()Z
    .locals 5
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    iget-object v0, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v0}, Lk6/g;->b()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    goto/16 :goto_1

    :cond_0
    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v0, v0, Lw6/b;->e:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    goto/16 :goto_0

    :cond_1
    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mSupportAnchorFrame:Z

    if-eqz v0, :cond_2

    goto/16 :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    invoke-virtual {v0}, LPe/c;->u2()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v3

    invoke-static {v3}, Lx7/j;->M(I)Z

    move-result v3

    if-nez v3, :cond_3

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v3

    iget v4, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4}, Lcom/android/camera/data/data/I;->B(I)Z

    move-result v4

    invoke-virtual {v3, v2, v4}, Lcom/xiaomi/camera/effect/EffectController;->Q(ZZ)Z

    move-result v3

    if-eqz v3, :cond_3

    sget-boolean v3, LPe/d;->l:Z

    if-nez v3, :cond_3

    goto/16 :goto_1

    :cond_3
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v3

    invoke-static {v3}, Lcom/android/camera/data/data/r;->U(I)Z

    move-result v3

    if-eqz v3, :cond_4

    goto/16 :goto_0

    :cond_4
    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v3

    const-string v4, "pref_camera_portrait_mode_key"

    invoke-virtual {v3, v4, v1}, LXh/a;->h(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_5

    goto :goto_0

    :cond_5
    iget v3, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v4, 0xad

    if-eq v3, v4, :cond_c

    invoke-static {}, Lcom/android/camera/data/data/I;->W()Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_1

    :cond_6
    invoke-static {}, Lcom/android/camera/data/data/I;->k0()Z

    move-result v3

    if-eqz v3, :cond_7

    goto :goto_1

    :cond_7
    invoke-virtual {v0}, LPe/c;->r1()Z

    move-result v3

    if-eqz v3, :cond_8

    goto :goto_1

    :cond_8
    iget v3, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v4, 0xab

    iget-object v0, v0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    if-ne v3, v4, :cond_9

    iget-object v3, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v3}, Lk6/k;->b0()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return v1

    :cond_9
    iget-object v3, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v3}, Lk6/k;->K0()Ll9/h0;

    move-result-object v3

    iget p0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v4, 0xa3

    if-ne p0, v4, :cond_a

    iget-object p0, v3, Ll9/h0;->a:Ll9/i0;

    iget-object p0, p0, Ll9/i0;->Q0:Ldv/c;

    invoke-virtual {p0}, Ldv/c;->a()Z

    move-result p0

    if-eqz p0, :cond_a

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of p0, v0, L씨씤씦앥씦씢앥씯씮씽씢씨씮앥씹씮씯씦씢앥씈씤씦씦씤씥씟씪씩씧씮씿;

    return p0

    :cond_a
    iget-object p0, v3, Ll9/h0;->a:Ll9/i0;

    iget-object p0, p0, Ll9/i0;->Q0:Ldv/c;

    invoke-virtual {p0}, Ldv/c;->a()Z

    move-result p0

    if-nez p0, :cond_c

    iget-object p0, v3, Ll9/h0;->a:Ll9/i0;

    iget-boolean v0, p0, Ll9/i0;->f1:Z

    if-nez v0, :cond_b

    iget-boolean v0, p0, Ll9/i0;->h1:Z

    if-nez v0, :cond_b

    iget-boolean p0, p0, Ll9/i0;->W0:Z

    if-eqz p0, :cond_c

    :cond_b
    :goto_0
    return v2

    :cond_c
    :goto_1
    return v1
.end method

.method public bridge synthetic fillImage2Module(LVh/e;JII)V
    .locals 0

    return-void
.end method

.method public genCameraAction()Lm6/e;
    .locals 1

    new-instance v0, Lm6/e;

    invoke-direct {v0, p0}, Lm6/e;-><init>(Lcom/android/camera/module/Camera2Module;)V

    return-object v0
.end method

.method public generatePhotoTitle()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v0

    invoke-static {v0}, Lx7/j;->M(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {p0}, LR6/l1;->q8()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-super {p0}, Lcom/xiaomi/camera/module/PhotoBase;->generatePhotoTitle()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getAiSceneEnabled()Z
    .locals 2

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mAiSceneMgr:Lm6/a;

    iget v1, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v1}, Lcom/android/camera/data/data/k;->i(I)Z

    move-result v1

    iput-boolean v1, v0, Lm6/a;->c:Z

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mAiSceneMgr:Lm6/a;

    iget-boolean p0, p0, Lm6/a;->c:Z

    return p0
.end method

.method public getAiSceneManager()Lm6/a;
    .locals 0

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mAiSceneMgr:Lm6/a;

    return-object p0
.end method

.method public getApertureManager()LU1/f;
    .locals 1

    iget-object v0, p0, Lcom/android/camera/module/y;->mApertureManager:LU1/f;

    if-nez v0, :cond_0

    new-instance v0, Lcom/android/camera/module/Z;

    invoke-direct {v0, p0}, LU1/c;-><init>(Lcom/android/camera/module/y;)V

    iput-object v0, p0, Lcom/android/camera/module/y;->mApertureManager:LU1/f;

    :cond_0
    iget-object p0, p0, Lcom/android/camera/module/y;->mApertureManager:LU1/f;

    return-object p0
.end method

.method public getCaptureButtonStatus()Lrh/a;
    .locals 0

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mCaptureButtonStatus:Lrh/a;

    return-object p0
.end method

.method public getCaptureStartTime()J
    .locals 2
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportAutoHibernation"
        type = 0x0
    .end annotation

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->getImageModuleState()Lm6/g;

    move-result-object p0

    iget-wide v0, p0, Lm6/g;->A:J

    return-wide v0
.end method

.method public getComponentManuallyStyleValue(Lr2/e1;)I
    .locals 3

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v0

    const-class v1, Lr2/f1;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/f1;

    iget v1, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    iget-object v0, v0, Lr2/f1;->a:Landroid/util/SparseBooleanArray;

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v0

    :goto_0
    if-eqz v0, :cond_1

    return v2

    :cond_1
    iget p0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {p1, p0}, Lcom/android/camera/data/data/c;->getComponentValue(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public getDebugInfo()Ljava/lang/String;
    .locals 8
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v1

    iget-object v2, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->c()Ll9/h;

    move-result-object v2

    const/4 v3, 0x0

    const-string v4, " "

    if-eqz v2, :cond_1

    iget-object v2, v2, Ll9/h;->d:Landroid/hardware/camera2/CameraCharacteristics;

    if-eqz v2, :cond_1

    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_AVAILABLE_FOCAL_LENGTHS:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v2, v5}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [F

    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_AVAILABLE_APERTURES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v2, v6}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    if-eqz v5, :cond_0

    array-length v6, v5

    if-lez v6, :cond_0

    const-string v6, "lensFocal:"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v5, v5, v3

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    if-eqz v2, :cond_1

    array-length v5, v2

    if-lez v5, :cond_1

    const-string v5, "lensApertues:"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    const/16 v2, 0xa7

    if-ne v1, v2, :cond_2

    const-string/jumbo v1, "sceneProfession:true"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    const-string/jumbo v1, "zoomMultiple:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getZoomManager()Lh9/a;

    move-result-object v1

    invoke-interface {v1}, Lh9/a;->g1()F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->T()Ll9/a;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ll9/a;->t()Ll9/i0;

    move-result-object v1

    if-eqz v1, :cond_4

    iget-object v1, v1, Ll9/i0;->c:[Landroid/hardware/camera2/params/MeteringRectangle;

    if-eqz v1, :cond_4

    array-length v2, v1

    if-lez v2, :cond_4

    aget-object v1, v1, v3

    if-nez v1, :cond_3

    const-string v1, "0"

    goto :goto_0

    :cond_3
    invoke-virtual {v1}, Landroid/hardware/camera2/params/MeteringRectangle;->getX()I

    move-result v2

    invoke-virtual {v1}, Landroid/hardware/camera2/params/MeteringRectangle;->getY()I

    move-result v3

    invoke-virtual {v1}, Landroid/hardware/camera2/params/MeteringRectangle;->getWidth()I

    move-result v5

    add-int/2addr v5, v2

    invoke-virtual {v1}, Landroid/hardware/camera2/params/MeteringRectangle;->getHeight()I

    move-result v1

    add-int/2addr v1, v3

    const-string v6, "["

    const-string v7, ","

    invoke-static {v2, v3, v6, v7, v7}, LO1/b;->c(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "]"

    invoke-static {v2, v5, v7, v1, v3}, LFu/c2;->i(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    const-string v2, "afRoi:"

    invoke-static {v0, v2, v1, v4}, LK/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    invoke-static {}, LR6/v0;->a()Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lcom/android/camera/module/m;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3}, Lcom/android/camera/module/m;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/graphics/RectF;

    invoke-static {v1}, LYf/c;->b([Landroid/graphics/RectF;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "faceRoi:"

    invoke-static {v0, v2, v1, v4}, LK/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    const-string v1, "filterId:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/android/camera/data/data/k;->Q()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " AIScene:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mAiSceneMgr:Lm6/a;

    iget p0, p0, Lm6/a;->b:I

    invoke-static {v0, v4, p0}, LI2/i;->f(Ljava/lang/StringBuilder;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDismissPureBlurDelayTime()J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getEncodingQuality()LE1/F3;
    .locals 3

    invoke-super {p0}, Lcom/xiaomi/camera/module/PhotoBase;->getEncodingQuality()LE1/F3;

    move-result-object v0

    sget-object v1, LE1/F3;->c:LE1/F3;

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget-boolean p0, p0, Lm6/t;->d:Z

    if-eqz p0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    const/4 v2, 0x1

    if-le p0, v2, :cond_0

    return-object v1

    :cond_0
    return-object v0
.end method

.method public getExposureModeManager()LU1/g;
    .locals 1

    iget-object v0, p0, Lcom/android/camera/module/y;->mExposureModeManager:LU1/g;

    if-nez v0, :cond_0

    new-instance v0, Lcom/android/camera/module/a0;

    invoke-direct {v0, p0}, LU1/d;-><init>(Lcom/android/camera/module/y;)V

    iput-object v0, p0, Lcom/android/camera/module/y;->mExposureModeManager:LU1/g;

    :cond_0
    iget-object p0, p0, Lcom/android/camera/module/y;->mExposureModeManager:LU1/g;

    return-object p0
.end method

.method public getFixTime()I
    .locals 0

    iget p0, p0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    return p0
.end method

.method public getFixTimeBackCamera()J
    .locals 2
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getFixTimeForBackSAT(Ll9/h;)J
    .locals 7
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "!isSupportMIVI2"
        type = 0x0
    .end annotation

    invoke-virtual {p0}, Lcom/android/camera/module/y;->isIn3OrMoreSatMode()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->U()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    :cond_0
    iget-object v0, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {v0}, LE1/h4;->a()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p1}, Ll9/i;->b0(Ll9/h;)J

    move-result-wide p0

    return-wide p0

    :cond_1
    iget-object v0, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {v0}, LE1/h4;->b()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p1}, Ll9/i;->d0(Ll9/h;)J

    move-result-wide p0

    return-wide p0

    :cond_2
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    new-instance v0, LH3/m;

    const/4 v3, 0x2

    invoke-direct {v0, v3}, LH3/m;-><init>(I)V

    invoke-virtual {p0, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    new-instance v0, LH4/M;

    const/4 v3, 0x2

    invoke-direct {v0, v3}, LH4/M;-><init>(I)V

    invoke-virtual {p0, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-static {p1}, Ll9/i;->e0(Ll9/h;)J

    move-result-wide p0

    return-wide p0

    :cond_3
    invoke-static {p1}, Ll9/i;->j(Ll9/h;)I

    move-result p0

    invoke-static {p0}, Lv6/f;->f0(I)Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-virtual {p1}, Ll9/h;->Q()J

    move-result-wide v3

    const-wide v5, 0xf00000000000L

    and-long/2addr v3, v5

    cmp-long p0, v3, v1

    if-eqz p0, :cond_a

    invoke-virtual {p1}, Ll9/h;->Q()J

    move-result-wide v0

    and-long/2addr v0, v5

    const/16 p0, 0x2c

    shr-long/2addr v0, p0

    invoke-virtual {p1}, Ll9/h;->P()I

    move-result p0

    :goto_0
    int-to-long p0, p0

    mul-long/2addr v0, p0

    return-wide v0

    :cond_4
    invoke-static {p1}, Ll9/i;->j(Ll9/h;)I

    move-result p0

    invoke-static {p0}, Lv6/f;->c0(I)Z

    move-result p0

    if-eqz p0, :cond_a

    invoke-virtual {p1}, Ll9/h;->Q()J

    move-result-wide v3

    const-wide/high16 v5, 0xf000000000000L

    and-long/2addr v3, v5

    cmp-long p0, v3, v1

    if-eqz p0, :cond_a

    invoke-virtual {p1}, Ll9/h;->Q()J

    move-result-wide v0

    and-long/2addr v0, v5

    const/16 p0, 0x30

    shr-long/2addr v0, p0

    invoke-virtual {p1}, Ll9/h;->P()I

    move-result p0

    goto :goto_0

    :cond_5
    :goto_1
    iget-object v0, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {v0}, LE1/h4;->b()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {p1}, Ll9/i;->d0(Ll9/h;)J

    move-result-wide p0

    return-wide p0

    :cond_6
    iget-object v0, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {v0}, LE1/h4;->a()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-static {p1}, Ll9/i;->b0(Ll9/h;)J

    move-result-wide p0

    return-wide p0

    :cond_7
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    new-instance v3, LH3/m;

    const/4 v4, 0x2

    invoke-direct {v3, v4}, LH3/m;-><init>(I)V

    invoke-virtual {v0, v3}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    new-instance v3, LH4/M;

    const/4 v4, 0x2

    invoke-direct {v3, v4}, LH4/M;-><init>(I)V

    invoke-virtual {v0, v3}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v3}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-static {p1}, Ll9/i;->e0(Ll9/h;)J

    move-result-wide p0

    return-wide p0

    :cond_8
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    if-eqz v0, :cond_9

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    iget-object p0, p0, Ll9/h0;->a:Ll9/i0;

    iget-boolean p0, p0, Ll9/i0;->x1:Z

    if-eqz p0, :cond_9

    invoke-virtual {p1}, Ll9/h;->Q()J

    move-result-wide v3

    const-wide/32 v5, 0xf00000

    and-long/2addr v3, v5

    cmp-long p0, v3, v1

    if-eqz p0, :cond_a

    invoke-virtual {p1}, Ll9/h;->Q()J

    move-result-wide v0

    and-long/2addr v0, v5

    const/16 p0, 0x14

    shr-long/2addr v0, p0

    invoke-virtual {p1}, Ll9/h;->P()I

    move-result p0

    goto/16 :goto_0

    :cond_9
    invoke-virtual {p1}, Ll9/h;->Q()J

    move-result-wide v3

    const-wide/16 v5, 0xf00

    and-long/2addr v3, v5

    cmp-long p0, v3, v1

    if-eqz p0, :cond_a

    invoke-virtual {p1}, Ll9/h;->Q()J

    move-result-wide v0

    and-long/2addr v0, v5

    const/16 p0, 0x8

    shr-long/2addr v0, p0

    invoke-virtual {p1}, Ll9/h;->P()I

    move-result p0

    goto/16 :goto_0

    :cond_a
    return-wide v1
.end method

.method public getFixTimeFrontCamera()J
    .locals 2
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getGraphDescriptorBean()Lcom/xiaomi/engine/GraphDescriptorBean;
    .locals 3
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "!isSupportMIVI2"
        type = 0x0
    .end annotation

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->getActualCameraId()I

    move-result p0

    invoke-static {p0}, LQg/c;->a(I)I

    move-result p0

    if-nez p0, :cond_0

    const/16 p0, 0x201

    :cond_0
    new-instance v0, Lcom/xiaomi/engine/GraphDescriptorBean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2, p0}, Lcom/xiaomi/engine/GraphDescriptorBean;-><init>(IIZI)V

    return-object v0
.end method

.method public getHdrColorReproduction()Lm6/d;
    .locals 0

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mHdrColorReproduction:Lm6/d;

    return-object p0
.end method

.method public getImageCameraMgr()Lm6/f;
    .locals 0

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    check-cast p0, Lm6/f;

    return-object p0
.end method

.method public getIsCaptureDownScene()Z
    .locals 0

    iget-boolean p0, p0, Lcom/android/camera/module/Camera2Module;->mIsCaptureDownScene:Z

    return p0
.end method

.method public getJpegRotation()I
    .locals 2

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->n0()I

    move-result v0

    iget-object p0, p0, Lcom/android/camera/module/y;->mAppStateMgr:Lk6/b;

    check-cast p0, Lk6/a;

    iget p0, p0, Lk6/a;->c:I

    const/16 v1, 0x5a

    invoke-static {v0, p0, v1}, LPh/l;->h(III)I

    move-result p0

    return p0
.end method

.method public getLivephotoEisSurface()Landroid/view/Surface;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getMateDataParserLock()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mMateDataParserLock:Ljava/lang/Object;

    return-object p0
.end method

.method public getMixedQuickShotSupportOfBackCamera()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getMixedQuickShotSupportOfFrontCamera()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getModuleDeviceParam()Ly3/y;
    .locals 6

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isParallelSessionEnable()Z

    move-result v0

    iget v1, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    iget-object v2, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->n0()I

    move-result v2

    iget-object v3, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v3}, Lk6/k;->getActualCameraId()I

    move-result v3

    iget-object v4, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v4}, Lk6/k;->c()Ll9/h;

    move-result-object v4

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object p0

    check-cast p0, Lk6/a;

    iget-boolean p0, p0, Lk6/a;->i:Z

    if-nez v0, :cond_1

    invoke-static {}, LPe/c;->l0()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    new-instance v5, Ly3/f;

    invoke-direct {v5}, Ly3/f;-><init>()V

    iput-boolean v0, v5, Ly3/f;->f:Z

    iput v2, v5, Ly3/y;->b:I

    iput-boolean p0, v5, Ly3/f;->e:Z

    iput-object v4, v5, Ly3/y;->d:Ll9/h;

    iput v3, v5, Ly3/y;->c:I

    iput v1, v5, Ly3/y;->a:I

    return-object v5
.end method

.method public getMutexCallback()LE1/h4$a;
    .locals 1

    new-instance v0, Lcom/android/camera/module/Camera2Module$c;

    invoke-direct {v0, p0}, Lcom/android/camera/module/Camera2Module$c;-><init>(Lcom/android/camera/module/Camera2Module;)V

    return-object v0
.end method

.method public getNightManager()Lm6/x;
    .locals 0

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mNightManager:Lm6/x;

    return-object p0
.end method

.method public getPictureFormatSuitableForShot(I)I
    .locals 1

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v0

    invoke-static {v0}, Lcom/android/camera/data/data/r;->U(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, LMr/K;->c(I)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Object;

    const-string p1, "Camera2Module"

    const-string v0, "getPictureFormatSuitableForShot, live photo is on"

    invoke-static {p1, v0, p0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/16 p0, 0x100

    return p0

    :cond_0
    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget p0, p0, Lm6/m;->D:I

    return p0
.end method

.method public getPictureInfo(Z)Lrh/f;
    .locals 10

    const-string v0, "PictureInfo"

    new-instance v1, Lrh/f;

    invoke-direct {v1}, Lrh/f;-><init>()V

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getImageCameraMgr()Lm6/f;

    move-result-object v2

    iget v2, v2, Lk6/e;->M:I

    invoke-static {}, Lv6/f;->R()Lv6/f;

    move-result-object v3

    invoke-virtual {v3}, Lv6/f;->x()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v2, v3, :cond_0

    sget-object v2, LPe/c$b;->a:LPe/c;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LPe/c;->X()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, LK2/k;->b()Z

    move-result v2

    if-eqz v2, :cond_0

    move v2, v5

    goto :goto_0

    :cond_0
    move v2, v4

    :goto_0
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isFrontMirror()Z

    move-result v3

    if-eq v2, v3, :cond_1

    move v2, v5

    goto :goto_1

    :cond_1
    move v2, v4

    :goto_1
    invoke-virtual {v1, v2}, Lrh/f;->c(Z)V

    iget-object v2, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->b0()Z

    move-result v2

    invoke-virtual {v1, v2}, Lrh/f;->h(Z)V

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getImageCameraMgr()Lm6/f;

    move-result-object v2

    invoke-virtual {v2}, Lm6/f;->h1()Z

    move-result v2

    iput-boolean v2, v1, Lrh/f;->f:Z

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v2

    const-class v3, Lr2/C;

    invoke-virtual {v2, v3}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lr2/C;

    iget v3, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {v2, v3}, Lr2/C;->getComponentValue(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lrh/f;->d(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/camera/module/y;->mOperatingMode:I

    invoke-virtual {v1, v2}, Lrh/f;->g(I)V

    iget v2, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    iput v2, v1, Lrh/f;->A:I

    invoke-virtual {v1, p1}, Lrh/f;->e(Z)V

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {}, LG6/b;->c()Z

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "_17"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lrh/f;->E:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/camera/module/Camera2Module;->mAiSceneMgr:Lm6/a;

    iget-boolean v3, v2, Lm6/a;->c:Z

    iput-boolean v3, v1, Lrh/f;->e:Z

    iget v2, v2, Lm6/a;->b:I

    iput v2, v1, Lrh/f;->d:I

    :try_start_0
    iget-object v3, v1, Lrh/f;->b:Lorg/json/JSONObject;

    const-string v6, "AIScene"

    invoke-virtual {v3, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v2

    const-string/jumbo v3, "setAIScene JSONException occurs "

    invoke-static {v0, v3, v2}, Lcom/android/camera/log/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_2
    iget v2, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v3, 0xa7

    if-ne v2, v3, :cond_2

    iput-boolean v5, v1, Lrh/f;->l:Z

    :cond_2
    iget-object v2, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget-boolean v2, v2, Lm6/t;->d:Z

    iput-boolean v2, v1, Lrh/f;->k:Z

    invoke-static {}, Lcom/android/camera/data/data/k;->Q()I

    move-result v2

    invoke-virtual {v1, v2}, Lrh/f;->b(I)V

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/xiaomi/camera/effect/EffectController;->m()I

    move-result v3

    invoke-static {}, Lcom/xiaomi/camera/basic/Global;->getApplication()Landroid/app/Application;

    move-result-object v6

    invoke-virtual {v2, v6, v3}, Lcom/xiaomi/camera/effect/EffectController;->r(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lrh/f;->i:Ljava/lang/String;

    invoke-static {}, Lcom/android/camera/data/data/I;->d()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/android/camera/data/data/I;->j0()Z

    move-result v3

    if-nez v3, :cond_3

    const-string v2, "1000"

    :cond_3
    sget-object v3, Li2/a;->a:Li2/b;

    invoke-interface {v3}, Li2/b;->b()Lj2/h;

    move-result-object v3

    invoke-static {}, Lcom/xiaomi/camera/basic/Global;->getApplication()Landroid/app/Application;

    move-result-object v6

    invoke-interface {v3, v6, v2}, Lj2/h;->b(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lrh/f;->j:Ljava/lang/String;

    iget v2, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v2}, Lcom/android/camera/data/data/r;->h(I)Ljava/lang/String;

    iget-object v2, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->b0()Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v2, "front"

    iput-object v2, v1, Lrh/f;->t:Ljava/lang/String;

    goto/16 :goto_3

    :cond_4
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getActualCameraId()I

    move-result v2

    invoke-static {}, Lv6/f;->R()Lv6/f;

    move-result-object v3

    invoke-virtual {v3}, Lv6/f;->j()I

    move-result v3

    if-ne v2, v3, :cond_5

    const-string v3, "_RearUltra"

    invoke-static {v2, v3}, LE1/J;->d(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lrh/f;->t:Ljava/lang/String;

    goto :goto_3

    :cond_5
    invoke-static {}, Lv6/f;->R()Lv6/f;

    move-result-object v3

    invoke-virtual {v3}, Lv6/f;->n()I

    move-result v3

    if-ne v2, v3, :cond_6

    sget-object v3, LPe/c$b;->a:LPe/c;

    iget-object v3, v3, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v3}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->V4()Z

    move-result v3

    if-eqz v3, :cond_6

    const-string v3, "_RearMacro"

    invoke-static {v2, v3}, LE1/J;->d(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lrh/f;->t:Ljava/lang/String;

    goto :goto_3

    :cond_6
    invoke-static {}, Lv6/f;->R()Lv6/f;

    move-result-object v3

    invoke-virtual {v3}, Lv6/f;->q()I

    move-result v3

    if-ne v2, v3, :cond_7

    const-string v3, "_RearTele"

    invoke-static {v2, v3}, LE1/J;->d(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lrh/f;->t:Ljava/lang/String;

    goto :goto_3

    :cond_7
    invoke-static {}, Lv6/f;->R()Lv6/f;

    move-result-object v3

    invoke-virtual {v3}, Lv6/f;->K()I

    move-result v3

    if-ne v2, v3, :cond_8

    const-string v3, "_RearTele4x"

    invoke-static {v2, v3}, LE1/J;->d(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lrh/f;->t:Ljava/lang/String;

    goto :goto_3

    :cond_8
    invoke-static {}, Lv6/f;->R()Lv6/f;

    move-result-object v3

    invoke-virtual {v3}, Lv6/f;->e()I

    move-result v3

    if-ne v2, v3, :cond_9

    const-string v3, "_RearWide"

    invoke-static {v2, v3}, LE1/J;->d(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lrh/f;->t:Ljava/lang/String;

    goto :goto_3

    :cond_9
    invoke-static {}, Lv6/f;->R()Lv6/f;

    move-result-object v3

    invoke-virtual {v3}, Lv6/f;->u()I

    move-result v3

    if-ne v2, v3, :cond_a

    const-string v3, "_rear"

    invoke-static {v2, v3}, LE1/J;->d(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lrh/f;->t:Ljava/lang/String;

    :cond_a
    :goto_3
    iget-object v2, p0, Lcom/android/camera/module/Camera2Module;->mFocalLengths:[F

    if-eqz v2, :cond_b

    array-length v3, v2

    if-lez v3, :cond_b

    aget v2, v2, v4

    iput v2, v1, Lrh/f;->u:F

    :cond_b
    iget-object v2, p0, Lcom/android/camera/module/Camera2Module;->mNightManager:Lm6/x;

    iget-object v2, v2, Lm6/x;->h:Lja/u$a;

    if-eqz v2, :cond_d

    iget-object v3, v2, Lja/u$a;->h:Ljava/lang/String;

    if-eqz v3, :cond_c

    iput-object v3, v1, Lrh/f;->O:Ljava/lang/String;

    goto :goto_5

    :cond_c
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    :try_start_1
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "luxIndex"

    iget v8, v2, Lja/u$a;->a:F

    float-to-double v8, v8

    invoke-virtual {v6, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v7, "light"

    iget v8, v2, Lja/u$a;->b:F

    float-to-double v8, v8

    invoke-virtual {v6, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v7, "darkRatio"

    iget v8, v2, Lja/u$a;->c:F

    float-to-double v8, v8

    invoke-virtual {v6, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v7, "middleRatio"

    iget v8, v2, Lja/u$a;->d:F

    float-to-double v8, v8

    invoke-virtual {v6, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v7, "brightRatio"

    iget v8, v2, Lja/u$a;->e:F

    float-to-double v8, v8

    invoke-virtual {v6, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v7, "result"

    iget v2, v2, Lja/u$a;->f:F

    float-to-double v8, v2

    invoke-virtual {v6, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string/jumbo v2, "superNightExif"

    invoke-virtual {v3, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_4

    :catch_1
    move-exception v2

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "XpCommentBytes SuperNightExifException: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2, v6}, LE1/g0;->e(Ljava/lang/Exception;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v2

    new-array v6, v4, [Ljava/lang/Object;

    const-string v7, "MarshalQueryableSuperNightExif"

    invoke-static {v7, v2, v6}, Lcom/android/camera/log/Log;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_4
    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_d

    iput-object v2, v1, Lrh/f;->N:Ljava/lang/String;

    :cond_d
    :goto_5
    iget-object v2, p0, Lcom/android/camera/module/Camera2Module;->mApertures:[F

    if-eqz v2, :cond_e

    array-length v3, v2

    if-lez v3, :cond_e

    aget v2, v2, v4

    iput v2, v1, Lrh/f;->v:F

    :cond_e
    iget-object v2, p0, Lcom/android/camera/module/Camera2Module;->mDebugFaceInfos:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_f

    iget-object v2, p0, Lcom/android/camera/module/Camera2Module;->mDebugFaceInfos:Ljava/lang/String;

    iput-object v2, v1, Lrh/f;->s:Ljava/lang/String;

    :cond_f
    iget-object v2, p0, Lcom/android/camera/module/Camera2Module;->mAiCompositionInfo:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_10

    iget-object v2, p0, Lcom/android/camera/module/Camera2Module;->mAiCompositionInfo:Ljava/lang/String;

    iput-object v2, v1, Lrh/f;->B:Ljava/lang/String;

    :cond_10
    iget v2, p0, Lcom/android/camera/module/y;->mOperatingMode:I

    iput v2, v1, Lrh/f;->P:I

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getZoomManager()Lh9/a;

    move-result-object v2

    invoke-interface {v2}, Lh9/a;->g1()F

    move-result v2

    iput v2, v1, Lrh/f;->n:F

    :try_start_2
    iget-object v3, v1, Lrh/f;->b:Lorg/json/JSONObject;

    const-string/jumbo v6, "zoomMultiple"

    float-to-double v7, v2

    invoke-virtual {v3, v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_6

    :catch_2
    move-exception v2

    const-string/jumbo v3, "setZoomMulti JSONException occurs "

    invoke-static {v0, v3, v2}, Lcom/android/camera/log/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_6
    iget-object v2, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->T()Ll9/a;

    move-result-object v2

    if-eqz v2, :cond_13

    invoke-virtual {v2}, Ll9/a;->t()Ll9/i0;

    move-result-object v3

    if-eqz v3, :cond_12

    iget-wide v6, v3, Ll9/i0;->o0:J

    iput-wide v6, v1, Lrh/f;->W:J

    iget v6, v3, Ll9/i0;->i0:I

    iput v6, v1, Lrh/f;->m:I

    iget-object v3, v3, Ll9/i0;->c:[Landroid/hardware/camera2/params/MeteringRectangle;

    if-eqz v3, :cond_12

    array-length v6, v3

    if-lez v6, :cond_12

    aget-object v3, v3, v4

    if-nez v3, :cond_11

    const-string v3, "0"

    iput-object v3, v1, Lrh/f;->o:Ljava/lang/String;

    goto :goto_7

    :cond_11
    iput-object v3, v1, Lrh/f;->r:Landroid/hardware/camera2/params/MeteringRectangle;

    invoke-virtual {v3}, Landroid/hardware/camera2/params/MeteringRectangle;->getX()I

    move-result v4

    iput v4, v1, Lrh/f;->p:I

    invoke-virtual {v3}, Landroid/hardware/camera2/params/MeteringRectangle;->getY()I

    move-result v3

    iput v3, v1, Lrh/f;->q:I

    :cond_12
    :goto_7
    invoke-virtual {v2}, Ll9/a;->K()Ll9/B1;

    move-result-object v2

    if-eqz v2, :cond_13

    invoke-virtual {v2}, Ll9/B1;->b()Ll9/B1$a;

    move-result-object v3

    if-eqz v3, :cond_13

    invoke-virtual {v2}, Ll9/B1;->b()Ll9/B1$a;

    move-result-object v3

    iget-object v3, v3, Ll9/B1$a;->M:Ljava/lang/String;

    iput-object v3, v1, Lrh/f;->y:Ljava/lang/String;

    invoke-virtual {v2}, Ll9/B1;->b()Ll9/B1$a;

    move-result-object v2

    iget-wide v2, v2, Ll9/B1$a;->N:J

    iput-wide v2, v1, Lrh/f;->z:J

    :cond_13
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v2

    invoke-interface {v2}, Lk6/g;->z()Lx4/p;

    move-result-object v2

    if-eqz v2, :cond_14

    const-string v2, "i:0"

    invoke-static {}, Lcom/android/camera/data/data/k;->w()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_14

    iget-object v2, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->c()Ll9/h;

    move-result-object v2

    if-eqz v2, :cond_14

    invoke-virtual {v2}, Ll9/h;->m()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_14

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v2

    invoke-interface {v2}, Lk6/g;->z()Lx4/p;

    move-result-object v2

    iget-object v2, v2, Lx4/p;->a:Ljava/lang/String;

    :try_start_3
    iget-object v3, v1, Lrh/f;->b:Lorg/json/JSONObject;

    const-string v4, "BeautyLevel"

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_8

    :catch_3
    move-exception v2

    const-string/jumbo v3, "setBeautyLevel JSONException occurs "

    invoke-static {v0, v3, v2}, Lcom/android/camera/log/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_14
    :goto_8
    iget v2, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v3, 0xad

    if-ne v2, v3, :cond_15

    :try_start_4
    iget-object v2, v1, Lrh/f;->b:Lorg/json/JSONObject;

    const-string v3, "NightScene"

    invoke-virtual {v2, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_9

    :catch_4
    move-exception v2

    const-string/jumbo v3, "setNightScene JSONException occurs "

    invoke-static {v0, v3, v2}, Lcom/android/camera/log/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_15
    :goto_9
    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->getImageModuleState()Lm6/g;

    move-result-object v0

    iget-wide v2, v0, Lm6/g;->C:J

    iput-wide v2, v1, Lrh/f;->R:J

    invoke-static {}, LR6/s;->a()Ljava/util/Optional;

    move-result-object v0

    new-instance v2, LI4/r;

    const/16 v3, 0xa

    invoke-direct {v2, v1, v3}, LI4/r;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    invoke-virtual {v1}, Lrh/f;->a()V

    if-nez p1, :cond_16

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->getImageModuleState()Lm6/g;

    move-result-object p0

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lm6/g;->D:Ljava/lang/ref/WeakReference;

    :cond_16
    return-object v1
.end method

.method public getRawCallbackType()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getReprocessDataSize()I
    .locals 2

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p0, LMp/g$c;->a:LMp/g;

    invoke-virtual {p0}, LMp/g;->a()LMp/g$b;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    new-instance v0, LH4/q;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, LH4/q;-><init>(I)V

    invoke-virtual {p0, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public bridge synthetic getSnapCondition()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getSuperNightCbImpl()Lm6/K;
    .locals 1

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mSuperNightCbImageImpl:Lm6/K;

    if-nez v0, :cond_0

    new-instance v0, Lm6/K;

    invoke-direct {v0, p0}, Lm6/K;-><init>(Lcom/android/camera/module/Camera2Module;)V

    iput-object v0, p0, Lcom/android/camera/module/Camera2Module;->mSuperNightCbImageImpl:Lm6/K;

    :cond_0
    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mSuperNightCbImageImpl:Lm6/K;

    return-object p0
.end method

.method public getTagSupportModeBackCamera()Z
    .locals 0
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportEnableHighQualityQuickShotByTag"
        type = 0x2
    .end annotation

    const/4 p0, 0x0

    return p0
.end method

.method public getTagSupportModeFrontCamera()Z
    .locals 0
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportEnableHighQualityQuickShotByTag"
        type = 0x2
    .end annotation

    const/4 p0, 0x0

    return p0
.end method

.method public getWatermarkItem()LM1/o;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getZoomManager()Lh9/a;
    .locals 1

    iget-object v0, p0, Lcom/android/camera/module/y;->mZoomManager:Lh9/a;

    if-nez v0, :cond_0

    new-instance v0, Lj9/s;

    invoke-direct {v0, p0}, Lj9/s;-><init>(Lcom/android/camera/module/y;)V

    iput-object v0, p0, Lcom/android/camera/module/y;->mZoomManager:Lh9/a;

    :cond_0
    iget-object p0, p0, Lcom/android/camera/module/y;->mZoomManager:Lh9/a;

    return-object p0
.end method

.method public handleCoverViewForNormalCapture()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public handleMessage(ILandroid/os/Message;)Z
    .locals 9

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x3

    const-string v3, "Camera2Module"

    if-eq p1, v2, :cond_b

    const-wide/16 v4, 0x1388

    const/4 v6, 0x4

    if-eq p1, v6, :cond_9

    const/16 v6, 0x9

    if-eq p1, v6, :cond_a

    const/16 v6, 0xa

    if-eq p1, v6, :cond_8

    sget-object v6, LR5/u;->m:LR5/u$b;

    const/16 v7, 0x6e

    const/16 v8, 0x11

    if-eq p1, v8, :cond_7

    const/16 v2, 0x1f

    if-eq p1, v2, :cond_6

    const/16 v2, 0x35

    if-eq p1, v2, :cond_5

    const/16 v2, 0x49

    if-eq p1, v2, :cond_3

    const/16 v2, 0x4b

    if-eq p1, v2, :cond_2

    if-eq p1, v7, :cond_1

    const/16 v2, 0x32

    if-eq p1, v2, :cond_0

    const/16 v2, 0x33

    if-eq p1, v2, :cond_8

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    invoke-super {p0, p1, p2}, Lcom/android/camera/module/y;->handleMessage(ILandroid/os/Message;)Z

    move-result p0

    return p0

    :pswitch_0
    invoke-virtual {p0}, Lcom/android/camera/module/y;->enterAutoHibernation()V

    return v1

    :pswitch_1
    iget-object p1, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    const/16 p2, 0x42

    invoke-virtual {p1, p2, v4, v5}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    invoke-virtual {p0}, Lcom/android/camera/module/y;->showAutoHibernationTip()V

    return v1

    :pswitch_2
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->onWaitingFocusFinished()Z

    return v1

    :pswitch_3
    const-string/jumbo p1, "wait save finish timeout"

    new-array p2, v0, [Ljava/lang/Object;

    invoke-static {v3, p1, p2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Lcom/xiaomi/camera/module/PhotoBase;->setNeedWaitSaveFinish(Z)V

    invoke-static {}, LR6/d;->a()Ljava/util/Optional;

    move-result-object p0

    new-instance p1, LE1/V1;

    const/16 p2, 0xa

    invoke-direct {p1, p2}, LE1/V1;-><init>(I)V

    invoke-virtual {p0, p1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return v1

    :pswitch_4
    const-string p1, "fallback timeout"

    new-array p2, v0, [Ljava/lang/Object;

    invoke-static {v3, p1, p2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1, v0}, Lk6/k;->N0(I)V

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1, v0}, Lk6/k;->u0(Z)V

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    const/4 p2, -0x1

    invoke-interface {p1, p2}, Lk6/k;->m(I)V

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->a0()Z

    move-result p1

    if-eqz p1, :cond_a

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->w0()I

    move-result p1

    if-ne p1, v1, :cond_a

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1, v0}, Lk6/k;->W0(Z)V

    iget-object p0, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    const/16 p1, 0x40

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return v1

    :pswitch_5
    const-string p1, "receive MSG_FIXED_SHOT2SHOT_TIME_OUT"

    new-array p2, v0, [Ljava/lang/Object;

    invoke-static {v3, p1, p2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->resetStatusToIdle()V

    return v1

    :pswitch_6
    invoke-static {}, LR6/E;->a()Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lcom/android/camera/module/z;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p2, v2}, Lcom/android/camera/module/z;-><init>(LO6/a;Ljava/lang/Object;I)V

    invoke-virtual {p1, v0}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return v1

    :cond_0
    const-string p1, "Oops, capture timeout later release timeout!"

    new-array p2, v0, [Ljava/lang/Object;

    invoke-static {v3, p1, p2}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-wide/16 p1, 0x0

    invoke-virtual {p0, v0, p1, p2, v0}, Lcom/android/camera/module/Camera2Module;->onPictureTakenFinished(ZJI)V

    return v1

    :cond_1
    const-string p0, "receive CLEAR_SECOND_SCREEN_DELAY"

    new-array p1, v0, [Ljava/lang/Object;

    invoke-static {v3, p0, p1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v6}, LR5/u$b;->a()LR5/u;

    invoke-static {}, LR5/u;->b()V

    return v1

    :cond_2
    iput-boolean v1, p0, Lcom/android/camera/module/Camera2Module;->mDelayTimeReturned:Z

    const-string p1, "receive MSG_FIXED_SNAP_SHOT_DELAY_TIME"

    new-array p2, v0, [Ljava/lang/Object;

    invoke-static {v3, p1, p2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean p1, p0, Lcom/android/camera/module/Camera2Module;->mShutterReturned:Z

    if-eqz p1, :cond_a

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->resetStatusToIdle()V

    return v1

    :cond_3
    sget-object p0, Lf2/a;->f:Lf2/a;

    iget p1, p2, Landroid/os/Message;->arg1:I

    iget p2, p2, Landroid/os/Message;->arg2:I

    if-ne p2, v1, :cond_4

    move p2, v1

    goto :goto_0

    :cond_4
    move p2, v0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v1, p2, v1, v0}, Lf2/a;->j(IZZZZ)V

    return v1

    :cond_5
    iget-object p1, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    const/16 p2, 0x46

    invoke-interface {p1, p2}, Lk6/g;->R(I)V

    iget-object p1, p0, Lcom/android/camera/module/Camera2Module;->mCameraAction:Lm6/e;

    iget-object p0, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {p0}, Lk6/g;->W()I

    move-result p0

    invoke-virtual {p1, p0}, Lm6/e;->onShutterButtonClick(I)Z

    return v1

    :cond_6
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->setOrientationParameter()V

    return v1

    :cond_7
    const-string p1, "receive MSG_KEEP_SCREEN_ON"

    new-array p2, v0, [Ljava/lang/Object;

    invoke-static {v3, p1, p2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v8}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p1, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p1, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v7}, Landroid/os/Handler;->removeMessages(I)V

    invoke-virtual {v6}, LR5/u$b;->a()LR5/u;

    iget-object p1, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    invoke-static {p1}, LR5/u;->a(Landroid/os/Handler;)V

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getWindowOpt()Ljava/util/Optional;

    move-result-object p1

    new-instance p2, LI4/p;

    const/16 v0, 0x8

    invoke-direct {p2, v0}, LI4/p;-><init>(I)V

    invoke-virtual {p1, p2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    iget-object p1, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getScreenDelay()I

    move-result p0

    int-to-long v3, p0

    invoke-virtual {p1, v2, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return v1

    :cond_8
    invoke-virtual {p0}, Lcom/android/camera/module/y;->onCameraOpenedFail()V

    return v1

    :cond_9
    invoke-virtual {p0}, Lcom/android/camera/module/y;->checkActivityOrientation()V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iget-wide v2, p0, Lcom/android/camera/module/Camera2Module;->mOnResumeTime:J

    sub-long/2addr p1, v2

    cmp-long p1, p1, v4

    if-gez p1, :cond_a

    iget-object p0, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    const-wide/16 p1, 0x64

    invoke-virtual {p0, v6, p1, p2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_a
    return v1

    :cond_b
    const-string p1, "receive CLEAR_SCREEN_DELAY"

    new-array p2, v0, [Ljava/lang/Object;

    invoke-static {v3, p1, p2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getWindowOpt()Ljava/util/Optional;

    move-result-object p0

    new-instance p1, LE1/Z2;

    const/4 p2, 0x5

    invoke-direct {p1, p2}, LE1/Z2;-><init>(I)V

    invoke-virtual {p0, p1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return v1

    :pswitch_data_0
    .packed-switch 0x3a
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x40
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public handleZslSoundAndAnim(Ll9/B1;)V
    .locals 3

    invoke-direct {p0, p1}, Lcom/android/camera/module/Camera2Module;->needZslSound(Ll9/B1;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/module/Camera2Module;->mCaptureButtonStatus:Lrh/a;

    if-eqz p1, :cond_0

    new-instance v0, LE3/n;

    const/4 v1, 0x6

    invoke-direct {v0, p0, v1}, LE3/n;-><init>(Ljava/lang/Object;I)V

    invoke-static {}, Lii/d;->d()Landroid/os/Handler;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1, p0}, Lrh/a;->a(Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/os/Handler;)V

    return-void

    :cond_0
    const/4 p1, 0x0

    new-array v0, p1, [Ljava/lang/Object;

    const-string v1, "Camera2Module"

    const-string/jumbo v2, "takePicture play sound"

    invoke-static {v1, v2, v0}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lcom/android/camera/module/Camera2Module;->playCameraSound(I)V

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->animateCapture()V

    :cond_1
    return-void
.end method

.method public handledSuperNightResult(Z)V
    .locals 7

    iget-object p1, p0, Lcom/android/camera/module/Camera2Module;->mNightManager:Lm6/x;

    invoke-virtual {p1}, Lm6/x;->c()Z

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mNightManager:Lm6/x;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object p1

    iget-boolean p1, p1, Lv2/E0;->L:Z

    if-eqz p1, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-boolean p1, p0, Lm6/x;->f:Z

    if-eqz p1, :cond_1

    sget-object p1, Lcom/xiaomi/camera/rx/CameraSchedulers;->sMainThreadScheduler:Lio/reactivex/v;

    new-instance v0, LCp/f;

    const/16 v1, 0xe

    invoke-direct {v0, p0, v1}, LCp/f;-><init>(Ljava/lang/Object;I)V

    invoke-static {p1, v0}, LL4/s;->i(Lio/reactivex/v;Ljava/lang/Runnable;)Lio/reactivex/disposables/c;

    :cond_1
    invoke-virtual {p0}, Lm6/x;->g()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    iput v0, p0, Lm6/x;->l:I

    return-void

    :cond_2
    iget-object p1, p0, Lm6/x;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lyp/a;

    if-nez p1, :cond_3

    goto/16 :goto_2

    :cond_3
    invoke-interface {p1}, Lyp/a;->getCameraManager()Lk6/k;

    move-result-object v1

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v2

    const-class v3, Lv2/F0;

    invoke-virtual {v2, v3}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lv2/F0;

    invoke-interface {p1}, Lyp/a;->isMultiCaptureWorking()Z

    move-result v3

    if-nez v3, :cond_12

    if-eqz v2, :cond_12

    invoke-virtual {v2}, Lv2/F0;->a()Z

    move-result v3

    if-nez v3, :cond_4

    goto/16 :goto_2

    :cond_4
    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v3

    const-class v4, Lr2/h0;

    invoke-virtual {v3, v4}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lr2/h0;

    invoke-interface {p1}, Lyp/a;->getModuleIndex()I

    move-result v4

    const/16 v5, 0xaf

    const-string v6, "NightManager"

    if-ne v4, v5, :cond_5

    sget-object v4, LPe/c$b;->a:LPe/c;

    invoke-virtual {v4}, LPe/c;->C1()Z

    move-result v4

    if-nez v4, :cond_5

    iget-boolean v3, v3, Lr2/h0;->f:Z

    if-eqz v3, :cond_5

    const-string p0, " handleLongExpCaptureIfNeeded() supportCaptureDuration"

    new-array p1, v0, [Ljava/lang/Object;

    invoke-static {v6, p0, p1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_5
    invoke-interface {v1}, Lk6/k;->c()Ll9/h;

    move-result-object v3

    invoke-static {v3}, Ll9/i;->M1(Ll9/h;)Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {p1}, Lyp/a;->getModuleIndex()I

    move-result v3

    invoke-static {v3}, Lcom/android/camera/data/data/r;->j0(I)Z

    move-result v3

    if-eqz v3, :cond_6

    const-string p0, "prepareLongExpCaptureIfNeeded: mivi super night is canceled"

    new-array p1, v0, [Ljava/lang/Object;

    invoke-static {v6, p0, p1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_6
    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    invoke-virtual {v1, v0}, Ll9/h0;->Q(I)V

    :cond_7
    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v1

    iget-boolean v1, v1, Lv2/E0;->L:Z

    if-eqz v1, :cond_8

    goto/16 :goto_2

    :cond_8
    invoke-static {}, LPe/c;->l0()Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_a

    iget-boolean v1, v2, Lv2/F0;->j:Z

    if-nez v1, :cond_c

    const-string v1, "mivi2 playCameraSound"

    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {v6, v1, v4}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-boolean v3, v2, Lv2/F0;->j:Z

    invoke-interface {p1}, Lyp/a;->stopCameraSound()V

    invoke-interface {p1, v0}, Lyp/a;->playCameraSound(I)V

    sget-object v1, LPe/c$b;->a:LPe/c;

    iget-object v1, v1, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Lv2/F0;->g()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {p1}, Lyp/a;->animateCapture()V

    :cond_9
    invoke-static {}, LSr/d;->d()LSr/d;

    move-result-object v1

    invoke-virtual {v1}, LSr/d;->w()V

    goto :goto_0

    :cond_a
    iget-boolean v1, v2, Lv2/F0;->i:Z

    if-nez v1, :cond_c

    iput-boolean v3, v2, Lv2/F0;->i:Z

    const-string v1, "mivi night readpixel"

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {v6, v1, v3}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-interface {p1}, Lyp/a;->getModuleCallback()Lcom/android/camera/module/f0;

    move-result-object v1

    if-eqz v1, :cond_b

    invoke-interface {v1}, Lcom/android/camera/module/f0;->Ui()LJu/A;

    move-result-object v3

    if-eqz v3, :cond_b

    invoke-interface {v1}, Lcom/android/camera/module/f0;->Ui()LJu/A;

    move-result-object v1

    sget-object v3, LLu/c;->a:LLu/c;

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v1, v3, v4}, LJu/A;->s1(LLu/c;[Ljava/lang/Object;)V

    :cond_b
    invoke-static {}, LSr/d;->d()LSr/d;

    move-result-object v1

    invoke-virtual {v1}, LSr/d;->w()V

    :cond_c
    :goto_0
    iget-boolean v1, v2, Lv2/F0;->h:Z

    if-eqz v1, :cond_f

    const-string v1, "handleLongExpCaptureIfNeeded"

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {v6, v1, v3}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-interface {p1}, Lyp/a;->getModuleIndex()I

    move-result v1

    if-eq v1, v5, :cond_d

    iget-object v1, p0, Lm6/x;->b:Lio/reactivex/disposables/c;

    if-eqz v1, :cond_d

    invoke-interface {v1}, Lio/reactivex/disposables/c;->a()Z

    move-result v1

    if-nez v1, :cond_d

    iget-object v1, p0, Lm6/x;->b:Lio/reactivex/disposables/c;

    invoke-interface {v1}, Lio/reactivex/disposables/c;->c()V

    const/4 v1, 0x0

    iput-object v1, p0, Lm6/x;->b:Lio/reactivex/disposables/c;

    :cond_d
    iput-boolean v0, v2, Lv2/F0;->h:Z

    sget-object p0, LPe/c$b;->a:LPe/c;

    invoke-interface {p1}, Lyp/a;->getModuleIndex()I

    move-result v1

    if-ne v1, v5, :cond_e

    invoke-virtual {p0}, LPe/c;->C1()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-virtual {p0}, LPe/c;->Y1()V

    :cond_e
    sget-object p0, Lcom/xiaomi/camera/rx/CameraSchedulers;->sMainThreadScheduler:Lio/reactivex/v;

    new-instance v1, Lcom/xiaomi/camera/mivi/qcom/d;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Lcom/xiaomi/camera/mivi/qcom/d;-><init>(I)V

    invoke-static {p0, v1}, LL4/s;->i(Lio/reactivex/v;Ljava/lang/Runnable;)Lio/reactivex/disposables/c;

    goto :goto_1

    :cond_f
    invoke-virtual {v2}, Lv2/F0;->g()Z

    move-result p0

    if-eqz p0, :cond_11

    const-string p0, "handleLongExpCaptureIfNeeded: short"

    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {v6, p0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object p0, LPe/c$b;->a:LPe/c;

    invoke-interface {p1}, Lyp/a;->getModuleIndex()I

    move-result v1

    if-ne v1, v5, :cond_10

    invoke-virtual {p0}, LPe/c;->C1()Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-virtual {p0}, LPe/c;->Y1()V

    :cond_10
    sget-object p0, Lcom/xiaomi/camera/rx/CameraSchedulers;->sMainThreadScheduler:Lio/reactivex/v;

    new-instance v1, LQ4/e;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, LQ4/e;-><init>(I)V

    invoke-static {p0, v1}, LL4/s;->i(Lio/reactivex/v;Ljava/lang/Runnable;)Lio/reactivex/disposables/c;

    :cond_11
    :goto_1
    invoke-interface {p1, v0}, Lyp/a;->lockScreenOrientation(Z)V

    :cond_12
    :goto_2
    return-void
.end method

.method public hidePostCaptureAlert()V
    .locals 4

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v0

    invoke-interface {v0}, Lk6/k;->w0()I

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getUserEventMgr()Lk6/j;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lk6/j;->enableCameraControls(Z)V

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->restartPreview()V

    invoke-static {}, LR6/v0;->a()Ljava/util/Optional;

    move-result-object v0

    new-instance v1, LC3/e;

    const/16 v2, 0xf

    invoke-direct {v1, v2}, LC3/e;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    invoke-static {}, LR6/Y0;->a()Ljava/util/Optional;

    move-result-object v0

    new-instance v1, LE1/b2;

    const/16 v2, 0x9

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, LE1/b2;-><init>(IB)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    invoke-static {}, LR6/l0;->a()Ljava/util/Optional;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    iget-object p0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    if-eqz p0, :cond_1

    invoke-interface {p0}, Lcom/android/camera/module/f0;->vh()LH8/c;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_2

    move-object v1, p0

    check-cast v1, Lcom/android/camera/ui/suspendshutter/V9SuspendShutterButton;

    iget-boolean v1, v1, Lcom/android/camera/ui/suspendshutter/V9SuspendShutterButton;->n:Z

    if-eqz v1, :cond_2

    invoke-interface {p0, v2}, LH8/c;->setSuspendShutterVisibility(I)V

    :cond_2
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, LR6/l0;

    invoke-interface {p0}, LR6/l0;->c()V

    return-void

    :cond_3
    new-array p0, v2, [Ljava/lang/Object;

    const-string v0, "Camera2Module"

    const-string/jumbo v1, "showPostCaptureAlert: lost BaseDelegate"

    invoke-static {v0, v1, p0}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public ignoreCameraKeyEvent()Z
    .locals 2

    invoke-virtual {p0}, Lcom/android/camera/module/y;->ignoreKeyEvent()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->w0()I

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {}, LR6/d;->a()Ljava/util/Optional;

    move-result-object p0

    new-instance v0, LG6/g;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, LG6/g;-><init>(I)V

    invoke-virtual {p0, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public initZoomMapControllerIfNeeded()V
    .locals 0
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSatPipSupported"
        type = 0x2
    .end annotation

    return-void
.end method

.method public isBlockSnap()Z
    .locals 9
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->computeBlockSnap()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/android/camera/module/Camera2Module;->mBlockSnapStartTime:J

    cmp-long v1, v5, v1

    if-nez v1, :cond_0

    iput-wide v3, p0, Lcom/android/camera/module/Camera2Module;->mBlockSnapStartTime:J

    return v0

    :cond_0
    iget-boolean v1, p0, Lcom/android/camera/module/Camera2Module;->mBlockSnapDfsReported:Z

    if-nez v1, :cond_1

    sub-long v1, v3, v5

    const-wide/16 v7, 0x1388

    cmp-long v1, v1, v7

    if-lez v1, :cond_1

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/camera/module/Camera2Module;->mBlockSnapDfsReported:Z

    sub-long/2addr v3, v5

    invoke-direct {p0, v3, v4}, Lcom/android/camera/module/Camera2Module;->reportBlockSnapTimeoutDfs(J)V

    :cond_1
    return v0

    :cond_2
    iput-wide v1, p0, Lcom/android/camera/module/Camera2Module;->mBlockSnapStartTime:J

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/camera/module/Camera2Module;->mBlockSnapDfsReported:Z

    return v0
.end method

.method public final isBokehUltraWideBackCamera()Z
    .locals 1
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "!isSupportMIVI2"
        type = 0x0
    .end annotation

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->getActualCameraId()I

    move-result p0

    invoke-static {}, Lv6/f;->R()Lv6/f;

    move-result-object v0

    invoke-virtual {v0}, Lv6/f;->d()I

    move-result v0

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isCameraSwitchingDuringZoomingAllowed()Z
    .locals 3

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->b0()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object p0

    const-class v0, Lv2/m0;

    invoke-virtual {p0, v0}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lv2/m0;

    iget-boolean v0, p0, Lv2/m0;->b:Z

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Lv2/m0;->j:Z

    if-eqz p0, :cond_0

    return v2

    :cond_0
    return v1

    :cond_1
    invoke-static {}, Lcom/android/camera/data/data/w;->o()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-super {p0}, Lcom/android/camera/module/y;->isCameraSwitchingDuringZoomingAllowed()Z

    move-result p0

    return p0

    :cond_2
    sget-object v0, LPe/c$b;->a:LPe/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LPe/c;->H()Z

    move-result v0

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v0}, Lcom/android/camera/data/data/k;->M0(I)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {}, Lcom/android/camera/module/g0;->i()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->b0()Z

    move-result p0

    if-nez p0, :cond_3

    return v2

    :cond_3
    return v1
.end method

.method public isCaptureIntent()Z
    .locals 0

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object p0

    check-cast p0, Lk6/a;

    iget-boolean p0, p0, Lk6/a;->i:Z

    return p0
.end method

.method public isCaptureWillCostHugeMemory()Z
    .locals 0

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isHugeMemCaptureScene()Z

    move-result p0

    return p0
.end method

.method public isCupCaptureEnabled()Z
    .locals 0
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isFrontCUPLens"
        type = 0x0
    .end annotation

    const/4 p0, 0x0

    return p0
.end method

.method public isDoingAction()Z
    .locals 1

    invoke-super {p0}, Lcom/xiaomi/camera/module/PhotoBase;->isDoingAction()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget-boolean p0, p0, Lm6/t;->d:Z

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public bridge synthetic isDolbyVisionPreview()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isDownCapturing()Z
    .locals 4

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->getImageModuleState()Lm6/g;

    move-result-object p0

    iget-wide v0, p0, Lm6/g;->B:J

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isFallbackToWide()Z
    .locals 7
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isMTKPlatform"
        type = 0x1
    .end annotation

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    invoke-static {v0}, Ll9/i;->D0(Ll9/h;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->T()Ll9/a;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->T()Ll9/a;

    move-result-object v1

    invoke-virtual {v1}, Ll9/a;->H()I

    move-result v1

    if-ne v1, v3, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getZoomManager()Lh9/a;

    move-result-object v4

    invoke-interface {v4}, Lh9/a;->g1()F

    move-result v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    cmpl-float v0, v4, v0

    if-lez v0, :cond_1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getZoomManager()Lh9/a;

    move-result-object p0

    invoke-interface {p0}, Lh9/a;->g1()F

    move-result p0

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float p0, p0, v0

    if-lez p0, :cond_2

    if-eqz v1, :cond_2

    :goto_1
    return v3

    :cond_2
    return v2
.end method

.method public isFrontMirror()Z
    .locals 2

    invoke-static {}, Lcom/android/camera/data/data/k;->x0()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/android/camera/data/data/A;->U()Z

    move-result p0

    xor-int/2addr p0, v1

    return p0

    :cond_0
    invoke-static {}, Ls4/e;->c()Ls4/e;

    move-result-object v0

    invoke-virtual {v0}, Ls4/e;->e()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, LK2/e;->z()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-static {}, Lcom/android/camera/data/data/A;->U()Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_1
    return v1

    :cond_2
    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->b0()Z

    move-result p0

    if-nez p0, :cond_4

    :cond_3
    const/4 p0, 0x0

    return p0

    :cond_4
    invoke-static {}, Lcom/android/camera/data/data/A;->U()Z

    move-result p0

    return p0
.end method

.method public isHighQualityQuickShotAndQuickShotMixedUseSupport()Z
    .locals 1

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->b0()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getMixedQuickShotSupportOfFrontCamera()Z

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getMixedQuickShotSupportOfBackCamera()Z

    move-result p0

    return p0
.end method

.method public isHugeMemCaptureScene()Z
    .locals 3

    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    invoke-virtual {v0}, LPe/c;->v2()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ll9/a;->t()Ll9/i0;

    move-result-object v0

    iget v0, v0, Ll9/i0;->b1:I

    const/4 v2, 0x5

    if-eq v0, v2, :cond_0

    const/4 v2, 0x7

    if-eq v0, v2, :cond_0

    const/4 v2, 0x6

    if-eq v0, v2, :cond_0

    const/16 v2, 0xf

    if-eq v0, v2, :cond_0

    const/16 v2, 0x13

    if-ne v0, v2, :cond_2

    :cond_0
    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mSpecShotMode:Ljava/lang/Integer;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mSpecShotMode:Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_2

    :cond_1
    new-array p0, v1, [Ljava/lang/Object;

    const-string v0, "Camera2Module"

    const-string v1, "isCaptureWillCostHugeMemory: true >>> capture will trigger AINR "

    invoke-static {v0, v1, p0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v2

    :cond_2
    return v1
.end method

.method public isISORight4HWMFNR()Z
    .locals 0
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportQuickshotIsoThresholds"
        type = 0x2
    .end annotation

    iget-boolean p0, p0, Lcom/android/camera/module/Camera2Module;->mIsISORight4HWMFNR:Z

    return p0
.end method

.method public isInStartingFocusRecording()Z
    .locals 0

    iget-boolean p0, p0, Lcom/android/camera/module/y;->mInStartingFocusRecording:Z

    return p0
.end method

.method public isIsAiShutterOn()Z
    .locals 0
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isMTKPlatform"
        type = 0x1
    .end annotation

    iget-boolean p0, p0, Lcom/android/camera/module/Camera2Module;->mIsAiShutterOn:Z

    return p0
.end method

.method public isLongExpCaptureInCaptureMode()Z
    .locals 0

    invoke-static {}, Lm6/x;->e()Z

    move-result p0

    return p0
.end method

.method public isMeteringAreaOnly()Z
    .locals 2

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    iget v0, v0, Ll9/i0;->m0:I

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->b()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->j()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->a1()Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_0
    const/4 p0, 0x5

    if-eq p0, v0, :cond_2

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public isMfnrNeeded()Z
    .locals 15
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportSuperResolution"
        type = 0x0
    .end annotation

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    invoke-static {v0}, Ll9/i;->D0(Ll9/h;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getZoomManager()Lh9/a;

    move-result-object v1

    invoke-interface {v1}, Lh9/a;->g1()F

    move-result v1

    const-string v2, "Camera2Module"

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_f

    iget-object v5, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v5}, Lk6/k;->T()Ll9/a;

    move-result-object v5

    invoke-static {v5, v0, v1}, LLr/i;->q(Ll9/a;Ljava/util/HashMap;F)Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mUpscaleImageWithSR:Z

    if-eqz v0, :cond_e

    :cond_0
    sget-object v0, LPe/c$b;->a:LPe/c;

    iget-object v0, v0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v0}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->z3()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->needMixQuickShot()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->c()Ll9/h;

    move-result-object p0

    const/4 v0, 0x0

    cmpg-float v0, v1, v0

    if-gtz v0, :cond_1

    goto/16 :goto_6

    :cond_1
    iget-object v0, p0, Ll9/h;->Z6:Ljava/util/ArrayList;

    if-nez v0, :cond_a

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v5, p0, Ll9/h;->Y6:Ljava/lang/Boolean;

    iget-object v6, p0, Ll9/h;->d:Landroid/hardware/camera2/CameraCharacteristics;

    const v7, 0xdead

    if-nez v5, :cond_4

    sget-object v5, Lia/v0;->b3:Lia/C0;

    invoke-virtual {v5}, Lia/C0;->b()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Ll9/h;->S0(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-static {v6, v5, v7}, Lia/D0;->i(Landroid/hardware/camera2/CameraCharacteristics;Lia/C0;I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    if-eqz v5, :cond_2

    move v5, v3

    goto :goto_0

    :cond_2
    move v5, v4

    :goto_0
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    iput-object v5, p0, Ll9/h;->Y6:Ljava/lang/Boolean;

    goto :goto_1

    :cond_3
    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v5, p0, Ll9/h;->Y6:Ljava/lang/Boolean;

    :cond_4
    :goto_1
    iget-object v5, p0, Ll9/h;->Y6:Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_9

    sget-object v0, Lia/v0;->b3:Lia/C0;

    invoke-static {v6, v0, v7}, Lia/D0;->i(Landroid/hardware/camera2/CameraCharacteristics;Lia/C0;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    const-string v5, "CameraCapabilities"

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v7, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    :cond_5
    :goto_2
    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v7

    invoke-virtual {v0}, Ljava/nio/Buffer;->limit()I

    move-result v8

    if-ge v7, v8, :cond_8

    :try_start_0
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    new-instance v7, Ll9/y1;

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iput-object v8, v7, Ll9/y1;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "getQuickshotNoSRZoomRange: zoom count: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-array v10, v4, [Ljava/lang/Object;

    invoke-static {v5, v9, v10}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    rem-int/lit8 v9, v8, 0x2

    if-eqz v9, :cond_6

    move v9, v3

    goto :goto_3

    :cond_6
    move v9, v4

    :goto_3
    move v10, v4

    :goto_4
    div-int/lit8 v11, v8, 0x2

    if-ge v10, v11, :cond_7

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v11

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v12

    iget-object v13, v7, Ll9/y1;->a:Ljava/util/ArrayList;

    new-instance v14, Landroid/util/Range;

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-static {v12}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    invoke-direct {v14, v11, v12}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/2addr v10, v3

    goto :goto_4

    :catch_0
    move-exception v7

    goto :goto_5

    :cond_7
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eqz v9, :cond_5

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getFloat()F
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :goto_5
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "getQuickshotNoSRZoomRange: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-array v8, v4, [Ljava/lang/Object;

    invoke-static {v5, v7, v8}, Lcom/android/camera/log/Log;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2

    :cond_8
    move-object v0, v6

    :cond_9
    iput-object v0, p0, Ll9/h;->Z6:Ljava/util/ArrayList;

    :cond_a
    iget-object p0, p0, Ll9/h;->Z6:Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ll9/y1;

    iget-object v0, v0, Ll9/y1;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/util/Range;

    invoke-virtual {v5}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v6

    check-cast v6, Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    cmpl-float v6, v1, v6

    if-ltz v6, :cond_c

    invoke-virtual {v5}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v5

    check-cast v5, Ljava/lang/Float;

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    cmpg-float v5, v1, v5

    if-gtz v5, :cond_c

    goto :goto_7

    :cond_d
    :goto_6
    move v3, v4

    :cond_e
    :goto_7
    const-string p0, "mfnrNeeded: "

    invoke-static {p0, v3}, LE1/a0;->c(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v2, p0, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v3

    :cond_f
    sget-boolean v0, LPe/d;->i:Z

    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz v0, :cond_10

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->needMixQuickShot()Z

    move-result v0

    if-eqz v0, :cond_10

    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    iget-object v0, v0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v0}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->z3()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mIsISORight4MFNRReplaceSR:Z

    if-eqz v0, :cond_10

    const/high16 v0, 0x40400000    # 3.0f

    cmpg-float v0, v1, v0

    if-gez v0, :cond_10

    cmpl-float v0, v1, v5

    if-lez v0, :cond_10

    const-string p0, "mtk mfnrNeeded true"

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v2, p0, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v3

    :cond_10
    cmpg-float v0, v1, v5

    if-lez v0, :cond_12

    float-to-double v0, v1

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    cmpg-double v5, v0, v5

    if-gez v5, :cond_11

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, v0, v5

    if-lez v0, :cond_11

    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    invoke-virtual {v0}, LPe/c;->v0()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-boolean p0, p0, Lcom/android/camera/module/Camera2Module;->mUpscaleImageWithSR:Z

    if-nez p0, :cond_11

    goto :goto_8

    :cond_11
    move v3, v4

    :cond_12
    :goto_8
    const-string p0, "isMfnrNeeded -> getThresholdZoom is null, and mfnrNeeded: "

    invoke-static {p0, v3}, LE1/a0;->c(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    new-array v0, v4, [Ljava/lang/Object;

    invoke-static {v2, p0, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v3
.end method

.method public bridge synthetic isMiLiveRecording()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isMultiCaptureWorking()Z
    .locals 0

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget-boolean p0, p0, Lm6/t;->d:Z

    return p0
.end method

.method public bridge synthetic isMultiSnapStarted()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isMultipleRawHdrSupported()Z
    .locals 0
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "!isSupportMIVI2"
        type = 0x0
    .end annotation

    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic isNeedAlertAudioZoomIndicator()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isNeedBottomTip()Z
    .locals 1

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget-boolean v0, p0, Lm6/t;->c:Z

    if-nez v0, :cond_0

    iget-boolean p0, p0, Lm6/t;->d:Z

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isNeedDelaySound()Z
    .locals 0
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    const/4 p0, 0x0

    return p0
.end method

.method public isNeedMute()Z
    .locals 0

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object p0

    iget-boolean p0, p0, Lv2/E0;->Q:Z

    return p0
.end method

.method public isNeedNearRangeTip()Z
    .locals 0
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "supportNearRangeMode"
        type = 0x2
    .end annotation

    iget-object p0, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {p0}, LR6/l1;->isShooting()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public isNeedThumbnail(ZZ)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p1, :cond_2

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->enabledPreviewThumbnail()Z

    move-result p1

    if-nez p1, :cond_2

    if-nez p2, :cond_2

    iget p1, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 p2, 0xba

    if-ne p1, p2, :cond_0

    sget-boolean p1, LPe/c;->j:Z

    sget-object p1, LPe/c$b;->a:LPe/c;

    invoke-virtual {p1}, LPe/c;->V0()Z

    move-result p1

    if-nez p1, :cond_2

    :cond_0
    iget p1, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 p2, 0xb6

    if-ne p1, p2, :cond_1

    invoke-static {}, LPe/c;->l0()Z

    move-result p1

    if-nez p1, :cond_2

    :cond_1
    iget p0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 p1, 0xe8

    if-eq p0, p1, :cond_2

    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    move p0, v0

    :goto_0
    const-string p1, "parallel need thumbnail "

    invoke-static {p1, p0}, LE1/a0;->c(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    new-array p2, v0, [Ljava/lang/Object;

    const-string v0, "Camera2Module"

    invoke-static {v0, p1, p2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return p0
.end method

.method public isParallelSessionEnable()Z
    .locals 1
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "!isSupportMIVI2"
        type = 0x0
    .end annotation

    invoke-static {}, LPe/c;->l0()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/android/camera/data/data/k;->p0()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->getActualCameraId()I

    move-result v0

    invoke-static {v0}, Lv6/f;->d0(I)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, LPe/c$b;->a:LPe/c;

    invoke-virtual {v0}, LPe/c;->y0()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->getActualCameraId()I

    move-result v0

    invoke-static {v0}, Lv6/f;->f0(I)Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, LPe/c$b;->a:LPe/c;

    invoke-virtual {v0}, LPe/c;->r2()Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object p0

    check-cast p0, Lk6/a;

    iget-boolean p0, p0, Lk6/a;->i:Z

    if-eqz p0, :cond_4

    sget-object p0, LPe/c$b;->a:LPe/c;

    invoke-virtual {p0}, LPe/c;->N()Z

    move-result p0

    if-nez p0, :cond_4

    :goto_0
    const/4 p0, 0x0

    return p0

    :cond_4
    const/4 p0, 0x1

    return p0
.end method

.method public bridge synthetic isPendingMultiCapture()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic isPrepareRecording()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isPreviewThumbnailWhenFlash()Z
    .locals 2
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "useLegacyFlashMode"
        type = 0x0
    .end annotation

    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    iget-object v0, v0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v0}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->g5()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "3"

    iget-object v1, p0, Lcom/android/camera/module/Camera2Module;->mLastFlashMode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "1"

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mLastFlashMode:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0

    :cond_2
    :goto_1
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic isPurePreview()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isQueueFull()Z
    .locals 3

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v1, v0, Lw6/b;->e:Z

    if-eqz v1, :cond_4

    const/4 p0, 0x0

    if-nez v1, :cond_0

    return p0

    :cond_0
    iget-object v0, v0, Lw6/b;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/module/Camera2Module;

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, LE1/Y4;

    const/4 v2, 0x4

    invoke-direct {v1, v2}, LE1/Y4;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, LV4/i;

    const/4 v2, 0x5

    invoke-direct {v1, v2}, LV4/i;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    sget-object v0, LMp/g$c;->a:LMp/g;

    invoke-virtual {v0}, LMp/g;->a()LMp/g$b;

    move-result-object v0

    const-string v1, "ParallelManager"

    if-eqz v0, :cond_2

    invoke-virtual {v0}, LMp/g$b;->k()Z

    move-result v0

    goto :goto_0

    :cond_2
    const-string v0, "isParallelQueueFull: NOTICE: CHECK WHY BINDER IS NULL!"

    new-array v2, p0, [Ljava/lang/Object;

    invoke-static {v1, v0, v2}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    move v0, p0

    :goto_0
    if-eqz v0, :cond_3

    const-string v2, "isParallelQueueFull: isNeedWaitProcess"

    new-array p0, p0, [Ljava/lang/Object;

    invoke-static {v1, v2, p0}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3
    return v0

    :cond_4
    invoke-super {p0}, Lcom/xiaomi/camera/module/PhotoBase;->isQueueFull()Z

    move-result p0

    return p0
.end method

.method public isQuickShotMultiFrameToZsl()Z
    .locals 7
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "!isSupportMIVI2"
        type = 0x0
    .end annotation

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-interface {p0}, Lk6/k;->T()Ll9/a;

    move-result-object p0

    invoke-virtual {p0}, Ll9/a;->t()Ll9/i0;

    move-result-object v1

    sget-boolean v2, LPe/c;->j:Z

    sget-object v2, LPe/c$b;->a:LPe/c;

    iget-object v2, v2, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v2}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->F1()Z

    move-result v2

    const-string v3, "Camera2Module"

    if-nez v2, :cond_1

    const-string p0, "isQuickShotMultiFrameToZsl: isMfnrAlogUpQuickShotEnabled false"

    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {v3, p0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0

    :cond_1
    iget-boolean v2, p0, Ll9/a;->m:Z

    if-nez v2, :cond_2

    const-string p0, "isQuickShotMultiFrameToZsl: isFixShotTime false"

    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {v3, p0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0

    :cond_2
    sget-object v2, LMp/g$c;->a:LMp/g;

    invoke-virtual {v2}, LMp/g;->a()LMp/g$b;

    move-result-object v2

    invoke-virtual {v2}, LMp/g$b;->h()Z

    move-result v2

    if-nez v2, :cond_3

    const-string p0, "isQuickShotMultiFrameToZsl: isAnyRequestIsHWMFNRProcessing false"

    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {v3, p0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0

    :cond_3
    iget-boolean v2, v1, Ll9/i0;->m2:Z

    if-eqz v2, :cond_4

    const-string p0, "isQuickShotMultiFrameToZsl: isAiShutterExistMotion true"

    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {v3, p0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0

    :cond_4
    iget-boolean v2, v1, Ll9/i0;->m3:Z

    iget-boolean v4, v1, Ll9/i0;->n3:Z

    iget-boolean v1, v1, Ll9/i0;->o3:Z

    invoke-virtual {p0}, Ll9/a;->y()I

    move-result v5

    invoke-virtual {p0}, Ll9/a;->t()Ll9/i0;

    move-result-object v6

    iget-boolean v6, v6, Ll9/i0;->R0:Z

    invoke-virtual {p0}, Ll9/a;->w()I

    move-result p0

    if-eqz v4, :cond_5

    if-eqz v2, :cond_6

    :cond_5
    if-nez v6, :cond_7

    if-eqz v1, :cond_7

    if-eqz v2, :cond_7

    if-gt v5, p0, :cond_6

    goto :goto_0

    :cond_6
    const/4 p0, 0x1

    return p0

    :cond_7
    :goto_0
    const-string p0, "isQuickShotMultiFrameToZsl: isQuickShot... false"

    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {v3, p0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0
.end method

.method public isQuickShotSupport()Z
    .locals 0
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    const/4 p0, 0x0

    return p0
.end method

.method public isRecording()Z
    .locals 5

    iget-object v0, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {v0}, LR6/l1;->isShooting()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {p0}, LR6/l1;->Le()Z

    move-result p0

    if-nez p0, :cond_0

    move p0, v2

    goto :goto_0

    :cond_0
    move p0, v1

    :goto_0
    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v0

    iget-boolean v0, v0, Lv2/E0;->C:Z

    if-eqz v0, :cond_1

    invoke-static {}, LR6/m1;->a()Ljava/util/Optional;

    move-result-object v0

    new-instance v3, LAb/E;

    const/4 v4, 0x4

    invoke-direct {v3, v4}, LAb/E;-><init>(I)V

    invoke-virtual {v0, v3}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v3}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    move v0, v2

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    if-nez p0, :cond_3

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    return v1

    :cond_3
    :goto_2
    return v2
.end method

.method public bridge synthetic isRecordingPaused()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isRepeatingRequestInProgress()Z
    .locals 1

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget-boolean v0, v0, Lm6/t;->d:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->w0()I

    move-result p0

    const/4 v0, 0x3

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isSatMultipleRawUseCase(Ll9/B1$a;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isSelectingCapturedResult()Z
    .locals 0

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object p0

    check-cast p0, Lk6/a;

    invoke-virtual {p0}, Lk6/a;->a()Z

    move-result p0

    return p0
.end method

.method public isShot2GalleryOrEnableParallel()Z
    .locals 1
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mEnableShot2Gallery:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v0, v0, Lw6/b;->e:Z

    if-nez v0, :cond_1

    iget-boolean p0, p0, Lcom/android/camera/module/Camera2Module;->mSupportAnchorFrameAsThumbnail:Z

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public isShowAeAfLockIndicator()Z
    .locals 0

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->S()Z

    move-result p0

    return p0
.end method

.method public isShowCaptureButton()Z
    .locals 0

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isSupportTapShoot()Z

    move-result p0

    return p0
.end method

.method public isShutterLongClickRecording()Z
    .locals 0

    iget-boolean p0, p0, Lcom/android/camera/module/Camera2Module;->mIsShutterLongClickRecording:Z

    return p0
.end method

.method public isSuperResolutionHDR()Z
    .locals 2
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "supportHdrAndSuperResolution"
        type = 0x0
    .end annotation

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    invoke-static {v0}, Ll9/i;->D0(Ll9/h;)Ljava/util/HashMap;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->T()Ll9/a;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getZoomManager()Lh9/a;

    move-result-object p0

    invoke-interface {p0}, Lh9/a;->g1()F

    move-result p0

    invoke-static {v1, v0, p0}, LLr/i;->q(Ll9/a;Ljava/util/HashMap;F)Z

    move-result p0

    return p0

    :cond_0
    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v0

    const-class v1, Lr2/C;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/C;

    iget v1, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {v0, v1}, Lr2/C;->getComponentValue(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getZoomManager()Lh9/a;

    move-result-object p0

    invoke-interface {p0}, Lh9/a;->g1()F

    move-result p0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float p0, p0, v1

    if-lez p0, :cond_1

    const-string p0, "auto"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public isSupportNightOrLLSASD()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public isSupportTapShoot()Z
    .locals 0

    iget p0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {p0}, Lcom/android/camera/data/data/k;->t0(I)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {}, Lcom/android/camera/data/data/A;->F0()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic isSwitchingCameraInRecording()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic isTemporary()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isTestImageCaptureWithoutLocation()Z
    .locals 2
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v0

    check-cast v0, Lk6/a;

    iget-object v0, v0, Lk6/a;->k:Landroid/net/Uri;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object p0

    check-cast p0, Lk6/a;

    iget-object p0, p0, Lk6/a;->k:Landroid/net/Uri;

    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "android.providerui.cts.fileprovider"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "isTestImageCaptureWithoutLocation"

    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "Camera2Module"

    invoke-static {v1, p0, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    return v1
.end method

.method public isTripodDetected()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isUseSwMfnr()Z
    .locals 5
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "supportSwMfnr"
        type = 0x0
    .end annotation

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    sget-boolean v1, LPe/c;->j:Z

    sget-object v1, LPe/c$b;->a:LPe/c;

    iget-object v2, v1, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "Camera2Module"

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    iget v0, v0, Ll9/a;->a:I

    invoke-static {v0}, Lv6/f;->f0(I)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->l()Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const-string p0, "SwMfnr force off for ultra wide camera"

    new-array v0, v3, [Ljava/lang/Object;

    invoke-static {v2, p0, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v3

    :cond_2
    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object p0

    const-string v0, "pref_camera_mfnr_sat_enable_key"

    const/4 v4, 0x1

    invoke-virtual {p0, v0, v4}, LXh/a;->h(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_3

    const-string p0, "Mfnr not enabled"

    new-array v0, v3, [Ljava/lang/Object;

    invoke-static {v2, p0, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v3

    :cond_3
    iget-object p0, v1, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p0, "SwMfnr is not supported"

    new-array v0, v3, [Ljava/lang/Object;

    invoke-static {v2, p0, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v3
.end method

.method public isZoomEnabled()Z
    .locals 2

    invoke-static {}, Lcom/android/camera/data/data/r;->m0()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    iget-object v0, v0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v0}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->V2()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getZoomManager()Lh9/a;

    move-result-object p0

    invoke-interface {p0}, Lh9/a;->g1()F

    move-result p0

    invoke-static {p0}, Lcom/android/camera/data/data/k;->K0(F)Z

    move-result p0

    return p0

    :cond_0
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->b0()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean p0, LPe/c;->j:Z

    sget-object p0, LPe/c$b;->a:LPe/c;

    iget-object p0, p0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {p0}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->C2()Z

    move-result p0

    return p0

    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getImageCameraMgr()Lm6/f;

    move-result-object v0

    invoke-virtual {v0}, Lk6/e;->n()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/android/camera/module/y;->isInCountDown()Z

    move-result v0

    if-eqz v0, :cond_3

    :goto_0
    const/4 p0, 0x0

    return p0

    :cond_3
    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v0

    const-class v1, Lr2/X;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/X;

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Lr2/X;->isSwitchOn(I)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getZoomManager()Lh9/a;

    move-result-object p0

    invoke-interface {p0}, Lh9/a;->g1()F

    move-result p0

    invoke-static {p0}, Lcom/android/camera/data/data/k;->K0(F)Z

    move-result p0

    return p0

    :cond_4
    const/4 p0, 0x1

    return p0
.end method

.method public isZslPreferred()Z
    .locals 0

    sget-boolean p0, LPe/d;->i:Z

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public judgeHighQualityQuickShotSupportByFeature()Z
    .locals 0
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "!isSupportEnableHighQualityQuickShotByTag"
        type = 0x2
    .end annotation

    const/4 p0, 0x0

    return p0
.end method

.method public multiCapture()Z
    .locals 15
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    const/4 v0, 0x6

    const/16 v1, 0xd

    const/16 v2, 0x10

    const/16 v3, 0x8

    iget-object v4, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    const-string v5, "Camera2Module"

    const/4 v6, 0x0

    if-eqz v4, :cond_1a

    invoke-interface {v4}, Lcom/android/camera/module/f0;->isActivityPaused()Z

    move-result v4

    if-eqz v4, :cond_0

    goto/16 :goto_7

    :cond_0
    iget-object v4, p0, Lcom/android/camera/module/Camera2Module;->mCameraAction:Lm6/e;

    iget-boolean v4, v4, Lm6/e;->e:Z

    if-nez v4, :cond_2

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->getImageModuleState()Lm6/g;

    move-result-object v4

    iget-wide v7, v4, Lm6/g;->B:J

    const-wide/16 v9, 0x0

    cmp-long v4, v7, v9

    if-lez v4, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isDoingAction()Z

    move-result v4

    if-eqz v4, :cond_3

    const-string v0, "multiCapture: doing action"

    new-array v1, v6, [Ljava/lang/Object;

    invoke-static {v5, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v0, p0, Lm6/t;->e:Ljava/lang/Boolean;

    invoke-static {}, LR6/d;->a()Ljava/util/Optional;

    move-result-object p0

    new-instance v0, LC4/r;

    invoke-direct {v0, v3}, LC4/r;-><init>(I)V

    invoke-virtual {p0, v0}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return v6

    :cond_2
    :goto_0
    const-string v4, "multiCapture: ignore down capture"

    new-array v7, v6, [Ljava/lang/Object;

    invoke-static {v5, v4, v7}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3
    invoke-static {}, LG6/u;->i()LG6/u;

    move-result-object v4

    const-string/jumbo v5, "shot_prepare_capture"

    invoke-virtual {v4, v5}, LG6/u;->r(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget-object v5, v4, Lm6/t;->i:Ljava/lang/ref/WeakReference;

    invoke-virtual {v5}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/camera/module/Camera2Module;

    if-eqz v7, :cond_19

    iget-boolean v8, v4, Lm6/t;->c:Z

    if-nez v8, :cond_4

    goto/16 :goto_6

    :cond_4
    iput-boolean v6, v4, Lm6/t;->c:Z

    invoke-virtual {v7}, Lcom/android/camera/module/y;->getModuleCallback()Lcom/android/camera/module/f0;

    move-result-object v8

    invoke-interface {v8}, Lcom/android/camera/module/f0;->f1()V

    invoke-static {}, Ll7/P;->r()Z

    move-result v8

    const-string v9, "MultiCaptureManager"

    if-eqz v8, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Not enough space or storage not ready. remaining="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ll7/P;->j()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v6, [Ljava/lang/Object;

    invoke-static {v9, v0, v1}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_5
    invoke-virtual {v7}, Lcom/android/camera/module/y;->getModuleCallback()Lcom/android/camera/module/f0;

    move-result-object v8

    invoke-interface {v8}, Lcom/android/camera/module/f0;->G7()Ll7/l;

    move-result-object v8

    iget-boolean v10, v8, Ll7/l;->g:Z

    if-eqz v10, :cond_6

    new-array v10, v6, [Ljava/lang/Object;

    const-string v11, "ImageSaver"

    const-string v12, "ImageSaver is full"

    invoke-static {v11, v12, v10}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_6
    iget-boolean v8, v8, Ll7/l;->g:Z

    if-nez v8, :cond_18

    invoke-virtual {v7}, Lcom/android/camera/module/y;->getModuleCallback()Lcom/android/camera/module/f0;

    move-result-object v8

    invoke-interface {v8}, Lcom/android/camera/module/f0;->G7()Ll7/l;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Ll7/l;->t:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v8}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v8

    const/16 v10, 0x58

    if-le v8, v10, :cond_7

    goto/16 :goto_5

    :cond_7
    invoke-virtual {v7}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v8

    invoke-interface {v8}, Lk6/k;->T()Ll9/a;

    move-result-object v8

    if-nez v8, :cond_8

    const-string v0, "multiCapture exception: cameraDevice is null!"

    new-array v1, v6, [Ljava/lang/Object;

    invoke-static {v9, v0, v1}, Lcom/android/camera/log/Log;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_8
    invoke-virtual {v7}, Lcom/android/camera/module/y;->getActivityOpt()Ljava/util/Optional;

    move-result-object v8

    new-instance v10, LE1/b3;

    const/16 v11, 0xe

    invoke-direct {v10, v11}, LE1/b3;-><init>(I)V

    invoke-virtual {v8, v10}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    invoke-virtual {v7}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v8

    invoke-interface {v8}, Lk6/k;->T()Ll9/a;

    move-result-object v8

    const/4 v10, 0x1

    if-eqz v8, :cond_9

    invoke-virtual {v7}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v8

    invoke-interface {v8}, Lk6/k;->T()Ll9/a;

    move-result-object v8

    invoke-virtual {v8, v10}, Ll9/a;->c(Z)V

    :cond_9
    invoke-virtual {v7}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v8

    invoke-interface {v8}, Lk6/k;->c()Ll9/h;

    move-result-object v8

    invoke-static {v8}, Ll9/i;->p3(Ll9/h;)Z

    move-result v8

    if-eqz v8, :cond_a

    invoke-static {}, LR6/E;->a()Ljava/util/Optional;

    move-result-object v1

    new-instance v8, LE1/q;

    invoke-direct {v8, v2}, LE1/q;-><init>(I)V

    invoke-virtual {v1, v8}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    goto :goto_1

    :cond_a
    invoke-static {}, LR6/E;->a()Ljava/util/Optional;

    move-result-object v8

    new-instance v11, LA8/j;

    invoke-direct {v11, v1}, LA8/j;-><init>(I)V

    invoke-virtual {v8, v11}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    :goto_1
    invoke-static {}, LR6/S;->a()Ljava/util/Optional;

    move-result-object v1

    new-instance v8, LE1/e2;

    const/16 v11, 0xc

    invoke-direct {v8, v11}, LE1/e2;-><init>(I)V

    invoke-virtual {v1, v8}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    new-array v1, v6, [Ljava/lang/Object;

    const-string v8, "prepareMultiCapture"

    invoke-static {v9, v8, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v5}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/module/Camera2Module;

    invoke-virtual {v1}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v5

    invoke-interface {v5}, Lk6/k;->p0()Lv6/q;

    move-result-object v5

    invoke-interface {v5}, Lv6/q;->c()V

    iput-boolean v10, v4, Lm6/t;->d:Z

    iput-boolean v6, v4, Lm6/t;->f:Z

    invoke-virtual {v1, v10}, Lcom/android/camera/module/y;->setDisEnableAsdChain(Z)V

    invoke-virtual {v1}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v5

    invoke-interface {v5}, Lk6/k;->T()Ll9/a;

    move-result-object v5

    if-eqz v5, :cond_b

    invoke-virtual {v1}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v5

    invoke-interface {v5}, Lk6/k;->K0()Ll9/h0;

    move-result-object v5

    iget-object v5, v5, Ll9/h0;->a:Ll9/i0;

    iput-boolean v6, v5, Ll9/i0;->f2:Z

    :cond_b
    sget-boolean v5, LMr/T;->b:Z

    if-nez v5, :cond_c

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-static {}, LUp/h;->a()V

    sput-boolean v10, LMr/T;->b:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v8, "clearMemoryLimit() consume:"

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v13, v14, v11, v12, v5}, LE1/f0;->b(JJLjava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v5

    const-string v8, "MemoryUtil"

    invoke-static {v8, v5}, Lcom/android/camera/log/Log;->v(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    invoke-virtual {v1}, Lcom/android/camera/module/Camera2Module;->prepareNormalCapture()V

    invoke-static {}, LO6/c;->a()Ljava/util/Optional;

    move-result-object v5

    new-instance v8, LE1/V1;

    const/16 v11, 0xf

    invoke-direct {v8, v11}, LE1/V1;-><init>(I)V

    invoke-virtual {v5, v8}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    invoke-static {}, LR6/v0;->a()Ljava/util/Optional;

    move-result-object v5

    new-instance v8, LH4/j0;

    invoke-direct {v8, v0}, LH4/j0;-><init>(I)V

    invoke-virtual {v5, v8}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    invoke-virtual {v1}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v5

    invoke-static {v5}, Lcom/android/camera/data/data/A;->I0(I)Z

    move-result v5

    if-eqz v5, :cond_d

    sget-object v5, Lcom/xiaomi/camera/rx/CameraSchedulers;->sMainThreadScheduler:Lio/reactivex/v;

    new-instance v8, Lm6/s;

    invoke-direct {v8, v6}, Lm6/s;-><init>(I)V

    const-wide/16 v11, 0x64

    invoke-static {v5, v8, v11, v12}, LL4/s;->j(Lio/reactivex/v;Ljava/lang/Runnable;J)Lio/reactivex/disposables/c;

    :cond_d
    sget-object v5, LPe/c$b;->a:LPe/c;

    invoke-virtual {v5}, LPe/c;->J1()Z

    move-result v8

    if-eqz v8, :cond_e

    invoke-static {}, Lcom/android/camera/data/data/A;->h0()Z

    move-result v8

    if-eqz v8, :cond_e

    sget-object v8, Lai/b$c;->k:Lai/b$c;

    invoke-virtual {v8}, Lai/b$c;->a()V

    :cond_e
    sget-object v8, LO6/i$a;->a:LO6/i;

    const-class v11, Lh5/L;

    invoke-virtual {v8, v11}, LO6/i;->d(Ljava/lang/Class;)Ljava/util/Optional;

    move-result-object v8

    const-string v11, "getAttachProtocol2(...)"

    invoke-static {v8, v11}, Lxv/l;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v11, LM1/e;

    const/16 v12, 0x16

    invoke-direct {v11, v12}, LM1/e;-><init>(I)V

    invoke-virtual {v8, v11}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    sget-boolean v8, LPe/c;->j:Z

    iget-object v8, v5, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v8}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->u()I

    move-result v8

    and-int/lit16 v11, v8, 0xff

    shr-int/lit8 v3, v8, 0x8

    and-int/lit16 v3, v3, 0xff

    const/16 v12, 0x1e

    invoke-static {v3, v12}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v1}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v12

    invoke-interface {v12}, Lk6/k;->T()Ll9/a;

    move-result-object v12

    if-eqz v12, :cond_10

    invoke-static {}, Lv6/f;->R()Lv6/f;

    move-result-object v13

    invoke-virtual {v13}, Lv6/f;->u()I

    move-result v13

    iget v14, v12, Ll9/a;->a:I

    if-ne v13, v14, :cond_f

    invoke-virtual {v12}, Ll9/a;->H()I

    move-result v12

    if-ne v12, v10, :cond_10

    move v12, v10

    goto :goto_2

    :cond_f
    invoke-static {v14}, Lv6/f;->f0(I)Z

    move-result v12

    goto :goto_2

    :cond_10
    move v12, v6

    :goto_2
    if-nez v12, :cond_11

    invoke-virtual {v1}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v12

    invoke-interface {v12}, Lk6/k;->l()Z

    move-result v12

    if-nez v12, :cond_11

    invoke-virtual {v1}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v12

    invoke-interface {v12}, Lk6/g;->F()Z

    move-result v12

    if-eqz v12, :cond_12

    :cond_11
    invoke-static {v11, v3}, Ljava/lang/Math;->min(II)I

    move-result v11

    :cond_12
    invoke-virtual {v1}, Lcom/android/camera/module/y;->isHeicPreferred()Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-virtual {v5}, LPe/c;->E2()Z

    move-result v1

    if-nez v1, :cond_14

    shr-int/lit8 v1, v8, 0x10

    and-int/lit16 v1, v1, 0xff

    if-nez v1, :cond_13

    const/16 v1, 0x32

    invoke-static {v11, v1}, Ljava/lang/Math;->min(II)I

    move-result v11

    goto :goto_3

    :cond_13
    move v11, v1

    :cond_14
    :goto_3
    sget v1, Lm6/t;->l:I

    if-eqz v1, :cond_15

    move v11, v1

    :cond_15
    iput v11, v4, Lm6/t;->a:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "For best user experience, burst capture count is limited to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v4, Lm6/t;->a:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v2, v6, [Ljava/lang/Object;

    invoke-static {v9, v1, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v4}, Lm6/t;->a()Lm6/t$c;

    move-result-object v1

    const/16 v2, 0x31

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    new-instance v1, LAm/a;

    invoke-direct {v1, v4, v0}, LAm/a;-><init>(Ljava/lang/Object;I)V

    new-instance v0, Lio/reactivex/internal/operators/observable/d;

    invoke-direct {v0, v1}, Lio/reactivex/internal/operators/observable/d;-><init>(Lio/reactivex/s;)V

    sget-object v1, Lcom/xiaomi/camera/rx/CameraSchedulers;->sMainThreadScheduler:Lio/reactivex/v;

    invoke-virtual {v0, v1}, Lio/reactivex/q;->m(Lio/reactivex/v;)Lio/reactivex/internal/operators/observable/C;

    move-result-object v0

    new-instance v2, LA9/c0;

    const/4 v3, 0x7

    invoke-direct {v2, v4, v3}, LA9/c0;-><init>(Ljava/lang/Object;I)V

    new-instance v3, Lio/reactivex/internal/operators/observable/B;

    invoke-direct {v3, v0, v2}, Lio/reactivex/internal/operators/observable/B;-><init>(Lio/reactivex/q;Lio/reactivex/functions/e;)V

    new-instance v0, Lm6/r;

    invoke-direct {v0, v4}, Lm6/r;-><init>(Lm6/t;)V

    new-instance v2, Lio/reactivex/internal/operators/observable/j;

    invoke-direct {v2, v3, v0}, Lio/reactivex/internal/operators/observable/j;-><init>(Lio/reactivex/q;Lio/reactivex/functions/a;)V

    new-instance v0, Lio/reactivex/internal/operators/observable/U;

    invoke-direct {v0, v2, v1}, Lio/reactivex/internal/operators/observable/U;-><init>(Lio/reactivex/q;Lio/reactivex/v;)V

    invoke-virtual {v0}, Lio/reactivex/q;->subscribe()Lio/reactivex/disposables/c;

    invoke-virtual {v7}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v0

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    invoke-virtual {v5}, LPe/c;->r1()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-virtual {v7}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v1

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Ll9/h0;->Y(I)V

    iget v1, v4, Lm6/t;->a:I

    invoke-virtual {v7}, Lcom/android/camera/module/Camera2Module;->getIsCaptureDownScene()Z

    move-result v2

    new-instance v3, Lm6/t$b;

    invoke-direct {v3, v4, v7}, Lm6/t$b;-><init>(Lm6/t;Lcom/android/camera/module/Camera2Module;)V

    invoke-virtual {v7}, Lcom/android/camera/module/y;->getModuleCallback()Lcom/android/camera/module/f0;

    move-result-object v5

    invoke-interface {v5}, Lcom/android/camera/module/f0;->G7()Ll7/l;

    move-result-object v5

    invoke-virtual {v0, v1, v2, v3, v5}, Ll9/a;->h(IZLl9/a$j;Ll7/l;)V

    goto :goto_4

    :cond_16
    invoke-virtual {v5}, LPe/c;->s1()V

    invoke-virtual {v7}, Lcom/android/camera/module/Camera2Module;->isParallelSessionEnable()Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-virtual {v7}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v1

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    const/16 v2, 0x9

    invoke-virtual {v1, v2}, Ll9/h0;->Y(I)V

    iget v1, v4, Lm6/t;->a:I

    new-instance v2, Lm6/t$b;

    invoke-direct {v2, v4, v7}, Lm6/t$b;-><init>(Lm6/t;Lcom/android/camera/module/Camera2Module;)V

    invoke-virtual {v7}, Lcom/android/camera/module/y;->getModuleCallback()Lcom/android/camera/module/f0;

    move-result-object v3

    invoke-interface {v3}, Lcom/android/camera/module/f0;->G7()Ll7/l;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Ll9/a;->g(ILl9/a$j;Ll7/l;)V

    goto :goto_4

    :cond_17
    invoke-virtual {v7}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v1

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Ll9/h0;->Y(I)V

    iget v1, v4, Lm6/t;->a:I

    new-instance v2, Lm6/t$a;

    invoke-static {}, Li6/b;->j()Li6/b;

    move-result-object v3

    iget-object v3, v3, Li6/b;->a:Li6/a;

    invoke-interface {v3}, Li6/a;->c()Landroid/location/Location;

    invoke-direct {v2, v4}, Lm6/t$a;-><init>(Lm6/t;)V

    invoke-virtual {v7}, Lcom/android/camera/module/y;->getModuleCallback()Lcom/android/camera/module/f0;

    move-result-object v3

    invoke-interface {v3}, Lcom/android/camera/module/f0;->G7()Ll7/l;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Ll9/a;->g(ILl9/a$j;Ll7/l;)V

    :goto_4
    move v6, v10

    goto :goto_6

    :cond_18
    :goto_5
    const-string v0, "ImageSaver is busy, wait for a moment!"

    new-array v2, v6, [Ljava/lang/Object;

    invoke-static {v9, v0, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v7}, Lcom/android/camera/module/y;->getActivityOpt()Ljava/util/Optional;

    move-result-object v0

    new-instance v2, LI4/p;

    invoke-direct {v2, v1}, LI4/p;-><init>(I)V

    invoke-virtual {v0, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    :cond_19
    :goto_6
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, v4, Lm6/t;->e:Ljava/lang/Boolean;

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    invoke-virtual {p0}, Lm6/t;->b()Z

    move-result p0

    return p0

    :cond_1a
    :goto_7
    const-string v0, "multiCapture : Activity already paused, ignore!"

    new-array v1, v6, [Ljava/lang/Object;

    invoke-static {v5, v0, v1}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v0, p0, Lm6/t;->e:Ljava/lang/Boolean;

    return v6
.end method

.method public needDrawFace()Z
    .locals 1

    invoke-super {p0}, Lcom/android/camera/module/y;->needDrawFace()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mFaceAnim:Lo6/d;

    if-eqz p0, :cond_0

    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object p0

    invoke-virtual {p0}, Lu2/V;->M()Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public needFaceDetection()Z
    .locals 1

    invoke-super {p0}, Lcom/android/camera/module/y;->needFaceDetection()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget-boolean p0, p0, Lm6/t;->d:Z

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public needKeepCoverView()Z
    .locals 0

    iget-boolean p0, p0, Lcom/android/camera/module/Camera2Module;->mKeepCoverView:Z

    return p0
.end method

.method public needMixQuickShot()Z
    .locals 0
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    const/4 p0, 0x0

    return p0
.end method

.method public needQuickShot()Z
    .locals 0
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isFastShutterCallbackSupported"
        type = 0x0
    .end annotation

    const/4 p0, 0x0

    return p0
.end method

.method public notifyFirstFrameArrived(I)V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "WrongConstant"
        }
    .end annotation

    invoke-super {p0, p1}, Lcom/android/camera/module/y;->notifyFirstFrameArrived(I)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "notifyAfterFirstFrameArrived.m3ALocked: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->S()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Camera2Module"

    invoke-static {v1, p1, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/android/camera/module/f0;->R7()LMr/n;

    move-result-object p1

    invoke-virtual {p1}, LMr/n;->b()V

    :cond_0
    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->S()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->I()V

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->p0()Lv6/q;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->p0()Lv6/q;

    move-result-object p1

    invoke-interface {p1}, Lv6/q;->q()V

    :cond_1
    sget-object p1, Lcom/xiaomi/camera/rx/CameraSchedulers;->sASDScheduler:Lio/reactivex/v;

    new-instance v0, LE1/q2;

    const/16 v1, 0x9

    invoke-direct {v0, p0, v1}, LE1/q2;-><init>(Ljava/lang/Object;I)V

    invoke-static {p1, v0}, LL4/s;->i(Lio/reactivex/v;Ljava/lang/Runnable;)Lio/reactivex/disposables/c;

    return-void
.end method

.method public onActionPause()V
    .locals 3

    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mNeedDelaySoundForCapture:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/y;->stopCameraSound()V

    :cond_0
    iget-object v0, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {v0}, LR6/l1;->isShooting()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v0

    iget-boolean v0, v0, Lv2/E0;->C:Z

    if-eqz v0, :cond_2

    :cond_1
    iget-object v0, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {v0}, LR6/l1;->O7()V

    :cond_2
    invoke-virtual {p0}, Lcom/android/camera/module/y;->isInCountDown()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->tryRemoveCountDownMessage()V

    :cond_3
    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget-boolean v0, v0, Lm6/t;->d:Z

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    const-wide/16 v1, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/camera/module/Camera2Module;->onBurstPictureTakenFinished(ZJ)V

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    invoke-virtual {p0}, Lm6/t;->d()V

    :cond_4
    return-void
.end method

.method public onActionStop()V
    .locals 5
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    iget-object v0, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {v0}, LR6/l1;->isShooting()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {v1}, LR6/l1;->O7()V

    :cond_0
    iget-object v1, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget-boolean v1, v1, Lm6/t;->d:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    const-wide/16 v3, 0x0

    invoke-virtual {p0, v2, v3, v4}, Lcom/android/camera/module/Camera2Module;->onBurstPictureTakenFinished(ZJ)V

    :cond_1
    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ll9/h;->F()I

    move-result v1

    shr-int/lit8 v1, v1, 0x8

    invoke-virtual {v0}, Ll9/h;->F()I

    move-result v0

    and-int/2addr v0, v2

    if-eqz v0, :cond_2

    and-int/lit8 v0, v1, 0x1

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mNightManager:Lm6/x;

    invoke-virtual {v0}, Lm6/x;->c()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    :goto_0
    return-void

    :cond_4
    :goto_1
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->doLaterReleaseIfNeed()V

    return-void
.end method

.method public onActive()V
    .locals 2

    invoke-super {p0}, Lcom/android/camera/module/y;->onActive()V

    const-string v0, "Camera2Module.onActive"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    check-cast v0, Lk6/a;

    invoke-virtual {v0, v1}, Lk6/a;->b(Lcom/android/camera/module/f0;)V

    iget-object v0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {v0}, Lcom/android/camera/module/f0;->Al()LE1/P4;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/module/Camera2Module;->mSensorStateListener:LE1/P4$q;

    invoke-virtual {v0, v1}, LE1/P4;->q(LE1/P4$q;)V

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->supportAnchorFrameAsThumbnail()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mSupportAnchorFrameAsThumbnail:Z

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->onCameraOpened()V

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getImageCameraMgr()Lm6/f;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lm6/f;->Q:Z

    iget-object v0, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x32

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    invoke-virtual {p0}, Lcom/android/camera/module/y;->keepScreenOnAwhile()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void

    :catchall_0
    move-exception p0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p0
.end method

.method public onAeConvergedForFlash()V
    .locals 4
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportMiviFlashNight"
        type = 0x2
    .end annotation

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v0

    const-class v1, Lv2/F0;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv2/F0;

    if-eqz v0, :cond_2

    iget v1, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v1}, Lm6/x;->k(I)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    if-eqz v1, :cond_2

    invoke-interface {v1}, Lk6/k;->T()Ll9/a;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->T()Ll9/a;

    move-result-object v1

    invoke-virtual {v1}, Ll9/a;->B()Landroid/hardware/camera2/CaptureResult;

    move-result-object v1

    iget-object v2, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->c()Ll9/h;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lv2/F0;->h(Landroid/hardware/camera2/CaptureResult;Ll9/h;)V

    iget-object v1, v0, Lv2/F0;->b:Lja/e;

    iget v1, v1, Lja/e;->c:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getSuperNightCbImpl()Lm6/K;

    move-result-object p0

    invoke-virtual {p0, v2, v3, v2}, Lm6/K;->a(IZZ)V

    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getSuperNightCbImpl()Lm6/K;

    move-result-object p0

    invoke-virtual {v0}, Lv2/F0;->b()I

    move-result v0

    invoke-virtual {p0, v0, v3, v3}, Lm6/K;->a(IZZ)V

    :cond_2
    return-void
.end method

.method public onAllFrameCompleted()V
    .locals 4

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "onAllFrameCompleted"

    const-string v3, "Camera2Module"

    invoke-static {v3, v2, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->isNeedColorLight()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "onAllFrameCompleted: need colorLight"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v3, p0, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, Lcom/xiaomi/camera/basic/Global;->getContext()Landroid/content/Context;

    move-result-object p0

    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    iget-object v0, v0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, LWp/a;->a(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public onAllHalFrameReceived()V
    .locals 7

    iget-object v0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/android/camera/module/f0;->isActivityPaused()Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    iget-object v3, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v3}, Lk6/g;->A()Z

    move-result v3

    const-string v4, "Camera2Module"

    if-nez v3, :cond_1

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onAllHalFrameReceived : module has been destroy !! "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-array v0, v2, [Ljava/lang/Object;

    invoke-static {v4, p0, v0}, Lcom/android/camera/log/Log;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    iget-object v3, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v3}, Lk6/g;->W()I

    move-result v3

    invoke-interface {v0, v3}, LR6/l1;->mo(I)I

    move-result v0

    if-lez v0, :cond_2

    move v0, v1

    goto :goto_1

    :cond_2
    move v0, v2

    :goto_1
    const-string v3, "onAllHalFrameReceived: isMenuTimer > "

    invoke-static {v3, v0}, LE1/a0;->c(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v3

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v4, v3, v5}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-boolean v3, LPe/c;->j:Z

    sget-object v3, LPe/c$b;->a:LPe/c;

    instance-of v5, p0, Lcom/android/camera/features/mode/pixel/PixelModule;

    if-eqz v5, :cond_3

    invoke-virtual {v3}, LPe/c;->C1()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v3}, LPe/c;->Y1()V

    move v3, v1

    goto :goto_2

    :cond_3
    move v3, v2

    :goto_2
    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v5

    const-class v6, Lr2/L0;

    invoke-virtual {v5, v6}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lr2/L0;

    iget v6, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {v5, v6}, Lr2/L0;->r(I)Z

    move-result v5

    if-nez v5, :cond_5

    iget v5, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v5}, Lm6/x;->f(I)Z

    move-result v5

    if-nez v5, :cond_5

    iget-object v5, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {v5}, LR6/l1;->isShooting()Z

    move-result v5

    if-nez v5, :cond_5

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v0}, Lk6/g;->W()I

    move-result v0

    const/16 v5, 0xa0

    if-ne v0, v5, :cond_4

    iget-object v0, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v0}, Lk6/g;->O()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/xiaomi/camera/basic/Global;->getContext()Landroid/content/Context;

    move-result-object v5

    const v6, 0x7f140ff0

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    :cond_4
    if-nez v3, :cond_5

    invoke-static {}, LSr/d;->d()LSr/d;

    move-result-object v0

    invoke-virtual {v0}, LSr/d;->w()V

    :cond_5
    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mShutterReturned:Z

    if-nez v0, :cond_6

    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mIsHighQualityQuickShotBurstShot:Z

    if-eqz v0, :cond_6

    iput-boolean v1, p0, Lcom/android/camera/module/Camera2Module;->mShutterReturned:Z

    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "isHQQuickShot: All shutter is received isHdr:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {v1}, LE1/h4;->a()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",mDelayTimeReturned:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/camera/module/Camera2Module;->mDelayTimeReturned:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",mIsHighQualityQuickShotBurstShot:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/camera/module/Camera2Module;->mIsHighQualityQuickShotBurstShot:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v4, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mDelayTimeReturned:Z

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mIsHighQualityQuickShotBurstShot:Z

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->resetStatusToIdle()V

    :cond_7
    return-void
.end method

.method public onAsdChanged(Lcom/android/camera/module/interceptor/base/d;)V
    .locals 2

    invoke-super {p0, p1}, Lcom/android/camera/module/y;->onAsdChanged(Lcom/android/camera/module/interceptor/base/d;)V

    instance-of v0, p1, Lt6/a;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mZoomMapController:Lk9/j;

    if-eqz p0, :cond_0

    check-cast p1, Lt6/a;

    invoke-static {}, Lg2/a;->h()Lt2/j;

    move-result-object v0

    const-class v1, Lx7/b;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx7/b;

    invoke-virtual {v0}, Lx7/b;->b()Z

    move-result v0

    invoke-virtual {p0, p1, v0}, Lk9/j;->h(Lt6/a;Z)V

    :cond_0
    return-void
.end method

.method public onBackPressed()Z
    .locals 5

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->p()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget-boolean v0, v0, Lm6/t;->d:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mCameraAction:Lm6/e;

    invoke-virtual {p0, v1}, Lm6/e;->onShutterButtonLongClickCancel(Z)V

    return v2

    :cond_1
    iget-object v0, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    iget-wide v3, p0, Lcom/android/camera/module/Camera2Module;->mLastCaptureTime:J

    invoke-interface {v0, v3, v4}, LR6/l1;->V5(J)Z

    move-result v0

    if-eqz v0, :cond_2

    return v2

    :cond_2
    invoke-super {p0}, Lcom/android/camera/module/y;->onBackPressed()Z

    move-result p0

    return p0
.end method

.method public onBroadcastReceived(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 6

    if-eqz p2, :cond_9

    iget-object v0, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v0}, Lk6/g;->b()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    const-string v0, "android.media.action.VOICE_COMMAND"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "Camera2Module"

    if-eqz v0, :cond_3

    const-string v0, "on Receive voice control broadcast action intent"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {v2, v0, v3}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p2}, LMr/n;->j(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v0

    iput-object p2, p0, Lcom/android/camera/module/y;->mBroadcastIntent:Landroid/content/Intent;

    const-string v3, "CAPTURE"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isBlockSnap()Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    const-string p1, "on voice control: block snap"

    new-array p2, v1, [Ljava/lang/Object;

    invoke-static {v2, p1, p2}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-object v3, p0, Lcom/android/camera/module/y;->mBroadcastIntent:Landroid/content/Intent;

    return-void

    :cond_2
    new-instance v0, Lwq/h;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const-string v1, "key_action"

    iput-object v1, v0, Lwq/h;->a:Ljava/lang/String;

    new-instance v1, Lwq/f;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v2, v1, Lwq/f;->a:Ljava/util/LinkedHashMap;

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v2, v1, Lwq/f;->b:Ljava/util/LinkedHashMap;

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v2, v1, Lwq/f;->e:Ljava/util/LinkedHashMap;

    iput-object v1, v0, Lwq/h;->b:Lwq/f;

    new-instance v1, LJ7/a;

    iget v2, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-direct {v1, v2}, LJ7/a;-><init>(I)V

    invoke-virtual {v0, v1}, Lwq/h;->a(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lwq/h;->d()V

    iget-object v0, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    const/16 v1, 0x46

    invoke-interface {v0, v1}, Lk6/g;->R(I)V

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mCameraAction:Lm6/e;

    iget-object v1, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v1}, Lk6/g;->W()I

    move-result v1

    invoke-virtual {v0, v1}, Lm6/e;->onShutterButtonClick(I)Z

    iput-object v3, p0, Lcom/android/camera/module/y;->mBroadcastIntent:Landroid/content/Intent;

    goto/16 :goto_1

    :cond_3
    const-string v0, "com.android.camera.action.SPEECH_SHUTTER"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "on Receive speech shutter broadcast action intent"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {v2, v0, v3}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isBlockSnap()Z

    move-result v0

    if-nez v0, :cond_7

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isCaptureIntent()Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_0

    :cond_4
    invoke-static {}, LR6/I0;->a()Ljava/util/Optional;

    move-result-object v0

    new-instance v3, LI4/j;

    const/4 v4, 0x3

    invoke-direct {v3, v4}, LI4/j;-><init>(I)V

    invoke-virtual {v0, v3}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v3}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p0, "on Speech shutter: ingore caz mode changing"

    new-array p1, v1, [Ljava/lang/Object;

    invoke-static {v2, p0, p1}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_5
    invoke-static {}, LYp/a;->a()Ljava/util/Optional;

    move-result-object v0

    new-instance v4, LE1/Y1;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, LE1/Y1;-><init>(I)V

    invoke-virtual {v0, v4}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_6

    const-string p0, "onBroadcastReceived: OCR content displaying, ignore speech shutter"

    new-array p1, v1, [Ljava/lang/Object;

    invoke-static {v2, p0, p1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_6
    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mCameraAction:Lm6/e;

    const/16 v1, 0x6e

    invoke-virtual {v0, v1}, Lm6/e;->onShutterButtonClick(I)Z

    goto :goto_1

    :cond_7
    :goto_0
    const-string p0, "on Speech shutter: block snap"

    new-array p1, v1, [Ljava/lang/Object;

    invoke-static {v2, p0, p1}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_8
    :goto_1
    invoke-super {p0, p1, p2}, Lcom/android/camera/module/y;->onBroadcastReceived(Landroid/content/Context;Landroid/content/Intent;)V

    :cond_9
    :goto_2
    return-void
.end method

.method public onBurstPictureTakenFinished(ZJ)V
    .locals 1

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    invoke-virtual {v0}, Lm6/t;->f()V

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/android/camera/module/Camera2Module;->onPictureTakenFinished(ZJI)V

    return-void
.end method

.method public onButtonStatusFocused(Lrh/a;)V
    .locals 3

    iget-object v0, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    new-instance v1, LR5/p;

    const/4 v2, 0x2

    invoke-direct {v1, v2, p0, p1}, LR5/p;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onCapabilityChanged(Ll9/h;)V
    .locals 6

    invoke-super {p0, p1}, Lcom/android/camera/module/y;->onCapabilityChanged(Ll9/h;)V

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c0()V

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Ll9/a;->f0(Ll9/h;)V

    :cond_0
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->p0()Lv6/q;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->p0()Lv6/q;

    move-result-object v0

    invoke-interface {v0}, Lv6/q;->b()Z

    move-result v0

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->p0()Lv6/q;

    move-result-object v1

    invoke-interface {v1, p1}, Lv6/q;->i(Ll9/h;)V

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->p0()Lv6/q;

    move-result-object v1

    invoke-interface {v1}, Lv6/q;->b()Z

    move-result v1

    if-eq v1, v0, :cond_4

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->p0()Lv6/q;

    move-result-object v0

    invoke-interface {v0}, Lv6/q;->getFocusMode()I

    move-result v0

    sget-boolean v2, LPe/d;->i:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    invoke-static {p1}, Ll9/i;->j(Ll9/h;)I

    move-result p1

    invoke-static {p1}, Lv6/f;->f0(I)Z

    move-result p1

    if-eqz p1, :cond_1

    if-nez v1, :cond_1

    move p1, v3

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    :goto_0
    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->updateFocusMode()V

    :cond_2
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->p0()Lv6/q;

    move-result-object v1

    invoke-interface {v1}, Lv6/q;->getFocusMode()I

    move-result v1

    const-string v2, "focusAreaSupported diff, focus mode: "

    const-string v4, " -> "

    const-string v5, ", update focusMode: "

    invoke-static {v0, v1, v2, v4, v5}, LO1/b;->c(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-array v2, v3, [Ljava/lang/Object;

    const-string v3, "Camera2Module"

    invoke-static {v3, p1, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p1, 0x4

    if-eq p1, v0, :cond_4

    const/4 v2, 0x3

    if-eq v2, v0, :cond_4

    if-eq p1, v1, :cond_3

    if-ne v2, v1, :cond_4

    :cond_3
    const/16 p1, 0x19

    filled-new-array {p1}, [I

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/camera/module/y;->updatePreferenceInWorkThread([I)V

    :cond_4
    return-void
.end method

.method public onCaptureCompleted(Z)V
    .locals 5

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->T()Ll9/a;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ll9/a;->o0()V

    :cond_0
    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object p1

    const-class v0, Lr2/L0;

    invoke-virtual {p1, v0}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lr2/L0;

    iget v0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {p1, v0}, Lr2/L0;->r(I)Z

    move-result v0

    const-string v1, "Camera2Module"

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    const-string v0, "onCaptureCompleted: playCameraSound"

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v1, v0, v3}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mNeedDelaySoundForCapture:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/android/camera/module/y;->stopCameraSound()V

    :cond_1
    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->animateCapture()V

    invoke-virtual {p0, v2}, Lcom/android/camera/module/Camera2Module;->playCameraSound(I)V

    iget-object v0, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    new-instance v3, LY9/H;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, LY9/H;-><init>(I)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    invoke-static {}, LSr/d;->d()LSr/d;

    move-result-object v0

    invoke-virtual {v0}, LSr/d;->w()V

    goto :goto_0

    :cond_2
    iget v0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v0}, Lcom/android/camera/data/data/k;->I0(I)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isRecording()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {}, LR6/y0;->a()Ljava/util/Optional;

    move-result-object v0

    new-instance v3, LH4/s;

    const/16 v4, 0x9

    invoke-direct {v3, v4}, LH4/s;-><init>(I)V

    invoke-virtual {v0, v3}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    :cond_3
    :goto_0
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->isHighQualityQuickShotSupport()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {v0}, LE1/h4;->a()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "hdr support high quality quick shot, do not unlock AFAE"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1, v0, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    :cond_4
    invoke-direct {p0, v2}, Lcom/android/camera/module/Camera2Module;->checkMoreFrameCaptureLockAFAE(Z)V

    :goto_1
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->c()Ll9/h;

    move-result-object v1

    invoke-static {v1}, Ll9/i;->c2(Ll9/h;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/android/camera/module/Camera2Module;->mAiSceneMgr:Lm6/a;

    iget-boolean v1, v1, Lm6/a;->c:Z

    if-eqz v1, :cond_5

    invoke-virtual {v0}, Ll9/a;->t()Ll9/i0;

    move-result-object v0

    iget-boolean v0, v0, Ll9/i0;->q1:Z

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ll9/h0;->h(Z)V

    invoke-virtual {p0}, Lcom/android/camera/module/y;->resumePreviewInWorkThread()V

    :cond_5
    iget v0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {p1, v0}, Lr2/L0;->r(I)Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {p1}, LR6/l1;->isShooting()Z

    move-result p1

    if-nez p1, :cond_6

    iget-object p0, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    new-instance p1, Lcom/android/camera/module/A;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_6
    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object p1

    invoke-virtual {p1}, Lv2/E0;->K()Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-static {}, Lm6/x;->e()Z

    move-result p1

    if-nez p1, :cond_7

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mNightManager:Lm6/x;

    iget-object p0, p0, Lm6/x;->d:Lio/reactivex/subjects/b;

    if-eqz p0, :cond_7

    const/4 p1, 0x2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/reactivex/subjects/b;->onNext(Ljava/lang/Object;)V

    :cond_7
    return-void
.end method

.method public onCaptureProgress(Ll9/x1;Landroid/hardware/camera2/CaptureResult;)V
    .locals 4
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "!isSupportMIVI2"
        type = 0x0
    .end annotation

    invoke-virtual {p0}, Lcom/android/camera/module/y;->isDeviceAndModuleAlive()Z

    move-result p2

    const/4 v0, 0x0

    const-string v1, "Camera2Module"

    if-nez p2, :cond_0

    const-string p0, "onCaptureProgress: departed"

    new-array p1, v0, [Ljava/lang/Object;

    invoke-static {v1, p0, p1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_0
    sget-object p2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    iget-boolean p2, p1, Ll9/x1;->a:Z

    const-string v2, "onCaptureProgress: quick = "

    const-string v3, ", anchorFrame = "

    invoke-static {v2, v3, p2}, LE1/e0;->a(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-boolean v2, p1, Ll9/x1;->b:Z

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", doAnchor = "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p1, Ll9/x1;->c:Z

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", anchorPixel = "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p1, Ll9/x1;->d:Z

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, p2, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/module/Camera2Module;->onShutter(Ll9/x1;I)V

    return-void
.end method

.method public onCaptureStart(LSh/u;Ll9/q0;)LSh/u;
    .locals 1

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ll9/a;->x1()V

    :cond_0
    invoke-direct {p0, p1}, Lcom/android/camera/module/Camera2Module;->checkCaptureStartDeparted(LSh/u;)Z

    move-result v0

    if-nez v0, :cond_1

    return-object p1

    :cond_1
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->recordCurrentCameraInfo()V

    invoke-direct {p0, p1, p2}, Lcom/android/camera/module/Camera2Module;->processQuickViewParam(LSh/u;Ll9/q0;)V

    invoke-direct {p0, p1, p2}, Lcom/android/camera/module/Camera2Module;->updateParallelTaskData(LSh/u;Ll9/q0;)V

    iget-object p2, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v0, p2, Lw6/b;->e:Z

    if-eqz v0, :cond_2

    invoke-virtual {p2, p1}, Lw6/b;->a(LSh/u;)V

    :cond_2
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->resetHandGesture()V

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "onCaptureStart: isParallel = "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean p0, p0, Lw6/b;->e:Z

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ", shotType = "

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p1, LSh/u;->b:LSh/a;

    iget p0, p0, LSh/a;->f:I

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p2, "Camera2Module"

    invoke-static {p2, p0}, Lcom/android/camera/log/LogK;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method

.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 4

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "onDoubleTap"

    const-string v3, "Camera2Module"

    invoke-static {v3, v2, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->T()Ll9/a;

    move-result-object v1

    iget-object v2, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v2}, Lk6/g;->s()Z

    move-result v2

    if-nez v2, :cond_3

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Lcom/android/camera/module/y;->hasCameraException()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v1}, Ll9/a;->Z()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v1}, Ll9/a;->X()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->w0()I

    move-result v1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_3

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->w0()I

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Lcom/android/camera/module/y;->isInCountDown()Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget-boolean v1, v1, Lm6/t;->d:Z

    if-nez v1, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {p0, v1, v2}, Lcom/android/camera/module/y;->isInTapableRect(II)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v1}, Lk6/g;->G()Z

    move-result v1

    if-nez v1, :cond_1

    const-string p0, "ignore onDoubleTap trackFocus off"

    new-array p1, v0, [Ljava/lang/Object;

    invoke-static {v3, p0, p1}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0

    :cond_1
    iget-object v1, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {v1}, LR6/l1;->isShooting()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string p0, "ignore onDoubleTap isInTimerBurstShotting"

    new-array p1, v0, [Ljava/lang/Object;

    invoke-static {v3, p0, p1}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0

    :cond_2
    invoke-virtual {p0, p1}, Lcom/android/camera/module/y;->onDoubleTapStartTrackFocus(Landroid/view/MotionEvent;)V

    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_0
    const-string p0, "ignore onDoubleTap"

    new-array p1, v0, [Ljava/lang/Object;

    invoke-static {v3, p0, p1}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0
.end method

.method public bridge synthetic onDrawBlackFrameChanged(Z)V
    .locals 0

    return-void
.end method

.method public onFlashReady(Ljava/lang/Runnable;)V
    .locals 3
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportMiviFlashNight"
        type = 0x2
    .end annotation

    sget-object v0, Lcom/xiaomi/camera/rx/CameraSchedulers;->sMainThreadScheduler:Lio/reactivex/v;

    new-instance v1, LI4/z;

    const/4 v2, 0x2

    invoke-direct {v1, v2, p0, p1}, LI4/z;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0, v1}, LL4/s;->i(Lio/reactivex/v;Ljava/lang/Runnable;)Lio/reactivex/disposables/c;

    return-void
.end method

.method public onFocusAreaChanged(II)V
    .locals 1

    iget-object v0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/y;->isSupportAFSaliency()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/android/camera/saliencychecker/SaliencyChecker;->getInstance()Lcom/android/camera/saliencychecker/SaliencyChecker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/camera/saliencychecker/SaliencyChecker;->hasInit()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string p2, "Camera2Module"

    const-string v0, "onFocusAreaChanged isAFSaliencyCheckSeparation requestReadPixels"

    invoke-static {p2, v0, p1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {p0}, Lcom/android/camera/module/f0;->Ui()LJu/A;

    move-result-object p0

    sget-object p1, LLu/c;->d:LLu/c;

    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-interface {p0, p1, p2}, LJu/A;->s1(LLu/c;[Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/module/y;->updateFocusAreaForAF(II)V

    return-void
.end method

.method public bridge synthetic onFocusReset()V
    .locals 0

    return-void
.end method

.method public onFocusSnapCanceled()V
    .locals 7
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "Camera2Module"

    const-string v3, "onFocusSnapCanceled: "

    invoke-static {v2, v3, v1}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->getImageModuleState()Lm6/g;

    move-result-object v1

    iget-wide v3, v1, Lm6/g;->B:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-lez v1, :cond_0

    const-string v1, "onFocusSnapCanceled: reset"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v2, v1, v0}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mCaptureButtonStatus:Lrh/a;

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->getImageModuleState()Lm6/g;

    move-result-object v1

    iget-wide v1, v1, Lm6/g;->B:J

    invoke-virtual {v0, v1, v2}, Lrh/a;->d(J)V

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->getImageModuleState()Lm6/g;

    move-result-object v0

    iput-wide v5, v0, Lm6/g;->B:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/camera/module/Camera2Module;->mCaptureButtonStatus:Lrh/a;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/module/y;->enableCameraControls(Z)V

    :cond_0
    return-void
.end method

.method public onHandGestureSwitched(Z)V
    .locals 1
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportPresentationDisplay"
        type = 0x0
    .end annotation

    invoke-static {}, Lcom/android/camera/data/data/A;->l1()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleCallback()Lcom/android/camera/module/f0;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/camera/module/f0;->R5()Lhi/e;

    move-result-object p1

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->getHandGestureDecoderFactory()Lgi/c;

    move-result-object v0

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->generateDecoderParams()Lhi/f;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Lhi/e;->d(Lhi/c;Lhi/f;)V

    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleCallback()Lcom/android/camera/module/f0;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/module/f0;->R5()Lhi/e;

    move-result-object p0

    const-class p1, Lgi/c;

    invoke-virtual {p0, p1}, Lhi/e;->j(Ljava/lang/Class;)V

    return-void
.end method

.method public onHdrSceneChanged(Z)V
    .locals 0
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportFlashScreenHalo"
        type = 0x0
    .end annotation

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mHdrManager:Lp6/a;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lp6/a;->onHdrSceneChanged(Z)V

    :cond_0
    return-void
.end method

.method public onInactive()V
    .locals 6

    invoke-super {p0}, Lcom/android/camera/module/y;->onInactive()V

    invoke-static {}, Li6/b;->j()Li6/b;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/module/Camera2Module;->mLocationReceivedListener:Li6/b$a;

    invoke-virtual {v0, v1}, Li6/b;->d(Li6/b$a;)V

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v0

    check-cast v0, Lk6/a;

    iget-boolean v0, v0, Lk6/a;->i:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/android/camera/module/f0;->G7()Ll7/l;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v0, "Camera2Module"

    const-string v3, "onInactive: dropBitmapTexture"

    new-array v4, v2, [Ljava/lang/Object;

    invoke-static {v0, v3, v4}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {v0}, Lcom/android/camera/module/f0;->G7()Ll7/l;

    move-result-object v0

    invoke-virtual {v0, v1}, Ll7/l;->H(Z)V

    :cond_0
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->p0()Lv6/q;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->p0()Lv6/q;

    move-result-object v0

    invoke-interface {v0}, Lv6/q;->c()V

    :cond_1
    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mFaceAnim:Lo6/d;

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object v4

    invoke-virtual {v4, v1}, Lu2/V;->c0(Z)V

    invoke-interface {v0}, LR6/Q;->unRegisterProtocol()V

    invoke-virtual {v0}, Lo6/d;->q()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v0, v0, Lo6/d;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/module/Camera2Module;

    iput-object v3, v0, Lcom/android/camera/module/Camera2Module;->mFaceAnim:Lo6/d;

    :cond_2
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->unregisterSensor()V

    iget-object v0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {v0}, Lcom/android/camera/module/f0;->Al()LE1/P4;

    move-result-object v0

    invoke-virtual {v0}, LE1/P4;->k()V

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->resetScreenOn()V

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->closeCamera()V

    iget-object v0, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_3

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_3
    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mHdrManager:Lp6/a;

    iput-boolean v2, v0, Lp6/a;->f:Z

    const-string v0, "Camera2Module"

    const-string v1, "onInactive: mIsNeedNightHDR is false"

    new-array v4, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v4}, Lcom/android/camera/log/Log;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mZoomMapController:Lk9/j;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lk9/j;->d()V

    :cond_4
    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-object v0, p0, Lw6/b;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/camera/module/Camera2Module;

    if-eqz v0, :cond_6

    iget-boolean v1, p0, Lw6/b;->d:Z

    if-eqz v1, :cond_5

    sget-object v1, LSh/s$d;->a:LSh/s;

    iget-object v1, v1, LSh/s;->a:LMr/e0;

    invoke-virtual {v1}, LMr/e0;->a()Landroid/os/Handler;

    move-result-object v1

    new-instance v4, LB9/g;

    const/16 v5, 0x10

    invoke-direct {v4, v0, v5}, LB9/g;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_5
    iget-object v0, p0, Lw6/b;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iput-boolean v2, p0, Lw6/b;->b:Z

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_6
    :goto_0
    iget-object v0, p0, Lw6/b;->f:Lm6/q;

    if-eqz v0, :cond_7

    iput-object v3, p0, Lw6/b;->f:Lm6/q;

    :cond_7
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 6
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->p()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/16 v0, 0x58

    const/16 v2, 0x18

    const/4 v3, 0x1

    if-eq p1, v2, :cond_4

    const/16 v4, 0x19

    if-eq p1, v4, :cond_4

    const/16 v4, 0x1b

    const v5, 0x7f140fed

    if-eq p1, v4, :cond_3

    const/16 v4, 0x42

    if-eq p1, v4, :cond_2

    const/16 v4, 0x50

    if-eq p1, v4, :cond_1

    const/16 v4, 0x57

    if-eq p1, v4, :cond_4

    if-eq p1, v0, :cond_4

    goto :goto_2

    :cond_1
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_9

    invoke-virtual {p0, v3}, Lcom/android/camera/module/y;->ignoreFocusKeyEvent(Z)Z

    move-result v0

    if-nez v0, :cond_9

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mCameraAction:Lm6/e;

    invoke-interface {v0, v3, v3}, LR6/s;->onShutterButtonFocus(ZI)V

    goto :goto_2

    :cond_2
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_8

    invoke-static {}, Lcom/xiaomi/camera/basic/Global;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x28

    invoke-virtual {p0, v0, p1, p2, v1}, Lcom/android/camera/module/Camera2Module;->performKeyClicked(ILjava/lang/String;Landroid/view/KeyEvent;Z)V

    return v3

    :cond_3
    invoke-direct {p0, p2}, Lcom/android/camera/module/Camera2Module;->prepareForKeyCamera(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_8

    invoke-virtual {p0, p2}, Lcom/android/camera/module/y;->parseKeyCameraTriggerMode(Landroid/view/KeyEvent;)I

    move-result p1

    invoke-static {}, Lcom/xiaomi/camera/basic/Global;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0, p2, v3}, Lcom/android/camera/module/Camera2Module;->performKeyClicked(ILjava/lang/String;Landroid/view/KeyEvent;Z)V

    return v3

    :cond_4
    if-eq p1, v2, :cond_6

    if-ne p1, v0, :cond_5

    goto :goto_0

    :cond_5
    move v0, v1

    goto :goto_1

    :cond_6
    :goto_0
    move v0, v3

    :goto_1
    invoke-virtual {p2}, Landroid/view/InputEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object v2

    if-eqz v2, :cond_7

    invoke-virtual {p2}, Landroid/view/InputEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/InputDevice;->isExternal()Z

    move-result v2

    if-eqz v2, :cond_7

    move v1, v3

    :cond_7
    invoke-virtual {p0, v0, v3, p2, v1}, Lcom/android/camera/module/y;->handleVolumeKeyEvent(ZZLandroid/view/KeyEvent;Z)Z

    move-result v0

    if-eqz v0, :cond_9

    :cond_8
    return v3

    :cond_9
    :goto_2
    invoke-super {p0, p1, p2}, Lcom/android/camera/module/y;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 3
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->p()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 v0, 0x4

    const/4 v1, 0x1

    if-eq p1, v0, :cond_2

    const/16 v0, 0x1b

    if-eq p1, v0, :cond_1

    const/16 v0, 0x42

    if-eq p1, v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Landroid/view/KeyEvent;->isTracking()Z

    move-result v0

    if-nez v0, :cond_3

    return v1

    :cond_2
    invoke-static {}, LR6/h;->a()Ljava/util/Optional;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LR6/h;

    invoke-interface {v0}, LR6/h;->t4()Z

    move-result v0

    if-eqz v0, :cond_3

    return v1

    :cond_3
    :goto_0
    invoke-super {p0, p1, p2}, Lcom/android/camera/module/y;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic onLiveShotVideoTakenFinished(Z)V
    .locals 0

    return-void
.end method

.method public onLongPress(FF)V
    .locals 1

    float-to-int p1, p1

    float-to-int p2, p2

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/module/y;->isInTapableRect(II)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Lcom/android/camera/module/Camera2Module;->onSingleTapUp(IIZ)V

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->E0()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->K0()Ll9/h0;

    move-result-object p1

    iget-object p1, p1, Ll9/h0;->a:Ll9/i0;

    iget p1, p1, Ll9/i0;->m0:I

    if-eqz p1, :cond_1

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->S0()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onMeteringAreaChanged(II)V
    .locals 4

    iget-object v0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lcom/android/camera/module/f0;->isActivityPaused()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v1}, Lk6/g;->b()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v1

    invoke-interface {v1}, Lk6/k;->Q()Landroid/graphics/Rect;

    move-result-object v1

    iget-object v2, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->c()Ll9/h;

    move-result-object v2

    invoke-static {v2}, Ll9/i;->d(Ll9/h;)Landroid/graphics/Rect;

    move-result-object v2

    invoke-interface {v0}, Lcom/android/camera/module/f0;->Al()LE1/P4;

    move-result-object v0

    iget-object v3, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v3}, Lk6/k;->p0()Lv6/q;

    move-result-object v3

    invoke-interface {v3, v1, v2}, Lv6/q;->G(Landroid/graphics/Rect;Landroid/graphics/Rect;)[Landroid/hardware/camera2/params/MeteringRectangle;

    move-result-object v3

    if-eqz v3, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v0, v3}, LE1/P4;->l(Z)V

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    iget-object v3, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v3}, Lk6/k;->p0()Lv6/q;

    move-result-object v3

    invoke-interface {v3, p1, p2, v1, v2}, Lv6/q;->T(IILandroid/graphics/Rect;Landroid/graphics/Rect;)[Landroid/hardware/camera2/params/MeteringRectangle;

    move-result-object p1

    invoke-virtual {v0, p1}, Ll9/h0;->f([Landroid/hardware/camera2/params/MeteringRectangle;)V

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->T()Ll9/a;

    move-result-object p0

    invoke-virtual {p0}, Ll9/a;->p0()I

    :cond_2
    :goto_1
    return-void
.end method

.method public onMtkNotifyNextCaptureReady()V
    .locals 3
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportP2done"
        type = 0x2
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onMtkNotifyNextCaptureReady: mDelayTimeReturned = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/camera/module/Camera2Module;->mDelayTimeReturned:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "Camera2Module"

    invoke-static {v2, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mShutterReturned:Z

    iget-boolean v1, p0, Lcom/android/camera/module/Camera2Module;->mDelayTimeReturned:Z

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->resetStatusToIdle()V

    :cond_0
    iput-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mIsNeedWaitMtkQuickShotReturned:Z

    return-void
.end method

.method public onOrientationChanged(III)V
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/android/camera/module/Camera2Module;->setOrientation(II)V

    return-void
.end method

.method public bridge synthetic onPictureTaken(LVh/e;Landroid/hardware/camera2/CaptureResult;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onPictureTakenFinished(ZJI)V
    .locals 20

    move-object/from16 v0, p0

    move/from16 v10, p1

    move-wide/from16 v11, p2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onPictureTakenFinished: succeed = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v13, "Camera2Module"

    invoke-static {v13, v1}, Lcom/android/camera/log/LogK;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    invoke-static {}, LG6/u;->i()LG6/u;

    move-result-object v1

    sget-object v2, LG6/a;->h0:LG6/a;

    filled-new-array {v2}, [LG6/a;

    move-result-object v2

    invoke-virtual {v1, v2}, LG6/u;->t([LG6/a;)J

    invoke-static {}, LG6/u;->i()LG6/u;

    move-result-object v1

    sget-object v2, LG6/v;->a:LG6/a;

    filled-new-array {v2}, [LG6/a;

    move-result-object v2

    invoke-virtual {v1, v2}, LG6/u;->t([LG6/a;)J

    const/4 v1, 0x0

    if-eqz v10, :cond_4

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/android/camera/module/Camera2Module;->announceAccessAfterPictureTakenFinished(Z)V

    invoke-static {}, Lg2/a;->h()Lt2/j;

    move-result-object v3

    iget-boolean v3, v3, Lt2/j;->m:Z

    if-eqz v3, :cond_0

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v3

    const/16 v4, 0xa3

    if-ne v3, v4, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    :goto_0
    invoke-virtual {v0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v4

    invoke-interface {v4}, Lk6/g;->z()Lx4/p;

    move-result-object v4

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v5

    check-cast v5, Lk6/a;

    iget-object v5, v5, Lk6/a;->q:Landroid/location/Location;

    if-eqz v5, :cond_1

    move v5, v3

    move v3, v2

    goto :goto_1

    :cond_1
    move v5, v3

    move v3, v1

    :goto_1
    iget-object v6, v0, Lcom/android/camera/module/Camera2Module;->mAiSceneMgr:Lm6/a;

    iget v6, v6, Lm6/a;->b:I

    iget-object v7, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v7}, Lk6/k;->S()Z

    move-result v7

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    iget v9, v0, Lcom/android/camera/module/Camera2Module;->mNumberOfFace:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move/from16 v16, v1

    const/4 v1, 0x0

    move/from16 v17, v2

    move-object v2, v4

    move v4, v6

    const/4 v6, 0x0

    move-object/from16 v18, v7

    move-object v7, v5

    move-object/from16 v5, v18

    move-wide/from16 v18, v14

    move/from16 v14, v16

    move/from16 v15, v17

    invoke-virtual/range {v0 .. v9}, Lcom/android/camera/module/y;->trackGeneralInfo(ZLx4/p;ZILjava/lang/Boolean;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Long;Ljava/lang/Integer;)V

    invoke-direct {v0}, Lcom/android/camera/module/Camera2Module;->getCaptureAlgoStatus()LCq/a;

    move-result-object v1

    sget-object v2, LCq/v;->a:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v2, "captureAlgoStatusInfo"

    invoke-static {v1, v2}, Lxv/l;->h(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lcom/xiaomi/camera/rx/CameraSchedulers;->sCameraOptScheduler:Lio/reactivex/v;

    const-string/jumbo v3, "sCameraOptScheduler"

    invoke-static {v2, v3}, Lxv/l;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, LCq/u;

    invoke-direct {v3, v1, v14}, LCq/u;-><init>(Ljava/lang/Object;I)V

    invoke-static {v2, v3}, LL4/s;->i(Lio/reactivex/v;Ljava/lang/Runnable;)Lio/reactivex/disposables/c;

    new-instance v1, Lrh/g;

    invoke-direct {v1}, Lrh/g;-><init>()V

    iput-wide v11, v1, Lrh/g;->i:J

    iput v15, v1, Lrh/g;->a:I

    iput-boolean v14, v1, Lrh/g;->b:Z

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v2

    check-cast v2, Lk6/a;

    iget-object v2, v2, Lk6/a;->q:Landroid/location/Location;

    iget-object v2, v0, Lcom/android/camera/module/Camera2Module;->mAiSceneMgr:Lm6/a;

    iget v2, v2, Lm6/a;->b:I

    iput v2, v1, Lrh/g;->c:I

    iget-object v2, v0, Lcom/android/camera/module/Camera2Module;->mNightManager:Lm6/x;

    iget v2, v2, Lm6/x;->j:I

    iput v2, v1, Lrh/g;->e:I

    iget v2, v0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v2}, Lcom/android/camera/data/data/r;->j0(I)Z

    move-result v2

    iput-boolean v2, v1, Lrh/g;->f:Z

    iget-object v2, v0, Lcom/android/camera/module/Camera2Module;->mNightManager:Lm6/x;

    invoke-virtual {v2}, Lm6/x;->g()Z

    move-result v2

    iput-boolean v2, v1, Lrh/g;->d:Z

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v2

    invoke-interface {v2}, Lk6/g;->z()Lx4/p;

    move-result-object v2

    iput-object v2, v1, Lrh/g;->g:Lx4/p;

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v2

    invoke-interface {v2}, Lk6/g;->F()Z

    move-result v2

    iput-boolean v2, v1, Lrh/g;->h:Z

    invoke-virtual {v0}, Lcom/android/camera/module/Camera2Module;->getWatermarkItem()LM1/o;

    move-result-object v2

    iput-object v2, v1, Lrh/g;->j:LM1/o;

    invoke-virtual {v0}, Lcom/android/camera/module/Camera2Module;->getJpegRotation()I

    move-result v2

    iput v2, v1, Lrh/g;->k:I

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v2

    iput v2, v1, Lrh/g;->l:I

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v2

    invoke-interface {v2}, Lk6/k;->b0()Z

    move-result v2

    iput-boolean v2, v1, Lrh/g;->m:Z

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v2

    invoke-interface {v2}, Lk6/k;->y()I

    move-result v2

    iput v2, v1, Lrh/g;->n:I

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/xiaomi/camera/effect/EffectController;->n()I

    move-result v2

    iput v2, v1, Lrh/g;->o:I

    invoke-virtual {v0, v1}, Lcom/android/camera/module/y;->trackPictureTaken(Lrh/g;)V

    invoke-virtual {v0}, Lcom/xiaomi/camera/module/PhotoBase;->getImageModuleState()Lm6/g;

    move-result-object v1

    iget-wide v1, v1, Lm6/g;->A:J

    sub-long v1, v18, v1

    sget-object v3, LG6/v;->a:LG6/a;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v4, LL7/l;->a:Ljava/util/LinkedHashMap;

    const-string v4, "captureType"

    invoke-static {v3, v4}, Lxv/l;->h(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, LL7/i;

    invoke-direct {v4, v3, v1, v2}, LL7/i;-><init>(Ljava/lang/String;J)V

    invoke-static {v4}, LL7/l;->b(Lwv/a;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mCaptureStartTime(from onShutterButtonClick start to jpegCallback finished) = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "ms"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v13, v1}, Lcom/android/camera/log/LogP;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v1

    check-cast v1, Lk6/a;

    iget-boolean v1, v1, Lk6/a;->i:Z

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v1

    check-cast v1, Lk6/a;

    iget-boolean v1, v1, Lk6/a;->n:Z

    if-nez v1, :cond_2

    iget-object v1, v0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v1}, Lk6/g;->b()Z

    move-result v1

    if-eqz v1, :cond_5

    iput-boolean v15, v0, Lcom/android/camera/module/Camera2Module;->mKeepCoverView:Z

    const-string v1, "onPictureTakenFinished: showPostCaptureAlert"

    new-array v2, v14, [Ljava/lang/Object;

    invoke-static {v13, v1, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {v0}, Lcom/android/camera/module/Camera2Module;->doLogSystemCheck()V

    goto :goto_2

    :cond_2
    invoke-virtual {v0}, Lcom/android/camera/module/Camera2Module;->doAttach()V

    goto :goto_2

    :cond_3
    invoke-virtual {v0}, Lcom/android/camera/module/Camera2Module;->handleCoverViewForNormalCapture()Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, v0, Lcom/android/camera/module/Camera2Module;->mCameraAction:Lm6/e;

    iget-boolean v2, v1, Lm6/e;->f:Z

    if-eqz v2, :cond_5

    if-nez p4, :cond_5

    iput-boolean v14, v1, Lm6/e;->f:Z

    iget-object v1, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->p0()Lv6/q;

    move-result-object v1

    invoke-interface {v1}, Lv6/q;->L()V

    goto :goto_2

    :cond_4
    move-wide/from16 v18, v14

    move v14, v1

    invoke-virtual {v0, v11, v12}, Lcom/android/camera/module/Camera2Module;->consumeWatermarkCoordinate(J)V

    const/4 v1, -0x1

    iput v1, v0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    :cond_5
    :goto_2
    invoke-virtual/range {p0 .. p1}, Lcom/android/camera/module/Camera2Module;->handledSuperNightResult(Z)V

    invoke-direct {v0, v11, v12, v10}, Lcom/android/camera/module/Camera2Module;->shouldResetStatusToIdle(JZ)Z

    move-result v1

    if-eqz v1, :cond_7

    iget-object v1, v0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    invoke-virtual {v1}, Lm6/t;->a()Lm6/t$c;

    move-result-object v2

    if-eqz v2, :cond_6

    invoke-virtual {v1}, Lm6/t;->a()Lm6/t$c;

    move-result-object v2

    const/16 v3, 0x30

    invoke-virtual {v2, v3}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-virtual {v1}, Lm6/t;->a()Lm6/t$c;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeMessages(I)V

    :cond_6
    invoke-virtual {v0}, Lcom/android/camera/module/Camera2Module;->resetStatusToIdle()V

    :cond_7
    invoke-direct {v0}, Lcom/android/camera/module/Camera2Module;->resetSuperMoonStatus()V

    iput-boolean v14, v0, Lcom/android/camera/module/Camera2Module;->mIsNeedWaitMtkQuickShotReturned:Z

    iget-object v1, v0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    invoke-static {v1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, LC3/c;

    const/16 v3, 0x8

    invoke-direct {v2, v3}, LC3/c;-><init>(I)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    invoke-virtual {v0}, Lcom/android/camera/module/Camera2Module;->doLaterReleaseIfNeed()V

    iget-wide v1, v0, Lcom/android/camera/module/Camera2Module;->mLastCaptureStartTime:J

    cmp-long v1, v1, v11

    if-eqz v1, :cond_8

    iput-wide v11, v0, Lcom/android/camera/module/Camera2Module;->mLastCaptureStartTime:J

    iget-object v1, v0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    move-wide/from16 v2, v18

    invoke-interface {v1, v2, v3}, LR6/l1;->h7(J)V

    :cond_8
    invoke-virtual {v0, v14}, Lcom/android/camera/module/Camera2Module;->setRemoteCapture(Z)V

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v0

    iput v14, v0, Lv2/E0;->G:I

    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    iget-object v0, v0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public bridge synthetic onPictureTakenImageConsumed(Landroid/media/Image;Landroid/hardware/camera2/TotalCaptureResult;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public onPreviewPixelsRead([BIILLu/c;Z)V
    .locals 4
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "!isSupportMIVI2"
        type = 0x0
    .end annotation

    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    invoke-virtual {v0}, LPe/c;->C0()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, LLu/c;->c:LLu/c;

    if-eq p4, v0, :cond_0

    sget-object v0, LLu/c;->d:LLu/c;

    if-ne p4, v0, :cond_1

    :cond_0
    invoke-super/range {p0 .. p5}, Lcom/android/camera/module/y;->onPreviewPixelsRead([BIILLu/c;Z)V

    return-void

    :cond_1
    const-string p4, "Camera2Module"

    const-string v0, "onPreviewPixelsRead E"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {p4, v0, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p5, :cond_8

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object p4

    const-class p5, Lr2/L0;

    invoke-virtual {p4, p5}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lr2/L0;

    iget p5, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {p4, p5}, Lr2/L0;->r(I)Z

    move-result p4

    if-nez p4, :cond_8

    iget-object p4, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p4}, Lk6/k;->b0()Z

    move-result p4

    const/4 p5, 0x1

    if-eqz p4, :cond_2

    iget-object p4, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p4}, Lk6/k;->T()Ll9/a;

    move-result-object p4

    if-eqz p4, :cond_2

    iget-object p4, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p4}, Lk6/k;->T()Ll9/a;

    move-result-object p4

    invoke-virtual {p4}, Ll9/a;->W()Z

    move-result p4

    if-eqz p4, :cond_2

    move p4, p5

    goto :goto_0

    :cond_2
    move p4, v1

    :goto_0
    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v0

    const-class v2, Lv2/F0;

    invoke-virtual {v0, v2}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv2/F0;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lv2/F0;->e()Z

    move-result v2

    if-eqz v2, :cond_3

    move v2, p5

    goto :goto_1

    :cond_3
    move v2, v1

    :goto_1
    if-nez p4, :cond_5

    if-nez v2, :cond_5

    if-eqz v0, :cond_4

    iput-boolean p5, v0, Lv2/F0;->k:Z

    :cond_4
    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->animateCapture()V

    :cond_5
    if-eqz v0, :cond_6

    iget-boolean p4, v0, Lv2/F0;->j:Z

    if-eqz p4, :cond_6

    goto :goto_2

    :cond_6
    const-string p4, "Camera2Module"

    const-string v2, "onPreviewPixelsRead playCameraSound"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {p4, v2, v3}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v0, :cond_7

    iput-boolean p5, v0, Lv2/F0;->j:Z

    :cond_7
    invoke-virtual {p0, v1}, Lcom/android/camera/module/Camera2Module;->playCameraSound(I)V

    :cond_8
    :goto_2
    monitor-enter p0

    :try_start_0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/camera/module/Camera2Module;->checkPreviewPixelsRead([BII)Z

    move-result p4

    if-nez p4, :cond_9

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    goto :goto_3

    :cond_9
    sget-object p4, Lio/reactivex/schedulers/a;->c:Lio/reactivex/v;

    new-instance p5, Lcom/android/camera/module/J;

    invoke-direct {p5, p0, p1, p2, p3}, Lcom/android/camera/module/J;-><init>(Lcom/android/camera/module/Camera2Module;[BII)V

    invoke-static {p4, p5}, LL4/s;->i(Lio/reactivex/v;Ljava/lang/Runnable;)Lio/reactivex/disposables/c;

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string p0, "Camera2Module"

    const-string p1, "onPreviewPixelsRead X"

    new-array p2, v1, [Ljava/lang/Object;

    invoke-static {p0, p1, p2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :goto_3
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public onShineChanged(I)V
    .locals 4

    const/16 v0, 0xc4

    if-eq p1, v0, :cond_6

    const/16 v0, 0xd4

    const/16 v1, 0x2a

    const/16 v2, 0x22

    const/16 v3, 0xd

    if-eq p1, v0, :cond_4

    const/16 v0, 0xef

    if-eq p1, v0, :cond_4

    const/16 v0, 0xf3

    if-eq p1, v0, :cond_3

    const/16 v0, 0xf4

    if-eq p1, v0, :cond_3

    const/16 v0, 0xf6

    if-eq p1, v0, :cond_1

    const/16 v0, 0xf7

    if-ne p1, v0, :cond_0

    const/16 p1, 0x88

    filled-new-array {p1}, [I

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/camera/module/y;->updatePreferenceInWorkThread([I)V

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "unknown configItem changed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    sget-boolean p1, LPe/c;->j:Z

    sget-object p1, LPe/c$b;->a:LPe/c;

    iget-object p1, p1, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {p1}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->x2()Z

    move-result p1

    const/16 v0, 0xa

    if-eqz p1, :cond_2

    filled-new-array {v3, v2, v1, v0}, [I

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/camera/module/y;->updatePreferenceInWorkThread([I)V

    return-void

    :cond_2
    filled-new-array {v3, v0}, [I

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/camera/module/y;->updatePreferenceInWorkThread([I)V

    :cond_3
    return-void

    :cond_4
    sget-boolean p1, LPe/c;->j:Z

    sget-object p1, LPe/c$b;->a:LPe/c;

    iget-object p1, p1, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {p1}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->x2()Z

    move-result p1

    if-eqz p1, :cond_5

    filled-new-array {v3, v2, v1}, [I

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/camera/module/y;->updatePreferenceInWorkThread([I)V

    return-void

    :cond_5
    filled-new-array {v3}, [I

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/camera/module/y;->updatePreferenceInWorkThread([I)V

    return-void

    :cond_6
    const/4 p1, 0x2

    filled-new-array {p1}, [I

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/camera/module/y;->updatePreferenceInWorkThread([I)V

    invoke-static {}, LR6/v0;->a()Ljava/util/Optional;

    move-result-object p0

    new-instance p1, LH4/k0;

    const/4 v0, 0x7

    invoke-direct {p1, v0}, LH4/k0;-><init>(I)V

    invoke-virtual {p0, p1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public onShutter(Ll9/x1;)V
    .locals 6

    .line 4
    iget v0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v0}, Lm6/x;->f(I)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "Camera2Module"

    if-eqz v0, :cond_0

    .line 5
    const-string p0, "onShutter: is night capture, hold on!"

    new-array p1, v1, [Ljava/lang/Object;

    invoke-static {v2, p0, p1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 6
    :cond_0
    invoke-static {}, LPe/c;->l0()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->enabledPreviewThumbnail()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p1, Ll9/x1;->b:Z

    if-nez v0, :cond_2

    .line 7
    iget-object v0, p1, Ll9/x1;->e:Lrh/a;

    if-eqz v0, :cond_1

    .line 8
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onShutter: not anchorFrame, check ButtonStatus: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2, v3, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 9
    new-instance v1, LJu/o;

    const/4 v2, 0x3

    invoke-direct {v1, v2, p0, p1}, LJu/o;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance p1, LCx/a;

    const/4 v2, 0x7

    invoke-direct {p1, p0, v2}, LCx/a;-><init>(Ljava/lang/Object;I)V

    .line 10
    invoke-static {}, Lii/d;->d()Landroid/os/Handler;

    move-result-object p0

    .line 11
    invoke-virtual {v0, v1, p1, p0}, Lrh/a;->a(Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/os/Handler;)V

    return-void

    .line 12
    :cond_1
    const-string v0, "onShutter: not anchorFrame, read pixel"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 13
    iget-object p0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {p0}, Lcom/android/camera/module/f0;->Ui()LJu/A;

    move-result-object p0

    sget-object v0, LLu/c;->a:LLu/c;

    iget-boolean p1, p1, Ll9/x1;->f:Z

    xor-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-interface {p0, v0, p1}, LJu/A;->s1(LLu/c;[Ljava/lang/Object;)V

    return-void

    .line 14
    :cond_2
    invoke-static {}, LPe/c;->l0()Z

    move-result v0

    if-nez v0, :cond_4

    iget-boolean v0, p1, Ll9/x1;->b:Z

    if-eqz v0, :cond_4

    .line 15
    iget-object v0, p1, Ll9/x1;->e:Lrh/a;

    if-eqz v0, :cond_3

    .line 16
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onShutter: anchorFrame, check ButtonStatus: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2, v3, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 17
    new-instance v1, LE1/d4;

    const/4 v2, 0x3

    invoke-direct {v1, v2, p0, p1}, LE1/d4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance p1, Lcom/android/camera/module/I;

    const/4 v2, 0x0

    invoke-direct {p1, p0, v2}, Lcom/android/camera/module/I;-><init>(Lcom/android/camera/module/Camera2Module;I)V

    .line 18
    invoke-static {}, Lii/d;->d()Landroid/os/Handler;

    move-result-object p0

    .line 19
    invoke-virtual {v0, v1, p1, p0}, Lrh/a;->a(Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/os/Handler;)V

    return-void

    .line 20
    :cond_3
    const-string v0, "onShutter: anchorFrame, normal handle"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 21
    iget-boolean v0, p1, Ll9/x1;->c:Z

    iget-boolean p1, p1, Ll9/x1;->d:Z

    invoke-virtual {p0, v0, p1}, Lcom/android/camera/module/Camera2Module;->playSoundOrReadPixel(ZZ)V

    return-void

    .line 22
    :cond_4
    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v0

    .line 23
    const-class v3, Lr2/h0;

    invoke-virtual {v0, v3}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/h0;

    const/4 v3, 0x0

    if-eqz v0, :cond_9

    .line 24
    iget-boolean v0, v0, Lr2/h0;->f:Z

    if-eqz v0, :cond_9

    .line 25
    invoke-static {}, Lcom/android/camera/data/data/r;->m0()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 26
    invoke-static {}, LPe/c;->l0()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 27
    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v0

    .line 28
    iget-boolean v0, v0, Lv2/E0;->L:Z

    if-eqz v0, :cond_5

    .line 29
    const-string v0, "onShutter: mivi2.0 not Preview thumbnail, normal handle"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 30
    iget-boolean p1, p1, Ll9/x1;->f:Z

    invoke-virtual {p0, p1}, Lcom/xiaomi/camera/module/PhotoBase;->playSoundNoPreviewThumbnail(Z)V

    return-void

    .line 31
    :cond_5
    iget-boolean v0, p1, Ll9/x1;->f:Z

    if-nez v0, :cond_8

    .line 32
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->shouldDeferShutterSoundToUltraPixelManager()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 33
    const-string p0, "onShutter: mivi2.0 non-zsl, sound handled by UltraPixelManager"

    new-array p1, v1, [Ljava/lang/Object;

    invoke-static {v2, p0, p1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 34
    :cond_6
    iget-object v0, p1, Ll9/x1;->e:Lrh/a;

    if-eqz v0, :cond_7

    .line 35
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "onShutter: mivi2.0 non-zsl, check ButtonStatus: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2, v4, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 36
    new-instance v1, Lcc/l;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p0, p1}, Lcc/l;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {}, Lii/d;->d()Landroid/os/Handler;

    move-result-object p0

    invoke-virtual {v0, v1, v3, p0}, Lrh/a;->a(Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/os/Handler;)V

    return-void

    .line 37
    :cond_7
    const-string v0, "onShutter: mivi2.0 non-zsl, play sound in onShutter"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 38
    iget-boolean p1, p1, Ll9/x1;->f:Z

    invoke-virtual {p0, p1}, Lcom/xiaomi/camera/module/PhotoBase;->playSoundNoPreviewThumbnail(Z)V

    :cond_8
    return-void

    .line 39
    :cond_9
    iget-object v0, p1, Ll9/x1;->e:Lrh/a;

    if-eqz v0, :cond_a

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "onShutter: not preview thumbnail, check ButtonStatus: "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p1, Ll9/x1;->e:Lrh/a;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 41
    new-instance v0, LWg/d;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p0, p1}, LWg/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {}, Lii/d;->d()Landroid/os/Handler;

    move-result-object p0

    invoke-virtual {v4, v0, v3, p0}, Lrh/a;->a(Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/os/Handler;)V

    return-void

    .line 42
    :cond_a
    const-string v0, "onShutter: not Preview thumbnail, normal handle"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 43
    iget-boolean p1, p1, Ll9/x1;->f:Z

    invoke-virtual {p0, p1}, Lcom/xiaomi/camera/module/PhotoBase;->playSoundNoPreviewThumbnail(Z)V

    return-void
.end method

.method public onShutter(Ll9/x1;I)V
    .locals 0

    .line 1
    invoke-super {p0, p1, p2}, Lcom/xiaomi/camera/module/PhotoBase;->onShutter(Ll9/x1;I)V

    .line 2
    invoke-direct {p0, p1, p2}, Lcom/android/camera/module/Camera2Module;->updateThumbSettingWhenShutter(Ll9/x1;I)V

    .line 3
    invoke-virtual {p0, p1}, Lcom/android/camera/module/Camera2Module;->onShutter(Ll9/x1;)V

    return-void
.end method

.method public onSingleTapUp(IIZ)V
    .locals 7

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onSingleTapUp mPaused: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v2}, Lk6/g;->s()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", loc = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "; mCamera2Device: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "; isInCountDown: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/camera/module/y;->isInCountDown()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "; getCameraState: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->w0()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "; mMultiSnapStatus: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget-boolean v2, v2, Lm6/t;->d:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "; Camera2Module: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Camera2Module"

    invoke-static {v2, v1}, Lcom/android/camera/log/Log;->v(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v1}, Lk6/g;->s()Z

    move-result v1

    if-nez v1, :cond_f

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Lcom/android/camera/module/y;->hasCameraException()Z

    move-result v1

    if-nez v1, :cond_f

    invoke-virtual {v0}, Ll9/a;->Z()Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-virtual {v0}, Ll9/a;->X()Z

    move-result v1

    if-eqz v1, :cond_f

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->w0()I

    move-result v1

    const/4 v3, 0x3

    if-eq v1, v3, :cond_f

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->w0()I

    move-result v1

    if-eqz v1, :cond_f

    invoke-virtual {p0}, Lcom/android/camera/module/y;->isInCountDown()Z

    move-result v1

    if-nez v1, :cond_f

    iget-object v1, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget-boolean v1, v1, Lm6/t;->d:Z

    if-eqz v1, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-object v1, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {v1}, LR6/l1;->isShooting()Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    const-string p0, "ignore onSingleTapUp isInTimerBurstShotting"

    new-array p1, v3, [Ljava/lang/Object;

    invoke-static {v2, p0, p1}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_1
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->p()Z

    move-result v1

    if-nez v1, :cond_2

    goto/16 :goto_4

    :cond_2
    invoke-virtual {p0, p1, p2}, Lcom/android/camera/module/y;->handleBackStackFromTapDown(II)Z

    move-result v1

    if-eqz v1, :cond_3

    goto/16 :goto_4

    :cond_3
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->tryRemoveCountDownMessage()V

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->b()Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->j()Z

    move-result v1

    if-nez v1, :cond_4

    goto/16 :goto_4

    :cond_4
    invoke-static {}, LK2/b;->U()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->getFocusRect()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v1

    if-nez v1, :cond_5

    goto/16 :goto_4

    :cond_5
    invoke-static {}, LR6/v0;->a()Ljava/util/Optional;

    move-result-object v1

    new-instance v2, LE1/l1;

    const/4 v4, 0x6

    invoke-direct {v2, v4}, LE1/l1;-><init>(I)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1, p1, p2}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {p0, v1}, Lcom/android/camera/module/y;->mapTapCoordinate(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->I()V

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    const/4 p2, 0x2

    invoke-interface {p1, p2}, Lk6/k;->B(I)V

    invoke-virtual {p0, p3, v1}, Lcom/android/camera/module/y;->handlePreviewTouchEvent(ZLandroid/graphics/Point;)V

    iget-object p1, p0, Lcom/android/camera/module/Camera2Module;->mNightManager:Lm6/x;

    iget-object p3, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p3}, Lk6/k;->c()Ll9/h;

    move-result-object p3

    invoke-virtual {v0}, Ll9/a;->B()Landroid/hardware/camera2/CaptureResult;

    move-result-object v0

    iget-object v1, p1, Lm6/x;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lyp/a;

    if-nez v1, :cond_6

    goto/16 :goto_3

    :cond_6
    invoke-interface {v1}, Lyp/a;->getCameraManager()Lk6/k;

    move-result-object v2

    invoke-static {p3}, Ll9/i;->j(Ll9/h;)I

    move-result v4

    invoke-static {}, Lv6/f;->R()Lv6/f;

    move-result-object v5

    invoke-virtual {v5}, Lv6/f;->u()I

    move-result v5

    if-ne v4, v5, :cond_7

    invoke-static {v0}, Ll9/o0;->e(Landroid/hardware/camera2/CaptureResult;)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_7

    invoke-interface {v2}, Lk6/k;->b0()Z

    move-result p3

    invoke-static {v4, p3}, LQg/c;->c(IZ)I

    move-result p3

    invoke-static {}, Lv6/f;->R()Lv6/f;

    move-result-object v2

    invoke-virtual {v2, p3}, Lv6/f;->M(I)Ll9/h;

    move-result-object p3

    :cond_7
    invoke-interface {v1}, Lyp/a;->getModuleIndex()I

    move-result v2

    invoke-static {v2, p3}, Lcom/android/camera/data/data/A;->x(ILl9/h;)I

    move-result v2

    if-eqz p3, :cond_e

    and-int/lit8 v4, v2, 0xf

    if-eqz v4, :cond_e

    invoke-static {v0}, Ll9/o0;->a(Landroid/hardware/camera2/CaptureResult;)I

    move-result v4

    sget-object v5, Lia/B0;->L:Lia/C0;

    const v6, 0xbabe

    invoke-static {v0, v5, v6}, Lia/D0;->l(Landroid/hardware/camera2/CaptureResult;Lia/C0;I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Float;

    if-eqz v4, :cond_d

    if-eqz v5, :cond_d

    if-ne v4, p2, :cond_8

    const/4 p1, 0x0

    goto :goto_2

    :cond_8
    const/4 p2, 0x1

    const/high16 v0, 0x3f800000    # 1.0f

    if-ne v4, p2, :cond_c

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v1

    iget-boolean v5, p1, Lm6/x;->g:Z

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    and-int/lit8 p3, v2, 0xf

    if-eqz p3, :cond_a

    and-int/lit16 p3, v2, 0xf0

    shr-int/lit8 p3, p3, 0x4

    const v6, 0xffff00

    and-int/2addr v6, v2

    shr-int/lit8 v6, v6, 0x8

    if-eqz v5, :cond_9

    sub-int/2addr v6, p3

    :cond_9
    int-to-float p3, v6

    cmpl-float p3, v1, p3

    if-ltz p3, :cond_a

    const/high16 p3, -0x1000000

    and-int/2addr p3, v2

    shr-int/lit8 p3, p3, 0x18

    int-to-float p3, p3

    const/high16 v1, 0x40800000    # 4.0f

    div-float/2addr p3, v1

    goto :goto_0

    :cond_a
    move p3, v0

    :goto_0
    cmpl-float v0, p3, v0

    if-eqz v0, :cond_b

    goto :goto_1

    :cond_b
    move p2, v3

    :goto_1
    iput-boolean p2, p1, Lm6/x;->g:Z

    move p1, p3

    goto :goto_2

    :cond_c
    move p1, v0

    :goto_2
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "handleSuperNightEvMapValue: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ", evMapValue: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-array p3, v3, [Ljava/lang/Object;

    const-string v0, "NightManager"

    invoke-static {v0, p2, p3}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, LR6/v0;->a()Ljava/util/Optional;

    move-result-object p2

    new-instance p3, Lm6/u;

    invoke-direct {p3, p1}, Lm6/u;-><init>(F)V

    invoke-virtual {p2, p3}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    goto :goto_3

    :cond_d
    invoke-interface {v1}, Lyp/a;->getModuleIndex()I

    move-result p1

    const/16 p3, 0xad

    if-ne p1, p3, :cond_e

    sget-object p1, Lia/B0;->Q0:Lia/C0;

    const p3, 0xdead

    invoke-static {v0, p1, p3}, Lia/D0;->l(Landroid/hardware/camera2/CaptureResult;Lia/C0;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-eqz p1, :cond_e

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, p2, :cond_e

    invoke-static {}, LR6/v0;->a()Ljava/util/Optional;

    move-result-object p1

    new-instance p2, LC4/l;

    const/16 p3, 0x10

    invoke-direct {p2, p3}, LC4/l;-><init>(I)V

    invoke-virtual {p1, p2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    :cond_e
    :goto_3
    iget-object p1, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    iget-object p2, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p2}, Lk6/k;->b()Z

    move-result p2

    if-nez p2, :cond_f

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->j()Z

    move-result p0

    if-eqz p0, :cond_f

    if-eqz p1, :cond_f

    invoke-interface {p1}, Lcom/android/camera/module/f0;->Al()LE1/P4;

    move-result-object p0

    invoke-virtual {p0}, LE1/P4;->k()V

    :cond_f
    :goto_4
    return-void
.end method

.method public onSprdNotifyNextCaptureReady()V
    .locals 3
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportSprdShotToShot"
        type = 0x2
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onSprdNotifyNextCaptureReady: mDelayTimeReturned = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/camera/module/Camera2Module;->mDelayTimeReturned:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "Camera2Module"

    invoke-static {v2, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mShutterReturned:Z

    iget-boolean v1, p0, Lcom/android/camera/module/Camera2Module;->mDelayTimeReturned:Z

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->resetStatusToIdle()V

    :cond_0
    iput-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mIsNeedWaitMtkQuickShotReturned:Z

    return-void
.end method

.method public onSurfaceTextureReleased()V
    .locals 1
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    const-string p0, "Camera2Module"

    const-string v0, "onSurfaceTextureReleased: no further preview frame will be available"

    invoke-static {p0, v0}, Lcom/android/camera/log/LogK;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onSurfaceTextureUpdated(Lj3/b;)V
    .locals 0

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->T()Ll9/a;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ll9/a;->h0()V

    :cond_0
    return-void
.end method

.method public onThumbnailClicked(Z)V
    .locals 3

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->needWaitSaveFinish()Z

    move-result v0

    const-string v1, "Camera2Module"

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const-string p0, "onThumbnailClicked: CannotGotoGallery...mWaitSaveFinish"

    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {v1, p0, p1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v0, v0, Lw6/b;->e:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mEnableShot2Gallery:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mSupportAnchorFrameAsThumbnail:Z

    if-nez v0, :cond_2

    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    invoke-virtual {v0}, LPe/c;->r1()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {}, LV6/g;->b()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "onThumbnailClicked: DoingAction.."

    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {v1, p0, p1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_2
    :goto_0
    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->isCannotGotoGallery()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "onThumbnailClicked: CannotGotoGallery..."

    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {v1, p0, p1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_3
    invoke-virtual {p0, v2, p1}, Lcom/android/camera/module/y;->gotoGallery(ZZ)V

    return-void
.end method

.method public onTiltShiftSwitched(Z)V
    .locals 3
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    invoke-static {}, Lcom/android/camera/data/data/A;->B0()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x56

    filled-new-array {v0}, [I

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/camera/module/y;->updatePreferenceInWorkThread([I)V

    :cond_0
    if-eqz p1, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/camera/module/y;->resetEvValue(Z)V

    :cond_1
    invoke-static {}, LR6/v0;->a()Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lcom/android/camera/module/H;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p0, p1}, Lcom/android/camera/module/H;-><init>(ILjava/lang/Object;Z)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public onUserInteraction()V
    .locals 3

    invoke-super {p0}, Lcom/android/camera/module/y;->onUserInteraction()V

    invoke-static {}, LR6/v0;->a()Ljava/util/Optional;

    move-result-object v0

    new-instance v1, LM9/y;

    const/16 v2, 0x9

    invoke-direct {v1, v2}, LM9/y;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isDoingAction()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/y;->keepScreenOnAwhile()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {v0}, LR6/l1;->isShooting()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/android/camera/module/y;->keepAutoHibernation()V

    :cond_1
    return-void
.end method

.method public onWaitingFocusFinished()Z
    .locals 4
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/module/y;->enableCameraControls(Z)V

    iget-object v1, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    const-string v2, "Camera2Module"

    const/4 v3, 0x0

    if-eqz v1, :cond_5

    invoke-interface {v1}, Lcom/android/camera/module/f0;->isActivityPaused()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isBlockSnap()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v1}, Lk6/g;->b()Z

    move-result v1

    if-nez v1, :cond_2

    :goto_0
    return v3

    :cond_2
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->E()I

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->shouldCheckSatFallbackState()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0, v0}, Lk6/k;->W0(Z)V

    const-string p0, "capture check: sat fallback"

    new-array v0, v3, [Ljava/lang/Object;

    invoke-static {v2, p0, v0}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v3

    :cond_3
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1, v3}, Lk6/k;->W0(Z)V

    iget-object v1, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v1}, Lk6/g;->W()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/camera/module/Camera2Module;->startNormalCapture(I)Z

    move-result p0

    if-nez p0, :cond_4

    const-string/jumbo p0, "startNormalCapture failed"

    new-array v0, v3, [Ljava/lang/Object;

    invoke-static {v2, p0, v0}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v3

    :cond_4
    return v0

    :cond_5
    :goto_1
    const-string p0, "onWaitingFocusFinished : Activity already paused, ignore!"

    new-array v0, v3, [Ljava/lang/Object;

    invoke-static {v2, p0, v0}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v3
.end method

.method public onWaitingFocusFinishedFailed()Z
    .locals 7
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "Camera2Module"

    const-string v3, "onWaitingFocusFinishedFailed: "

    invoke-static {v2, v3, v1}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->getImageModuleState()Lm6/g;

    move-result-object v1

    iget-wide v3, v1, Lm6/g;->B:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-lez v1, :cond_0

    const-string v1, "onWaitingFocusFinishedFailed: reset"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v2, v1, v0}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mCaptureButtonStatus:Lrh/a;

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->getImageModuleState()Lm6/g;

    move-result-object v1

    iget-wide v1, v1, Lm6/g;->B:J

    invoke-virtual {v0, v1, v2}, Lrh/a;->e(J)V

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->getImageModuleState()Lm6/g;

    move-result-object v0

    iput-wide v5, v0, Lm6/g;->B:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/camera/module/Camera2Module;->mCaptureButtonStatus:Lrh/a;

    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/camera/module/y;->enableCameraControls(Z)V

    return v0
.end method

.method public onWindowFocusChanged(Z)V
    .locals 3

    invoke-super {p0, p1}, Lcom/android/camera/module/y;->onWindowFocusChanged(Z)V

    const-string v0, "onWindowFocusChanged: "

    invoke-static {v0, p1}, LE1/a0;->c(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "Camera2Module"

    invoke-static {v2, v0, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {p1}, LR6/l1;->isShooting()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/y;->keepAutoHibernation()V

    :cond_0
    return-void
.end method

.method public openForShotWithWinFocus()V
    .locals 2
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    invoke-super {p0}, Lcom/android/camera/module/y;->openForShotWithWinFocus()V

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v1, v0, Lw6/b;->e:Z

    if-eqz v1, :cond_0

    iget-object v1, v0, Lw6/b;->c:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-boolean v0, v0, Lw6/b;->b:Z

    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->checkIntentAndCapture()V

    :cond_1
    return-void
.end method

.method public performKeyClicked(ILjava/lang/String;Landroid/view/KeyEvent;Z)V
    .locals 7

    const-string v0, "Camera2Module"

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0x14

    if-ne p1, v3, :cond_3

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v4

    if-nez v4, :cond_1

    invoke-static {}, LR6/d;->a()Ljava/util/Optional;

    move-result-object v4

    new-instance v5, LG6/g;

    const/4 v6, 0x3

    invoke-direct {v5, v6}, LG6/g;-><init>(I)V

    invoke-virtual {v4, v5}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v4

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v4, v5}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_0

    iput-boolean v1, p0, Lcom/android/camera/module/Camera2Module;->mVolumeKeyDownWhenSnapButtonDowned:Z

    :cond_0
    iget-boolean v4, p0, Lcom/android/camera/module/Camera2Module;->mVolumeKeyDownWhenSnapButtonDowned:Z

    goto :goto_0

    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "volume key event: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", is it down when snap button downed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, p0, Lcom/android/camera/module/Camera2Module;->mVolumeKeyDownWhenSnapButtonDowned:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v0, v4, v5}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v4, p0, Lcom/android/camera/module/Camera2Module;->mVolumeKeyDownWhenSnapButtonDowned:Z

    if-eqz v4, :cond_2

    iput-boolean v2, p0, Lcom/android/camera/module/Camera2Module;->mVolumeKeyDownWhenSnapButtonDowned:Z

    move v4, v1

    goto :goto_0

    :cond_2
    move v4, v2

    :goto_0
    if-eqz v4, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Ignore volume key events when snap button downed: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p0, p0, Lcom/android/camera/module/Camera2Module;->mVolumeKeyDownWhenSnapButtonDowned:Z

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {v0, p0, p1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_3
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->ignoreCameraKeyEvent()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v4

    invoke-interface {v4}, Lk6/g;->g()Z

    move-result v4

    if-nez v4, :cond_4

    const-string p0, "Ignore camera events"

    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {v0, p0, p1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_4
    invoke-static {}, LR6/d;->a()Ljava/util/Optional;

    move-result-object v4

    new-instance v5, Lcom/android/camera/module/F;

    const/4 v6, 0x0

    invoke-direct {v5, p4, v6}, Lcom/android/camera/module/F;-><init>(ZI)V

    invoke-virtual {v4, v5}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "performKeyClicked: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " | function "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " | pressed "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, " | repeatCount "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v0, v4, v5}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isDoingAction()Z

    move-result v0

    if-nez v0, :cond_5

    if-ne p1, v3, :cond_5

    invoke-static {}, LR6/M0;->a()Ljava/util/Optional;

    move-result-object v0

    new-instance v3, LE1/M;

    const/16 v4, 0x9

    invoke-direct {v3, v4}, LE1/M;-><init>(I)V

    invoke-virtual {v0, v3}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    :cond_5
    if-eqz p4, :cond_8

    invoke-static {}, LR6/N;->a()Ljava/util/Optional;

    move-result-object p2

    new-instance p4, LW4/b;

    const/4 v0, 0x1

    invoke-direct {p4, p3, v0}, LW4/b;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p2, p4}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p2

    sget-object p4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p2, p4}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-direct {p0, p1, p3}, Lcom/android/camera/module/Camera2Module;->performMiHandlePressed(ILandroid/view/KeyEvent;)V

    return-void

    :cond_6
    const/16 p2, 0xaa

    if-ne p1, p2, :cond_7

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p2

    if-nez p2, :cond_7

    iget-object p2, p0, Lcom/android/camera/module/Camera2Module;->mCameraAction:Lm6/e;

    const/4 p4, 0x5

    invoke-interface {p2, v1, p4}, LR6/s;->onShutterButtonFocus(ZI)V

    :cond_7
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p2

    const/4 p4, 0x3

    if-le p2, p4, :cond_d

    invoke-direct {p0, p1, p3}, Lcom/android/camera/module/Camera2Module;->isNeedBurst(ILandroid/view/KeyEvent;)Z

    move-result p2

    invoke-direct {p0, p1, p3, p2}, Lcom/android/camera/module/Camera2Module;->doKeyShutterLongPress(ILandroid/view/KeyEvent;Z)V

    return-void

    :cond_8
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object p4

    invoke-interface {p4}, Lk6/g;->g()Z

    move-result p4

    if-eqz p4, :cond_9

    iget-object p1, p0, Lcom/android/camera/module/Camera2Module;->mCameraAction:Lm6/e;

    invoke-interface {p1, v2, v2}, LR6/s;->onShutterButtonFocus(ZI)V

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object p1

    invoke-interface {p1}, Lk6/g;->g()Z

    move-result p1

    if-eqz p1, :cond_d

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object p1

    invoke-interface {p1, v2}, Lk6/g;->C(Z)V

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mCameraAction:Lm6/e;

    invoke-virtual {p0, v2}, Lm6/e;->onShutterButtonLongClickCancel(Z)V

    return-void

    :cond_9
    iget-object p4, p0, Lcom/android/camera/module/Camera2Module;->mCameraAction:Lm6/e;

    invoke-interface {p4, v1, v1}, LR6/s;->onShutterButtonFocus(ZI)V

    invoke-static {}, Lcom/xiaomi/camera/basic/Global;->getContext()Landroid/content/Context;

    move-result-object p4

    const v0, 0x7f140ff0

    invoke-virtual {p4, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_c

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object p1

    const-class p2, Lr2/L0;

    invoke-virtual {p1, p2}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lr2/L0;

    iget p2, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {p1, p2}, Lr2/L0;->r(I)Z

    move-result p1

    if-eqz p1, :cond_a

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isBlockSnap()Z

    move-result p1

    if-nez p1, :cond_a

    invoke-static {}, LR6/X0;->a()Ljava/util/Optional;

    move-result-object p1

    new-instance p2, LE1/t4;

    const/4 p3, 0x7

    invoke-direct {p2, p3}, LE1/t4;-><init>(I)V

    invoke-virtual {p1, p2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    goto :goto_1

    :cond_a
    iget p1, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {p1}, Lcom/android/camera/data/data/k;->I0(I)Z

    move-result p1

    if-eqz p1, :cond_b

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isBlockSnap()Z

    move-result p1

    if-nez p1, :cond_b

    invoke-static {}, LR6/y0;->a()Ljava/util/Optional;

    move-result-object p1

    new-instance p2, LH4/b;

    const/16 p3, 0x9

    invoke-direct {p2, p3}, LH4/b;-><init>(I)V

    invoke-virtual {p1, p2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    :cond_b
    :goto_1
    invoke-static {}, LR6/Z;->a()Ljava/util/Optional;

    move-result-object p1

    new-instance p2, LE1/M2;

    const/4 p3, 0x7

    invoke-direct {p2, p3}, LE1/M2;-><init>(I)V

    invoke-virtual {p1, p2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    iget-object p0, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    const/4 p1, 0x2

    const/16 p2, 0xa0

    invoke-interface {p0, p1, p2}, LR6/l1;->Wc(II)V

    return-void

    :cond_c
    invoke-static {}, LR6/N;->a()Ljava/util/Optional;

    move-result-object p2

    new-instance p4, LAk/r;

    const/4 v0, 0x5

    invoke-direct {p4, p3, v0}, LAk/r;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p2, p4}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p2

    sget-object p4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p2, p4}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_e

    :cond_d
    return-void

    :cond_e
    invoke-direct {p0, p1, p3}, Lcom/android/camera/module/Camera2Module;->doKeyShutterSnap(ILandroid/view/KeyEvent;)V

    return-void
.end method

.method public performKeyLongPress(IZLandroid/view/KeyEvent;Z)V
    .locals 1
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    if-nez p3, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->ignoreCameraKeyEvent()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    invoke-direct {p0, p1, p3, p4}, Lcom/android/camera/module/Camera2Module;->doKeyShutterLongPress(ILandroid/view/KeyEvent;Z)V

    return-void

    :cond_1
    iget-object p1, p0, Lcom/android/camera/module/Camera2Module;->mCameraAction:Lm6/e;

    const/4 p2, 0x0

    invoke-interface {p1, p2, p2}, LR6/s;->onShutterButtonFocus(ZI)V

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object p1

    invoke-interface {p1}, Lk6/g;->g()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object p1

    invoke-interface {p1, p2}, Lk6/g;->C(Z)V

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mCameraAction:Lm6/e;

    invoke-virtual {p0, p2}, Lm6/e;->onShutterButtonLongClickCancel(Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method public playCameraSound(I)V
    .locals 3

    invoke-static {}, LR6/l1;->a()Ljava/util/Optional;

    move-result-object v0

    new-instance v1, LX9/e5;

    const/4 v2, 0x5

    invoke-direct {v1, p0, v2}, LX9/e5;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    invoke-super {p0, p1}, Lcom/android/camera/module/y;->playCameraSound(I)V

    return-void
.end method

.method public playSoundOrReadPixel(ZZ)V
    .locals 4
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "!isSupportMIVI2"
        type = 0x0
    .end annotation

    const-string v0, "onShutter: anchor playSound "

    const-string v1, " readPixel "

    invoke-static {v0, v1, p1, p2}, LE1/b0;->b(Ljava/lang/String;Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "Camera2Module"

    invoke-static {v3, v0, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object v0, LLu/c;->a:LLu/c;

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object p1

    const-class v2, Lr2/L0;

    invoke-virtual {p1, v2}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lr2/L0;

    iget v2, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {p1, v2}, Lr2/L0;->r(I)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0, v1}, Lcom/android/camera/module/Camera2Module;->playCameraSound(I)V

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->animateCapture()V

    :cond_0
    if-eqz p2, :cond_2

    iget-object p0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {p0}, Lcom/android/camera/module/f0;->Ui()LJu/A;

    move-result-object p0

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-interface {p0, v0, p1}, LJu/A;->s1(LLu/c;[Ljava/lang/Object;)V

    return-void

    :cond_1
    if-eqz p2, :cond_2

    iget-object p0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {p0}, Lcom/android/camera/module/f0;->Ui()LJu/A;

    move-result-object p0

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-interface {p0, v0, p1}, LJu/A;->s1(LLu/c;[Ljava/lang/Object;)V

    :cond_2
    return-void
.end method

.method public prepareNormalCapture()V
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p0, v0, v0}, Lcom/android/camera/module/Camera2Module;->prepareNormalCapture(Landroid/hardware/camera2/CaptureResult;Ll9/B1$a;)V

    return-void
.end method

.method public prepareNormalCapture(Landroid/hardware/camera2/CaptureResult;Ll9/B1$a;)V
    .locals 19

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    const/16 v4, 0x9

    const/4 v5, 0x3

    .line 2
    const-string v0, "Camera2Module"

    const-string v6, "prepareNormalCapture"

    const/4 v7, 0x0

    new-array v8, v7, [Ljava/lang/Object;

    invoke-static {v0, v6, v8}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3
    invoke-virtual {v1}, Lcom/xiaomi/camera/module/PhotoBase;->getImageModuleState()Lm6/g;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    iput-wide v8, v0, Lm6/g;->A:J

    .line 4
    iget-object v0, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    invoke-virtual {v1}, Lcom/xiaomi/camera/module/PhotoBase;->getImageModuleState()Lm6/g;

    move-result-object v6

    iget-wide v8, v6, Lm6/g;->A:J

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    new-instance v6, Ljava/lang/StringBuilder;

    const-string/jumbo v10, "setCaptureTime: "

    invoke-direct {v6, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-array v10, v7, [Ljava/lang/Object;

    const-string v11, "CameraConfigManager"

    invoke-static {v11, v6, v10}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 6
    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    .line 7
    iput-wide v8, v0, Ll9/i0;->e1:J

    .line 8
    iget-object v0, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    invoke-virtual {v0}, Ll9/a;->W()Z

    move-result v0

    invoke-direct {v1, v0}, Lcom/android/camera/module/Camera2Module;->initFlashAutoStateForTrack(Z)V

    .line 9
    iget-object v0, v1, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    iget-object v6, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v6}, Lk6/k;->T()Ll9/a;

    move-result-object v6

    invoke-virtual {v6}, Ll9/a;->B()Landroid/hardware/camera2/CaptureResult;

    move-result-object v6

    sget-object v8, Ll9/p0;->a:Ljava/util/List;

    .line 10
    sget-object v8, Lia/B0;->L:Lia/C0;

    const v9, 0xbabe

    .line 11
    invoke-static {v6, v8, v9}, Lia/D0;->l(Landroid/hardware/camera2/CaptureResult;Lia/C0;I)Ljava/lang/Object;

    move-result-object v6

    .line 12
    check-cast v6, Ljava/lang/Float;

    if-nez v6, :cond_0

    const/4 v6, 0x0

    goto :goto_0

    .line 13
    :cond_0
    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    .line 14
    :goto_0
    invoke-interface {v0, v6}, Lk6/g;->j(F)V

    .line 15
    invoke-virtual {v1, v7}, Lcom/xiaomi/camera/module/PhotoBase;->setEnabledPreviewThumbnail(Z)V

    .line 16
    iget-object v0, v1, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    const/4 v6, 0x1

    .line 17
    iput v6, v0, Lm6/t;->a:I

    .line 18
    iput v7, v0, Lm6/t;->b:I

    .line 19
    iget-boolean v0, v0, Lm6/t;->d:Z

    if-nez v0, :cond_2

    .line 20
    invoke-static {}, LG6/u;->i()LG6/u;

    move-result-object v0

    .line 21
    new-instance v8, LG6/e$a;

    .line 22
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 23
    iget-object v9, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    .line 24
    invoke-interface {v9}, Lk6/k;->b0()Z

    move-result v9

    .line 25
    iput-boolean v9, v8, LG6/e$a;->a:Z

    .line 26
    iget v9, v1, Lcom/android/camera/module/y;->mModuleIndex:I

    .line 27
    iput v9, v8, LG6/e$a;->b:I

    .line 28
    iget-object v9, v1, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    .line 29
    iget-boolean v9, v9, Lm6/t;->d:Z

    .line 30
    iget-object v9, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    .line 31
    invoke-interface {v9}, Lk6/k;->T()Ll9/a;

    move-result-object v9

    invoke-virtual {v9}, Ll9/a;->W()Z

    move-result v9

    .line 32
    iput-boolean v9, v8, LG6/e$a;->c:Z

    .line 33
    iget-object v9, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    .line 34
    invoke-interface {v9}, Lk6/k;->T()Ll9/a;

    move-result-object v9

    invoke-virtual {v9}, Ll9/a;->t()Ll9/i0;

    move-result-object v9

    .line 35
    iget-object v9, v9, Ll9/i0;->Q0:Ldv/c;

    .line 36
    invoke-virtual {v9}, Ldv/c;->a()Z

    move-result v9

    .line 37
    iput-boolean v9, v8, LG6/e$a;->d:Z

    .line 38
    invoke-static {}, Lcom/android/camera/data/data/I;->W()Z

    move-result v9

    if-eqz v9, :cond_1

    iget-object v9, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v9}, Lk6/k;->T()Ll9/a;

    move-result-object v9

    if-eqz v9, :cond_1

    iget-object v9, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v9}, Lk6/k;->T()Ll9/a;

    move-result-object v9

    invoke-virtual {v9}, Ll9/a;->W()Z

    move-result v9

    if-nez v9, :cond_1

    move v9, v6

    goto :goto_1

    :cond_1
    move v9, v7

    .line 39
    :goto_1
    iput-boolean v9, v8, LG6/e$a;->e:Z

    .line 40
    new-instance v9, LG6/e;

    invoke-direct {v9, v8}, LG6/e;-><init>(LG6/e$a;)V

    .line 41
    invoke-static {v9}, LG6/v;->a(LG6/e;)LG6/a;

    move-result-object v8

    sput-object v8, LG6/v;->a:LG6/a;

    .line 42
    invoke-virtual {v0, v8}, LG6/u;->s(LG6/a;)V

    .line 43
    :cond_2
    invoke-virtual {v1}, Lcom/xiaomi/camera/module/PhotoBase;->getImageModuleState()Lm6/g;

    move-result-object v0

    iget-wide v8, v0, Lm6/g;->A:J

    iput-wide v8, v1, Lcom/android/camera/module/Camera2Module;->mLastCaptureTime:J

    .line 44
    iget-object v8, v1, Lcom/android/camera/module/Camera2Module;->mMateDataParserLock:Ljava/lang/Object;

    monitor-enter v8

    .line 45
    :try_start_0
    iget-object v0, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0, v5}, Lk6/k;->B(I)V

    .line 46
    monitor-exit v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 47
    iget-object v0, v1, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    .line 48
    iget-boolean v0, v0, Lm6/t;->d:Z

    if-nez v0, :cond_3

    .line 49
    invoke-virtual {v1}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v0

    invoke-static {v0}, Lx7/j;->M(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 50
    iget-object v0, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    invoke-virtual {v0, v6}, Ll9/h0;->N(Z)V

    .line 51
    invoke-static {}, LE1/u0;->a()LE1/u0;

    move-result-object v0

    .line 52
    iget-object v8, v0, LE1/u0;->g:LE1/t0;

    .line 53
    iget-object v0, v0, LE1/u0;->f:LMr/X;

    invoke-virtual {v0, v8}, LMr/X;->a(Ljava/lang/Object;)V

    .line 54
    :cond_3
    iget-object v0, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    invoke-virtual {v1}, Lcom/android/camera/module/Camera2Module;->getJpegRotation()I

    move-result v8

    .line 55
    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    .line 56
    invoke-virtual {v0, v8}, Ll9/i0;->u(I)V

    .line 57
    iget-object v0, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v8

    sget-object v0, LX1/v;->a:LX1/v$a;

    .line 58
    sget-boolean v0, LX1/v;->l:Z

    const-wide/16 v9, 0x0

    if-eqz v0, :cond_8

    .line 59
    sget-object v0, LX1/v;->k:LX1/v$b;

    .line 60
    sget-boolean v11, LX1/v;->f:Z

    .line 61
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    .line 62
    :try_start_1
    const-string v13, "reg"

    invoke-virtual {v12, v13, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    if-nez v11, :cond_4

    move-wide v15, v9

    goto/16 :goto_5

    .line 63
    :cond_4
    sget-wide v13, LX1/v;->c:J

    cmp-long v11, v13, v9

    if-ltz v11, :cond_5

    .line 64
    const-string v11, "fot"

    invoke-virtual {v12, v11, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    goto :goto_2

    :catch_0
    move-exception v0

    move-wide v15, v9

    goto :goto_4

    .line 65
    :cond_5
    :goto_2
    const-string/jumbo v11, "tilt"

    sget v13, LX1/v;->j:F

    const/16 v14, 0xa

    int-to-float v14, v14

    mul-float/2addr v13, v14

    invoke-static {v13}, LA3/j;->E(F)I

    move-result v13
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    move-wide v15, v9

    int-to-double v9, v13

    const-wide/high16 v17, 0x4024000000000000L    # 10.0

    div-double v9, v9, v17

    :try_start_2
    invoke-virtual {v12, v11, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 66
    sget v9, LX1/v;->g:F

    sget v10, LX1/v;->g:F

    mul-float/2addr v9, v10

    sget v10, LX1/v;->h:F

    sget v11, LX1/v;->h:F

    mul-float/2addr v10, v11

    add-float/2addr v10, v9

    sget v9, LX1/v;->i:F

    sget v11, LX1/v;->i:F

    mul-float/2addr v9, v11

    add-float/2addr v9, v10

    float-to-double v9, v9

    invoke-static {v9, v10}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v9

    double-to-float v9, v9

    .line 67
    const-string v10, "acc"

    mul-float/2addr v9, v14

    invoke-static {v9}, LA3/j;->E(F)I

    move-result v9

    int-to-double v13, v9

    div-double v13, v13, v17

    invoke-virtual {v12, v10, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 68
    const-string/jumbo v9, "stuck"

    .line 69
    iget-boolean v10, v0, LX1/v$b;->b:Z

    .line 70
    invoke-virtual {v12, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 71
    iget-boolean v9, v0, LX1/v$b;->b:Z

    if-eqz v9, :cond_7

    .line 72
    const-string/jumbo v9, "type"

    .line 73
    iget-object v0, v0, LX1/v$b;->e:LX1/v$d;

    .line 74
    sget-object v10, LX1/v$d;->b:LX1/v$d;

    if-ne v0, v10, :cond_6

    const-string v0, "MAG"

    goto :goto_3

    :catch_1
    move-exception v0

    goto :goto_4

    :cond_6
    const-string v0, "IDT"

    .line 75
    :goto_3
    invoke-virtual {v12, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_5

    .line 76
    :goto_4
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v9, "[OrientationTrace] toJson error: "

    .line 77
    invoke-static {v9, v0}, LAt/a;->g(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 78
    new-array v9, v7, [Ljava/lang/Object;

    const-string v10, "SensorDiagnostics"

    invoke-static {v10, v0, v9}, Lcom/android/camera/log/Log;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 79
    :cond_7
    :goto_5
    invoke-virtual {v12}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v9, "toString(...)"

    invoke-static {v0, v9}, Lxv/l;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object v0, LX1/v;->m:Ljava/lang/String;

    .line 80
    sput-boolean v7, LX1/v;->l:Z

    goto :goto_6

    :cond_8
    move-wide v15, v9

    .line 81
    :goto_6
    sget-object v0, LX1/v;->m:Ljava/lang/String;

    .line 82
    iget-object v8, v8, Ll9/h0;->a:Ll9/i0;

    .line 83
    iput-object v0, v8, Ll9/i0;->V:Ljava/lang/String;

    .line 84
    invoke-static {}, LR6/Z;->a()Ljava/util/Optional;

    move-result-object v0

    new-instance v8, LQ4/u;

    const/16 v9, 0x8

    invoke-direct {v8, v1, v9}, LQ4/u;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v8}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 85
    const-string v0, "Camera2Module"

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "[OrientationTrace] prepareNormalCapture: mOrientation = "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v9, v1, Lcom/android/camera/module/y;->mAppStateMgr:Lk6/b;

    .line 86
    check-cast v9, Lk6/a;

    .line 87
    iget v9, v9, Lk6/a;->c:I

    .line 88
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ", shootOrientation="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v1, Lcom/android/camera/module/y;->mAppStateMgr:Lk6/b;

    .line 89
    check-cast v9, Lk6/a;

    .line 90
    iget v9, v9, Lk6/a;->p:I

    .line 91
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ", jpegRotation = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    .line 92
    invoke-interface {v9}, Lk6/k;->K0()Ll9/h0;

    move-result-object v9

    .line 93
    iget-object v9, v9, Ll9/h0;->a:Ll9/i0;

    .line 94
    iget v9, v9, Ll9/i0;->S:I

    .line 95
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-array v9, v7, [Ljava/lang/Object;

    .line 96
    invoke-static {v0, v8, v9}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 97
    invoke-virtual {v1}, Lcom/android/camera/module/Camera2Module;->updateLocation()Landroid/location/Location;

    move-result-object v0

    .line 98
    iget-object v8, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v8}, Lk6/k;->K0()Ll9/h0;

    move-result-object v8

    .line 99
    iget-object v8, v8, Ll9/h0;->a:Ll9/i0;

    .line 100
    iput-object v0, v8, Ll9/i0;->a:Landroid/location/Location;

    .line 101
    invoke-virtual {v1}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v8

    check-cast v8, Lk6/a;

    .line 102
    iput-object v0, v8, Lk6/a;->q:Landroid/location/Location;

    .line 103
    invoke-static {}, LR6/v0;->a()Ljava/util/Optional;

    move-result-object v0

    .line 104
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v8

    const/16 v9, 0xaf

    const/4 v10, 0x0

    if-eqz v8, :cond_a

    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, LR6/v0;

    invoke-interface {v8}, LR6/v0;->dh()Z

    move-result v8

    if-eqz v8, :cond_a

    .line 105
    iget-object v8, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v8}, Lk6/k;->K0()Ll9/h0;

    move-result-object v8

    .line 106
    iget-object v8, v8, Ll9/h0;->a:Ll9/i0;

    .line 107
    iput-boolean v6, v8, Ll9/i0;->B2:Z

    .line 108
    new-instance v8, LA9/G;

    invoke-direct {v8, v1, v5}, LA9/G;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v8}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Landroid/graphics/RectF;

    .line 109
    invoke-static {v5}, LYf/c;->b([Landroid/graphics/RectF;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v1, Lcom/android/camera/module/Camera2Module;->mDebugFaceInfos:Ljava/lang/String;

    if-eqz v5, :cond_9

    .line 110
    array-length v5, v5

    iput v5, v1, Lcom/android/camera/module/Camera2Module;->mNumberOfFace:I

    .line 111
    :cond_9
    iget v5, v1, Lcom/android/camera/module/y;->mModuleIndex:I

    if-ne v5, v9, :cond_b

    invoke-static {}, Lcom/android/camera/data/data/k;->r0()V

    goto :goto_7

    .line 112
    :cond_a
    iget-object v5, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v5}, Lk6/k;->K0()Ll9/h0;

    move-result-object v5

    .line 113
    iget-object v5, v5, Ll9/h0;->a:Ll9/i0;

    .line 114
    iput-boolean v7, v5, Ll9/i0;->B2:Z

    .line 115
    iput-object v10, v1, Lcom/android/camera/module/Camera2Module;->mDebugFaceInfos:Ljava/lang/String;

    .line 116
    iput v7, v1, Lcom/android/camera/module/Camera2Module;->mNumberOfFace:I

    .line 117
    :cond_b
    :goto_7
    iget-object v5, v1, Lcom/android/camera/module/Camera2Module;->mDebugFaceInfos:Ljava/lang/String;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_c

    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v5

    if-eqz v5, :cond_c

    .line 118
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LR6/v0;

    iget-object v5, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v5}, Lk6/k;->D()Landroid/util/Size;

    move-result-object v5

    invoke-interface {v0, v5}, LR6/v0;->Xp(Landroid/util/Size;)[Landroid/graphics/RectF;

    move-result-object v0

    .line 119
    invoke-static {v0}, LYf/c;->b([Landroid/graphics/RectF;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/android/camera/module/Camera2Module;->mDebugFaceInfos:Ljava/lang/String;

    .line 120
    :cond_c
    iget v0, v1, Lcom/android/camera/module/y;->mModuleIndex:I

    if-ne v0, v9, :cond_d

    invoke-static {}, Lcom/android/camera/data/data/k;->r0()V

    .line 121
    :cond_d
    const-string v0, ""

    iput-object v0, v1, Lcom/android/camera/module/Camera2Module;->mAiCompositionInfo:Ljava/lang/String;

    .line 122
    iput-boolean v7, v1, Lcom/android/camera/module/Camera2Module;->mUpscaleImageWithSR:Z

    .line 123
    iget-object v0, v1, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    .line 124
    iget-boolean v0, v0, Lm6/t;->d:Z

    if-nez v0, :cond_e

    .line 125
    iget-object v0, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    invoke-virtual {v0}, Ll9/a;->B()Landroid/hardware/camera2/CaptureResult;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/camera/module/Camera2Module;->shouldDoQCFA(Landroid/hardware/camera2/CaptureResult;)Z

    move-result v0

    .line 126
    const-string v5, "Camera2Module"

    const-string v8, "prepareNormalCapture: qcfa = "

    .line 127
    invoke-static {v8, v0}, LE1/a0;->c(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v8

    .line 128
    new-array v10, v7, [Ljava/lang/Object;

    invoke-static {v5, v8, v10}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_8

    :cond_e
    move v0, v7

    .line 129
    :goto_8
    iget-object v5, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v5}, Lk6/k;->T()Ll9/a;

    move-result-object v5

    invoke-virtual {v5}, Ll9/a;->t()Ll9/i0;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 130
    const-string/jumbo v5, "setLockedAlgoSize: null"

    new-array v8, v7, [Ljava/lang/Object;

    const-string v10, "CameraConfigs"

    invoke-static {v10, v5, v8}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 131
    iget-object v5, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v5}, Lk6/k;->T()Ll9/a;

    move-result-object v5

    invoke-virtual {v5}, Ll9/a;->t()Ll9/i0;

    move-result-object v5

    .line 132
    iput-boolean v0, v5, Ll9/i0;->c3:Z

    .line 133
    iget-object v0, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    iget-object v5, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    .line 134
    invoke-interface {v5}, Lk6/k;->T()Ll9/a;

    move-result-object v5

    invoke-virtual {v5}, Ll9/a;->B()Landroid/hardware/camera2/CaptureResult;

    move-result-object v5

    .line 135
    sget-boolean v8, Ll9/o0;->a:Z

    if-eqz v0, :cond_11

    .line 136
    sget-object v8, Lia/B0;->s2:Lia/C0;

    invoke-virtual {v8}, Lia/C0;->b()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ll9/h;->S0(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_9

    :cond_f
    const v0, 0xdead

    .line 137
    invoke-static {v5, v8, v0}, Lia/D0;->l(Landroid/hardware/camera2/CaptureResult;Lia/C0;I)Ljava/lang/Object;

    move-result-object v0

    .line 138
    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_10

    const/4 v0, -0x1

    .line 139
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 140
    :cond_10
    const-string v5, "remosaicDetectMode: "

    .line 141
    invoke-static {v5, v0}, LE1/R2;->d(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object v0

    .line 142
    new-array v5, v7, [Ljava/lang/Object;

    const-string v8, "CaptureResultParser"

    invoke-static {v8, v0, v5}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 143
    :cond_11
    :goto_9
    invoke-static {}, Lcom/android/camera/data/data/w;->k()V

    .line 144
    invoke-static {}, Lcom/android/camera/data/data/w;->e()V

    if-eqz v2, :cond_16

    if-eqz v3, :cond_16

    .line 145
    invoke-virtual {v1}, Lcom/android/camera/module/Camera2Module;->getImageCameraMgr()Lm6/f;

    move-result-object v0

    .line 146
    iget-object v0, v0, Lk6/e;->a:Ll9/a;

    .line 147
    invoke-virtual {v0}, Ll9/a;->t()Ll9/i0;

    move-result-object v0

    .line 148
    iget v0, v0, Ll9/i0;->j0:I

    .line 149
    sget-object v5, Landroid/hardware/camera2/CaptureResult;->CONTROL_AE_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v2, v5}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    .line 150
    sget-object v8, Landroid/hardware/camera2/CaptureResult;->FLASH_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v2, v8}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    if-eq v6, v0, :cond_13

    .line 151
    invoke-virtual {v1}, Lcom/android/camera/module/Camera2Module;->getImageCameraMgr()Lm6/f;

    move-result-object v10

    .line 152
    iget-object v10, v10, Lk6/e;->a:Ll9/a;

    .line 153
    invoke-virtual {v10, v5, v0}, Ll9/a;->V(Ljava/lang/Integer;I)Z

    move-result v10

    if-eqz v10, :cond_12

    goto :goto_a

    :cond_12
    move v10, v7

    goto :goto_b

    :cond_13
    :goto_a
    move v10, v6

    :goto_b
    iput-boolean v10, v3, Ll9/B1$a;->G:Z

    if-nez v10, :cond_15

    .line 154
    invoke-direct {v1, v0, v5, v8}, Lcom/android/camera/module/Camera2Module;->isFlashFired(ILjava/lang/Integer;Ljava/lang/Integer;)Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_c

    :cond_14
    move v0, v7

    goto :goto_d

    :cond_15
    :goto_c
    move v0, v6

    :goto_d
    iput-boolean v0, v3, Ll9/B1$a;->H:Z

    .line 155
    invoke-virtual {v2}, Landroid/hardware/camera2/CaptureResult;->getFrameNumber()J

    move-result-wide v10

    iput-wide v10, v3, Ll9/B1$a;->N:J

    .line 156
    const-string v0, "Camera2Module"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v8, "prepareNormalCapture: isNeedFlashOn = "

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v8, v3, Ll9/B1$a;->H:Z

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-array v8, v7, [Ljava/lang/Object;

    invoke-static {v0, v5, v8}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 157
    :cond_16
    iget-boolean v0, v1, Lcom/android/camera/module/Camera2Module;->mSupportAnchorFrameAsThumbnail:Z

    iput-boolean v0, v1, Lcom/android/camera/module/Camera2Module;->mSupportAnchorFrame:Z

    .line 158
    iget-object v0, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    invoke-direct {v1}, Lcom/android/camera/module/Camera2Module;->updateAnchorFramePreview()Z

    move-result v5

    .line 159
    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    .line 160
    iput-boolean v5, v0, Ll9/i0;->L2:Z

    .line 161
    invoke-virtual/range {p0 .. p2}, Lcom/android/camera/module/Camera2Module;->updateDepthExpand(Landroid/hardware/camera2/CaptureResult;Ll9/B1$a;)V

    .line 162
    iget-object v0, v1, Lcom/android/camera/module/Camera2Module;->mNightManager:Lm6/x;

    iget-object v5, v1, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 163
    sget-object v5, LMp/g$c;->a:LMp/g;

    .line 164
    invoke-virtual {v5}, LMp/g;->a()LMp/g$b;

    move-result-object v5

    invoke-static {v5}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v5

    new-instance v8, LE1/h;

    invoke-direct {v8, v4}, LE1/h;-><init>(I)V

    .line 165
    invoke-virtual {v5, v8}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v5

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 166
    invoke-virtual {v0, v2, v3}, Lm6/x;->l(Landroid/hardware/camera2/CaptureResult;Ll9/B1$a;)V

    .line 167
    iget-object v0, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    invoke-virtual {v1}, Lcom/android/camera/module/Camera2Module;->isFrontMirror()Z

    move-result v5

    .line 168
    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    .line 169
    iput-boolean v5, v0, Ll9/i0;->v1:Z

    .line 170
    invoke-virtual {v1}, Lcom/android/camera/module/Camera2Module;->updateBeauty()V

    .line 171
    invoke-direct {v1}, Lcom/android/camera/module/Camera2Module;->updateHdrDegradeMFNR()V

    .line 172
    invoke-direct {v1}, Lcom/android/camera/module/Camera2Module;->updateSRAndMFNR()V

    .line 173
    invoke-direct/range {p0 .. p2}, Lcom/android/camera/module/Camera2Module;->updateShotDetermine(Landroid/hardware/camera2/CaptureResult;Ll9/B1$a;)V

    .line 174
    invoke-virtual {v1}, Lcom/android/camera/module/Camera2Module;->updateStyleLoadAndUse()V

    .line 175
    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/camera/effect/EffectController;->n()I

    move-result v0

    .line 176
    invoke-virtual {v1}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v5

    invoke-interface {v5}, Lk6/g;->k()I

    move-result v5

    if-eq v5, v0, :cond_17

    .line 177
    invoke-direct {v1, v0}, Lcom/android/camera/module/Camera2Module;->checkEffectIdForHdrColorRep(I)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 178
    invoke-virtual {v1}, Lcom/android/camera/module/Camera2Module;->updateFilter()V

    .line 179
    :cond_17
    iget-object v0, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->b1()V

    .line 180
    invoke-virtual {v1}, Lcom/android/camera/module/Camera2Module;->updateRawCapture()V

    .line 181
    sget-object v0, LPe/c$b;->a:LPe/c;

    .line 182
    iget-object v5, v0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    .line 183
    invoke-virtual {v5}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->b()Z

    .line 184
    iget-object v5, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v5}, Lk6/k;->T()Ll9/a;

    move-result-object v5

    invoke-virtual {v5}, Ll9/a;->t()Ll9/i0;

    move-result-object v5

    .line 185
    iget v5, v5, Ll9/i0;->b1:I

    .line 186
    invoke-virtual {v1}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v8

    invoke-static {v8}, Lcom/android/camera/data/data/r;->U(I)Z

    move-result v8

    if-eqz v8, :cond_18

    invoke-static {v5}, LMr/K;->c(I)Z

    move-result v5

    if-eqz v5, :cond_18

    const/16 v5, 0x100

    goto :goto_e

    .line 187
    :cond_18
    iget-object v5, v1, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget v5, v5, Lm6/m;->D:I

    .line 188
    :goto_e
    iget-object v8, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v8}, Lk6/k;->K0()Ll9/h0;

    move-result-object v8

    .line 189
    iget-object v8, v8, Ll9/h0;->a:Ll9/i0;

    .line 190
    iput v5, v8, Ll9/i0;->Y:I

    .line 191
    invoke-static {}, Lcom/android/camera/data/data/w;->k()V

    if-eqz v3, :cond_19

    .line 192
    iput v5, v3, Ll9/B1$a;->m:I

    .line 193
    :cond_19
    invoke-virtual {v1}, Lcom/android/camera/module/Camera2Module;->generatePhotoTitle()Ljava/lang/String;

    move-result-object v8

    .line 194
    const-string v10, "Camera2Module"

    const-string v11, "prepareNormalCapture title = "

    const-string v12, ", outputPictureFormat: 0x"

    .line 195
    invoke-static {v11, v8, v12}, LE1/I3;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 196
    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lcom/android/camera/log/LogK;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    filled-new-array {v8, v10}, [Ljava/lang/Object;

    move-result-object v10

    const/16 v11, 0x17

    invoke-static {v11, v10}, LQh/h;->l(I[Ljava/lang/Object;)V

    .line 198
    invoke-static {v5}, LSa/b;->c(I)Z

    move-result v5

    invoke-static {v8, v5}, Ll7/P;->e(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v5

    .line 199
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 200
    invoke-static {v8}, Lsv/i;->F(Ljava/io/File;)Ljava/lang/String;

    move-result-object v8

    .line 201
    invoke-static {v8}, Ll7/P;->v(Ljava/lang/String;)Z

    move-result v8

    .line 202
    iget-object v10, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v10}, Lk6/k;->K0()Ll9/h0;

    move-result-object v10

    invoke-direct {v1}, Lcom/android/camera/module/Camera2Module;->isParallel()Z

    move-result v11

    invoke-direct {v1}, Lcom/android/camera/module/Camera2Module;->isRefuseOffer()Z

    move-result v12

    invoke-virtual {v10, v5, v11, v12, v8}, Ll9/h0;->X(Ljava/lang/String;ZZZ)V

    .line 203
    invoke-virtual {v1}, Lcom/android/camera/module/Camera2Module;->enablePreviewAsThumbnail()Z

    move-result v5

    if-eqz v5, :cond_1c

    iget-object v5, v1, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {v5}, LE1/h4;->a()Z

    move-result v5

    if-eqz v5, :cond_1a

    goto :goto_10

    .line 204
    :cond_1a
    invoke-static {}, LPe/c;->V()Z

    move-result v5

    if-eqz v5, :cond_1b

    .line 205
    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object v5

    .line 206
    const-string v8, "pref_camera_quick_shot_anim_enable_key"

    invoke-virtual {v5, v8, v6}, LXh/a;->h(Ljava/lang/String;Z)Z

    move-result v5

    goto :goto_f

    :cond_1b
    move v5, v7

    .line 207
    :goto_f
    iput-boolean v5, v1, Lcom/android/camera/module/Camera2Module;->mQuickShotAnimateEnable:Z

    goto :goto_11

    .line 208
    :cond_1c
    :goto_10
    iput-boolean v7, v1, Lcom/android/camera/module/Camera2Module;->mQuickShotAnimateEnable:Z

    .line 209
    :goto_11
    const-string v5, "Camera2Module"

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, "mQuickShotAnimateEnable: "

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v10, v1, Lcom/android/camera/module/Camera2Module;->mQuickShotAnimateEnable:Z

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-array v10, v7, [Ljava/lang/Object;

    invoke-static {v5, v8, v10}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 210
    invoke-direct {v1}, Lcom/android/camera/module/Camera2Module;->setPictureOrientation()V

    .line 211
    invoke-direct {v1}, Lcom/android/camera/module/Camera2Module;->updateJpegQuality()V

    .line 212
    invoke-direct {v1}, Lcom/android/camera/module/Camera2Module;->updateAlgorithmName()V

    .line 213
    iget-object v5, v1, Lcom/android/camera/module/Camera2Module;->mNightManager:Lm6/x;

    invoke-virtual {v5, v2, v3, v7}, Lm6/x;->h(Landroid/hardware/camera2/CaptureResult;Ll9/B1$a;Z)V

    .line 214
    invoke-direct {v1, v3}, Lcom/android/camera/module/Camera2Module;->prepareQuickShotStatus(Ll9/B1$a;)V

    .line 215
    invoke-direct {v1, v3}, Lcom/android/camera/module/Camera2Module;->prepareNoParallelQuickShotStatus(Ll9/B1$a;)V

    .line 216
    invoke-virtual {v1}, Lcom/android/camera/module/Camera2Module;->isNeedDelaySound()Z

    move-result v2

    iput-boolean v2, v1, Lcom/android/camera/module/Camera2Module;->mNeedDelaySoundForCapture:Z

    if-eqz v2, :cond_1e

    .line 217
    iget v2, v1, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v5, 0xbf

    if-eq v2, v5, :cond_1d

    if-eqz v3, :cond_1d

    iget-boolean v2, v3, Ll9/B1$a;->G:Z

    if-eqz v2, :cond_1d

    iget-object v2, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    .line 218
    invoke-interface {v2}, Lk6/k;->c()Ll9/h;

    move-result-object v2

    invoke-static {v2}, Ll9/i;->n3(Ll9/h;)Z

    move-result v2

    if-nez v2, :cond_1e

    .line 219
    :cond_1d
    const-string v2, "Camera2Module"

    const-string v8, "Need playCameraSound for capture audio"

    new-array v10, v7, [Ljava/lang/Object;

    invoke-static {v2, v8, v10}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 220
    invoke-virtual {v1, v4}, Lcom/android/camera/module/Camera2Module;->playCameraSound(I)V

    .line 221
    iget v2, v1, Lcom/android/camera/module/y;->mModuleIndex:I

    if-eq v2, v5, :cond_1e

    if-eq v2, v9, :cond_1e

    .line 222
    iget-object v2, v1, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    new-instance v4, LE1/J2;

    const/4 v5, 0x5

    invoke-direct {v4, v1, v5}, LE1/J2;-><init>(Ljava/lang/Object;I)V

    const-wide/16 v8, 0x190

    invoke-virtual {v2, v4, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 223
    :cond_1e
    iget-object v0, v0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    .line 224
    invoke-virtual {v0}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->o4()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 225
    invoke-virtual {v1}, Lcom/xiaomi/camera/module/PhotoBase;->getImageModuleState()Lm6/g;

    move-result-object v0

    iget-wide v4, v0, Lm6/g;->B:J

    cmp-long v0, v4, v15

    if-gtz v0, :cond_1f

    goto :goto_12

    .line 226
    :cond_1f
    iget-object v0, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    .line 227
    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    .line 228
    iput-boolean v7, v0, Ll9/i0;->x2:Z

    goto :goto_13

    .line 229
    :cond_20
    :goto_12
    invoke-direct {v1, v6}, Lcom/android/camera/module/Camera2Module;->checkMoreFrameCaptureLockAFAE(Z)V

    .line 230
    :goto_13
    iget-object v0, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    invoke-virtual {v0}, Ll9/a;->t()Ll9/i0;

    move-result-object v0

    iget-object v2, v1, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget-object v2, v2, Lm6/m;->B:Landroid/util/Size;

    invoke-virtual {v0, v2}, Ll9/i0;->v(Landroid/util/Size;)V

    .line 231
    invoke-virtual {v1}, Lcom/android/camera/module/Camera2Module;->getImageCameraMgr()Lm6/f;

    move-result-object v0

    iput-boolean v7, v0, Lm6/f;->Q:Z

    .line 232
    iget-object v0, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    .line 233
    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    .line 234
    iget-object v2, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2, v3}, Lk6/k;->G0(Ll9/B1$a;)Z

    move-result v2

    .line 235
    iput-boolean v2, v0, Ll9/i0;->t3:Z

    .line 236
    iget-object v0, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    .line 237
    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    .line 238
    iget-object v2, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->t()Z

    move-result v2

    .line 239
    iput-boolean v2, v0, Ll9/i0;->u3:Z

    .line 240
    iget-object v0, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    .line 241
    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    .line 242
    invoke-direct {v1}, Lcom/android/camera/module/Camera2Module;->calcScreenFiredDelayTime()I

    move-result v2

    .line 243
    iput v2, v0, Ll9/i0;->D3:I

    .line 244
    invoke-direct {v1}, Lcom/android/camera/module/Camera2Module;->isNeedColorLight()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 245
    const-string v0, "Camera2Module"

    const-string/jumbo v2, "setColorLight: need colorLight"

    new-array v3, v7, [Ljava/lang/Object;

    invoke-static {v0, v2, v3}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 246
    iget-object v0, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    .line 247
    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    .line 248
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 249
    const-string/jumbo v1, "setNeedColorLight:true"

    new-array v2, v7, [Ljava/lang/Object;

    const-string v3, "CameraConfigs"

    invoke-static {v3, v1, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 250
    iput-boolean v6, v0, Ll9/i0;->B3:Z

    goto :goto_14

    .line 251
    :cond_21
    iget-object v0, v1, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    .line 252
    iget-object v0, v0, Ll9/h0;->a:Ll9/i0;

    .line 253
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 254
    const-string/jumbo v1, "setNeedColorLight:false"

    new-array v2, v7, [Ljava/lang/Object;

    const-string v3, "CameraConfigs"

    invoke-static {v3, v1, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 255
    iput-boolean v7, v0, Ll9/i0;->B3:Z

    :goto_14
    return-void

    :catchall_0
    move-exception v0

    .line 256
    :try_start_3
    monitor-exit v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method public registerProtocol()V
    .locals 6

    invoke-super {p0}, Lcom/android/camera/module/y;->registerProtocol()V

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mCameraAction:Lm6/e;

    invoke-virtual {v0}, Lm6/e;->registerProtocol()V

    iget-object v0, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {v0}, LO6/a;->registerProtocol()V

    sget-object v0, LO6/i$a;->a:LO6/i;

    const-class v1, LR6/b1;

    invoke-virtual {v0, v1, p0}, LO6/i;->a(Ljava/lang/Class;LO6/a;)V

    const-class v1, LR6/M;

    invoke-virtual {v0, v1, p0}, LO6/i;->a(Ljava/lang/Class;LO6/a;)V

    const-class v1, LR6/n0;

    invoke-virtual {v0, v1, p0}, LO6/i;->a(Ljava/lang/Class;LO6/a;)V

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mTopConfigImpl:LR6/q1;

    invoke-interface {v0}, LO6/a;->registerProtocol()V

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleCallback()Lcom/android/camera/module/f0;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/module/f0;->Nc()Lq6/b;

    move-result-object p0

    const-class v2, LR6/D0;

    const-class v3, LR6/O0;

    const-class v0, LR6/E;

    const-class v1, LR6/S;

    const-class v4, LR6/X0;

    const-class v5, LR6/b;

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0, v0}, Lq6/b;->d([Ljava/lang/Class;)V

    return-void
.end method

.method public requireRaw(I)Z
    .locals 2

    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    invoke-virtual {v0}, LPe/c;->P2()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->supportMTKMFNRAlgo()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, LPe/c;->U2()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v0}, LPe/c;->f0()Z

    move-result v0

    if-nez v0, :cond_3

    :cond_0
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->supportMTKHDRReprocess()Z

    move-result p0

    if-nez p0, :cond_3

    invoke-static {}, Lcom/android/camera/data/data/w;->e()V

    and-int/lit8 p0, p1, 0x28

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/16 p0, 0x10

    if-eq p0, p1, :cond_3

    const/16 p0, 0x40

    if-ne p0, p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return p0

    :cond_3
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public resetScreenOn()V
    .locals 2

    iget-object v0, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p0, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    const/16 v0, 0x6e

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method public resetStatusToIdle()V
    .locals 10

    invoke-static {}, LG6/u;->i()LG6/u;

    move-result-object v0

    const-string/jumbo v1, "shot_2_shot"

    invoke-virtual {v0, v1}, LG6/u;->k(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, LG6/u;->i()LG6/u;

    move-result-object v0

    invoke-virtual {v0, v1}, LG6/u;->g(Ljava/lang/String;)J

    move-result-wide v6

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->getImageModuleState()Lm6/g;

    move-result-object v0

    iget-object v0, v0, Lm6/g;->D:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lrh/f;

    if-eqz v0, :cond_0

    iput-wide v6, v0, Lrh/f;->S:J

    :cond_0
    new-instance v0, Lwq/h;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const-string v1, "key_camera_performance"

    iput-object v1, v0, Lwq/h;->a:Ljava/lang/String;

    new-instance v1, Lwq/f;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v2, v1, Lwq/f;->a:Ljava/util/LinkedHashMap;

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v2, v1, Lwq/f;->b:Ljava/util/LinkedHashMap;

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v2, v1, Lwq/f;->e:Ljava/util/LinkedHashMap;

    iput-object v1, v0, Lwq/h;->b:Lwq/f;

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "attr_cost_time"

    invoke-virtual {v0, v1, v2}, Lwq/h;->c(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lxq/c;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v0, v1}, Lwq/h;->b(Lwq/e;)V

    invoke-virtual {v0}, Lwq/h;->d()V

    const-wide/16 v0, 0x320

    cmp-long v0, v6, v0

    if-lez v0, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const v2, 0x36d68c2b

    const-string v8, "SHOT2SHOT"

    const/16 v3, 0x320

    const/4 v9, 0x0

    invoke-static/range {v2 .. v9}, LJ2/f;->c(IIJJLjava/lang/String;Ljava/util/HashMap;)V

    :cond_1
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/xiaomi/camera/module/PhotoBase;->setNeedBlockQuickShot(Z)V

    const/4 v1, -0x1

    iput v1, p0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    iput-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mDelayTimeMessageSent:Z

    iput-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mShutterReturned:Z

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lk6/k;->B(I)V

    invoke-virtual {p0, v1}, Lcom/android/camera/module/y;->enableCameraControls(Z)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "reset Status to Idle, caller(time-consuming):"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x4

    invoke-static {v0}, Lcom/android/camera/log/DumpTrace;->getCallers(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Camera2Module"

    invoke-static {v0, p0}, Lcom/android/camera/log/LogK;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public restartPreview()V
    .locals 3

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v0

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    invoke-virtual {v0}, Ll9/a;->Z()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->resumePreview()V

    return-void

    :cond_0
    sget-object v0, Lcom/xiaomi/camera/rx/CameraSchedulers;->sCameraSetupScheduler:Lio/reactivex/v;

    new-instance v1, LGy/b;

    const/4 v2, 0x7

    invoke-direct {v1, p0, v2}, LGy/b;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v1}, LL4/s;->i(Lio/reactivex/v;Ljava/lang/Runnable;)Lio/reactivex/disposables/c;

    return-void
.end method

.method public sendOpenFailMessage()V
    .locals 1
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    iget-object p0, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public sensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 0

    return-void
.end method

.method public setAsdScenes([Lja/r$a;)V
    .locals 0

    iget-object p0, p0, Lcom/android/camera/module/y;->mFlashAsdManager:Lk6/h;

    check-cast p0, Ln6/a;

    iput-object p1, p0, Ln6/a;->c:[Lja/r$a;

    return-void
.end method

.method public setFaceAEStrategy()V
    .locals 1
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportFaceAEStrategy"
        type = 0x2
    .end annotation

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->b0()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/android/camera/data/data/r;->t()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    invoke-virtual {p0, v0}, Ll9/h0;->I(I)V

    return-void
.end method

.method public setFrameAvailable(Z)V
    .locals 5

    const/16 v0, 0xb

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-super {p0, p1}, Lcom/android/camera/module/y;->setFrameAvailable(Z)V

    if-eqz p1, :cond_0

    invoke-static {}, LE1/f4;->c()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {}, LE1/f4;->a()LE1/f4;

    move-result-object v3

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    invoke-virtual {v3, v0}, LE1/f4;->d([I)V

    :cond_0
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    const-string v3, "Camera2Module"

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v4, p1, Lw6/b;->e:Z

    iput-boolean v4, p1, Lw6/b;->d:Z

    sget-object p1, LSh/s$d;->a:LSh/s;

    iget-object p1, p1, LSh/s;->a:LMr/e0;

    invoke-virtual {p1}, LMr/e0;->a()Landroid/os/Handler;

    move-result-object p1

    iget-object v4, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v4, v4, Lw6/b;->d:Z

    if-eqz v4, :cond_1

    sget-boolean v4, LPe/c;->j:Z

    sget-object v4, LPe/c$b;->a:LPe/c;

    invoke-virtual {v4}, LPe/c;->r1()Z

    move-result v4

    if-nez v4, :cond_1

    if-eqz p1, :cond_1

    new-instance v4, Lcom/android/camera/module/R0;

    invoke-direct {v4, p0, v1}, Lcom/android/camera/module/R0;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->checkIntentAndCapture()V

    :goto_0
    if-nez v0, :cond_2

    const-string p0, "camera2Device is null"

    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {v3, p0, p1}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_2
    invoke-virtual {v0}, Ll9/a;->m0()V

    return-void

    :cond_3
    const-string/jumbo p0, "setFrameAvailable: invalid"

    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {v3, p0, p1}, Lcom/android/camera/log/Log;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x7
        0x9
        0xa
        0xb
        0x6
    .end array-data
.end method

.method public setHHTDisabled(Z)V
    .locals 0
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "supportHHTAlgo"
        type = 0x0
    .end annotation

    iput-boolean p1, p0, Lcom/android/camera/module/Camera2Module;->mHHTDisabled:Z

    return-void
.end method

.method public setOrientation(II)V
    .locals 1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/android/camera/module/y;->mAppStateMgr:Lk6/b;

    check-cast v0, Lk6/a;

    iput p1, v0, Lk6/a;->c:I

    invoke-virtual {p0}, Lcom/android/camera/module/y;->checkActivityOrientation()V

    iget-object p1, p0, Lcom/android/camera/module/y;->mAppStateMgr:Lk6/b;

    move-object v0, p1

    check-cast v0, Lk6/a;

    iget v0, v0, Lk6/a;->b:I

    if-eq v0, p2, :cond_1

    check-cast p1, Lk6/a;

    iput p2, p1, Lk6/a;->b:I

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->setOrientationParameter()V

    :cond_1
    :goto_0
    return-void
.end method

.method public setOrientationParameter()V
    .locals 3

    invoke-virtual {p0}, Lcom/android/camera/module/y;->isDeparted()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/android/camera/module/y;->mAppStateMgr:Lk6/b;

    check-cast v0, Lk6/a;

    iget v0, v0, Lk6/a;->c:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->p()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->w0()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    const/16 v0, 0x23

    filled-new-array {v0}, [I

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/camera/module/y;->updatePreferenceInWorkThread([I)V

    return-void

    :cond_1
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sget-object p0, Lcom/xiaomi/camera/rx/CameraSchedulers;->sCameraSetupScheduler:Lio/reactivex/v;

    new-instance v1, LEh/e;

    const/16 v2, 0xa

    invoke-direct {v1, v0, v2}, LEh/e;-><init>(Ljava/lang/Object;I)V

    invoke-static {p0, v1}, LL4/s;->i(Lio/reactivex/v;Ljava/lang/Runnable;)Lio/reactivex/disposables/c;

    :cond_2
    :goto_0
    return-void
.end method

.method public setRemoteCapture(Z)V
    .locals 1
    .annotation build Lcom/android/camera/jacoco/JacocoForceIgnore;
    .end annotation

    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->isRemoteCapture:Z

    if-eq v0, p1, :cond_1

    iput-boolean p1, p0, Lcom/android/camera/module/Camera2Module;->isRemoteCapture:Z

    if-nez p1, :cond_0

    invoke-static {}, LR6/l1;->a()Ljava/util/Optional;

    move-result-object p0

    new-instance p1, LE3/h;

    const/16 v0, 0x8

    invoke-direct {p1, v0}, LE3/h;-><init>(I)V

    invoke-virtual {p0, p1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void

    :cond_0
    invoke-static {}, LYp/a;->a()Ljava/util/Optional;

    move-result-object p0

    new-instance p1, LE3/i;

    const/4 v0, 0x6

    invoke-direct {p1, v0}, LE3/i;-><init>(I)V

    invoke-virtual {p0, p1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    :cond_1
    return-void
.end method

.method public setSpecShotMode(Ljava/lang/Integer;)V
    .locals 0
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isMTKPlatform"
        type = 0x1
    .end annotation

    iput-object p1, p0, Lcom/android/camera/module/Camera2Module;->mSpecShotMode:Ljava/lang/Integer;

    return-void
.end method

.method public setupCameraConfigForSessionIfNeed(Lk6/k;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/android/camera/module/y;->setupCameraConfigForSessionIfNeed(Lk6/k;)V

    invoke-interface {p1}, Lk6/k;->K0()Ll9/h0;

    move-result-object p1

    iget-object p1, p1, Ll9/h0;->a:Ll9/i0;

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result p0

    invoke-static {p0}, Lcom/android/camera/data/data/k;->O(I)F

    move-result p0

    iput p0, p1, Ll9/i0;->J3:F

    invoke-static {}, Lcom/android/camera/data/data/k;->o()I

    move-result p0

    iput p0, p1, Ll9/i0;->H3:I

    return-void
.end method

.method public setupCameraDeviceForPreview(Ll9/a;)V
    .locals 4

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getImageCameraMgr()Lm6/f;

    move-result-object v0

    iget-object v0, v0, Lm6/f;->P:Lm6/f$a;

    invoke-virtual {p1, v0}, Ll9/a;->F0(Ll9/a$g;)V

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getImageCameraMgr()Lm6/f;

    move-result-object v0

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p1, Ll9/a;->o:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1, p0}, Ll9/a;->L0(Ll9/a$c;)V

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mScreenLightCb:Ll9/a$m;

    invoke-virtual {p1, v0}, Ll9/a;->R0(Ll9/a$m;)V

    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    invoke-virtual {v0}, LPe/c;->n0()V

    iget-object v0, p1, Ll9/a;->d:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    new-instance v1, Ljava/lang/ref/WeakReference;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p1, Ll9/a;->i:Ljava/lang/ref/WeakReference;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "startPreview: set PictureSize with "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->D()Landroid/util/Size;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Camera2Module"

    invoke-static {v1, v0}, Lcom/android/camera/log/LogK;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->D()Landroid/util/Size;

    move-result-object v0

    invoke-virtual {p1, v0}, Ll9/a;->Q0(Landroid/util/Size;)V

    invoke-static {}, LPe/c;->l0()Z

    move-result v0

    const-string/jumbo v2, "startPreview: set PictureFormat to "

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->c()Ll9/h;

    move-result-object p0

    invoke-static {p0}, Ll9/i;->e3(Ll9/h;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x100

    goto :goto_0

    :cond_0
    const/16 p0, 0x23

    :goto_0
    invoke-virtual {p1, p0}, Ll9/a;->O0(I)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-array p1, v3, [Ljava/lang/Object;

    invoke-static {v1, p0, p1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget v0, v0, Lm6/m;->D:I

    invoke-virtual {p1, v0}, Ll9/a;->O0(I)V

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mLoadStreamSizeBase:Lm6/m;

    iget p0, p0, Lm6/m;->D:I

    invoke-static {p0}, LSa/b;->c(I)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "HEIC"

    goto :goto_1

    :cond_2
    const-string p0, "JPEG"

    :goto_1
    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-array p1, v3, [Ljava/lang/Object;

    invoke-static {v1, p0, p1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public shouldCheckSatFallbackState()Z
    .locals 0

    invoke-virtual {p0}, Lcom/android/camera/module/y;->isIn3OrMoreSatMode()Z

    move-result p0

    if-eqz p0, :cond_0

    sget-boolean p0, LPe/c;->j:Z

    sget-object p0, LPe/c$b;->a:LPe/c;

    iget-object p0, p0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {p0}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->X3()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public shouldDeferShutterSoundToUltraPixelManager()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public shouldDoQCFA(Landroid/hardware/camera2/CaptureResult;)Z
    .locals 3
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportedQcfa"
        type = 0x2
    .end annotation

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v1, v1, Lw6/b;->e:Z

    iget-object v2, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->Z0()Z

    move-result v2

    invoke-static {v0, v1, v2}, LMr/K;->b(Ll9/h;ZZ)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object v0

    invoke-virtual {v0}, Lu2/V;->N()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/android/camera/data/data/w;->e()V

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->c()Ll9/h;

    move-result-object p0

    if-eqz p0, :cond_2

    sget-object v0, Lia/B0;->t0:Lia/C0;

    invoke-virtual {v0}, Lia/C0;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ll9/h;->S0(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-static {p1}, Ll9/p0;->q(Landroid/hardware/camera2/CaptureResult;)Z

    move-result p0

    return p0

    :cond_2
    sget-object p0, Landroid/hardware/camera2/CaptureResult;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, p0}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    const-string/jumbo p1, "shouldDoQCFA: iso = "

    invoke-static {p1, p0}, LE1/R2;->d(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    const-string v2, "Camera2Module"

    invoke-static {v2, p1, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/16 p1, 0xc8

    if-gt p0, p1, :cond_3

    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_0
    return v1
.end method

.method public shouldReleaseLater()Z
    .locals 6

    invoke-static {}, LPe/c;->l0()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object v0, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {v0}, LR6/l1;->Fl()V

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->w0()I

    move-result v0

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-eq v0, v2, :cond_2

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v0

    invoke-virtual {v0, v3}, Ll9/a;->N(Z)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_1

    :cond_2
    :goto_0
    move v0, v3

    :goto_1
    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v2

    const-class v4, Lr2/L0;

    invoke-virtual {v2, v4}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lr2/L0;

    iget v4, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {v2, v4}, Lr2/L0;->r(I)Z

    move-result v2

    iget-boolean v4, p0, Lcom/android/camera/module/y;->mInStartingFocusRecording:Z

    if-nez v4, :cond_7

    iget-object v4, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {v4}, LR6/l1;->isShooting()Z

    move-result v4

    if-eqz v4, :cond_3

    if-nez v2, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v4

    check-cast v4, Lk6/a;

    iget-boolean v4, v4, Lk6/a;->i:Z

    if-nez v4, :cond_6

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mEnableShot2Gallery:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    const/16 v4, 0x32

    invoke-virtual {v0, v4}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_6

    :cond_4
    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    invoke-virtual {v0}, Lm6/t;->a()Lm6/t$c;

    move-result-object v4

    if-eqz v4, :cond_5

    invoke-virtual {v0}, Lm6/t;->a()Lm6/t$c;

    move-result-object v4

    const/16 v5, 0x30

    invoke-virtual {v4, v5}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-virtual {v0}, Lm6/t;->a()Lm6/t$c;

    move-result-object v0

    const/16 v4, 0x31

    invoke-virtual {v0, v4}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_6

    :cond_5
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->p0()Lv6/q;

    move-result-object v0

    if-eqz v0, :cond_6

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->p0()Lv6/q;

    move-result-object p0

    invoke-interface {p0}, Lv6/q;->w()Z

    move-result p0

    if-nez p0, :cond_6

    if-nez v2, :cond_6

    goto :goto_3

    :cond_6
    :goto_2
    return v1

    :cond_7
    :goto_3
    return v3
.end method

.method public startNormalCapture(I)Z
    .locals 36

    move-object/from16 v0, p0

    move/from16 v1, p1

    const/16 v2, 0x8

    const/16 v3, 0xa

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "startNormalCapture mode -> "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "Camera2Module"

    invoke-static {v5, v4}, Lcom/android/camera/log/LogK;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v4, v0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {v4}, Lcom/android/camera/module/f0;->f1()V

    sget-boolean v4, LPe/c;->j:Z

    sget-object v4, LPe/c$b;->a:LPe/c;

    iget-object v6, v4, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v6}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->I2()Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_0

    invoke-static {}, LSa/h;->b()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v0}, Lcom/android/camera/module/Camera2Module;->getImageCameraMgr()Lm6/f;

    move-result-object v6

    iget-boolean v6, v6, Lm6/f;->Q:Z

    if-nez v6, :cond_4

    invoke-static {}, LMr/T;->a()Z

    move-result v6

    if-eqz v6, :cond_4

    const-string/jumbo v0, "startNormalCapture: skip capture due to low memory"

    invoke-static {v5, v0}, Lcom/android/camera/log/LogK;->i(Ljava/lang/String;Ljava/lang/String;)V

    return v7

    :cond_0
    invoke-static {}, Ll7/P;->r()Z

    move-result v6

    if-eqz v6, :cond_4

    iget-object v1, v0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {v1}, LR6/l1;->isShooting()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v1

    iget-boolean v1, v1, Lv2/E0;->C:Z

    if-eqz v1, :cond_3

    :cond_1
    iget-object v1, v0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {v1}, LR6/l1;->O4()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getActivityOpt()Ljava/util/Optional;

    move-result-object v1

    new-instance v2, LE1/s1;

    invoke-direct {v2, v3}, LE1/s1;-><init>(I)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    :cond_2
    iget-object v0, v0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {v0}, LR6/l1;->O7()V

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Not enough space or storage not ready. remaining="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ll7/P;->j()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/android/camera/log/LogK;->i(Ljava/lang/String;Ljava/lang/String;)V

    return v7

    :cond_4
    invoke-virtual {v0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v6

    check-cast v6, Lk6/a;

    iget-boolean v6, v6, Lk6/a;->i:Z

    if-eqz v6, :cond_5

    iget-object v6, v0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {v6}, Lcom/android/camera/module/f0;->G7()Ll7/l;

    move-result-object v6

    if-eqz v6, :cond_5

    iget-object v6, v0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {v6}, Lcom/android/camera/module/f0;->G7()Ll7/l;

    move-result-object v6

    invoke-virtual {v6, v7}, Ll7/l;->H(Z)V

    :cond_5
    iget-object v6, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v6}, Lk6/k;->T()Ll9/a;

    move-result-object v6

    if-nez v6, :cond_6

    const-string/jumbo v0, "startNormalCapture exception: cameraDevice is null!"

    new-array v1, v7, [Ljava/lang/Object;

    invoke-static {v5, v0, v1}, Lcom/android/camera/log/Log;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v7

    :cond_6
    invoke-virtual {v6}, Ll9/a;->Q()Z

    move-result v8

    if-eqz v8, :cond_7

    const-string/jumbo v0, "startNormalCapture: cameraDevice disconnected!"

    new-array v1, v7, [Ljava/lang/Object;

    invoke-static {v5, v0, v1}, Lcom/android/camera/log/Log;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v7

    :cond_7
    invoke-virtual {v0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v8

    check-cast v8, Lk6/a;

    iget-boolean v8, v8, Lk6/a;->i:Z

    if-eqz v8, :cond_8

    invoke-static {}, LW6/c;->a()Ljava/util/Optional;

    move-result-object v8

    new-instance v9, LC8/f;

    invoke-direct {v9, v2}, LC8/f;-><init>(I)V

    invoke-virtual {v8, v9}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    :cond_8
    new-instance v8, Ll9/B1$a;

    invoke-direct {v8}, Ll9/B1$a;-><init>()V

    invoke-virtual {v6}, Ll9/a;->F()Lrh/d;

    move-result-object v9

    iput-object v9, v8, Ll9/B1$a;->f:Lrh/d;

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v9

    invoke-static {v9}, Lcom/android/camera/data/data/r;->U(I)Z

    move-result v9

    iput-boolean v9, v8, Ll9/B1$a;->k:Z

    invoke-virtual {v6}, Ll9/a;->B()Landroid/hardware/camera2/CaptureResult;

    move-result-object v9

    invoke-virtual {v0, v9, v8}, Lcom/android/camera/module/Camera2Module;->prepareNormalCapture(Landroid/hardware/camera2/CaptureResult;Ll9/B1$a;)V

    iget-object v10, v0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    const/16 v11, 0x32

    invoke-virtual {v0}, Lcom/android/camera/module/Camera2Module;->calculateTimeout()J

    move-result-wide v12

    invoke-virtual {v10, v11, v12, v13}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    iget-object v10, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v10}, Lk6/k;->K0()Ll9/h0;

    move-result-object v10

    iget-boolean v11, v0, Lcom/android/camera/module/Camera2Module;->mQuickShotAnimateEnable:Z

    iget-object v10, v10, Ll9/h0;->a:Ll9/i0;

    iput-boolean v11, v10, Ll9/i0;->o2:Z

    invoke-virtual {v6}, Ll9/a;->t()Ll9/i0;

    move-result-object v6

    iget-object v6, v6, Ll9/i0;->Q0:Ldv/c;

    invoke-virtual {v6}, Ldv/c;->a()Z

    move-result v6

    if-eqz v6, :cond_9

    iget-object v6, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v6}, Lk6/k;->c()Ll9/h;

    move-result-object v6

    invoke-static {v6}, Ll9/i;->c2(Ll9/h;)Z

    move-result v6

    if-eqz v6, :cond_9

    iget-object v6, v0, Lcom/android/camera/module/Camera2Module;->mAiSceneMgr:Lm6/a;

    iget-boolean v6, v6, Lm6/a;->c:Z

    if-eqz v6, :cond_9

    iget-object v6, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v6}, Lk6/k;->K0()Ll9/h0;

    move-result-object v6

    iget-object v6, v6, Ll9/h0;->a:Ll9/i0;

    iget-boolean v6, v6, Ll9/i0;->q1:Z

    if-eqz v6, :cond_9

    iget-object v6, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v6}, Lk6/k;->K0()Ll9/h0;

    move-result-object v6

    invoke-virtual {v6, v7}, Ll9/h0;->h(Z)V

    invoke-virtual {v0}, Lcom/android/camera/module/y;->resumePreviewInWorkThread()V

    :cond_9
    iget-boolean v6, v0, Lcom/android/camera/module/Camera2Module;->mIsHighQualityQuickShotEnabled:Z

    if-eqz v6, :cond_a

    iget-boolean v6, v0, Lcom/android/camera/module/Camera2Module;->mDelayTimeMessageSent:Z

    if-nez v6, :cond_a

    invoke-direct {v0}, Lcom/android/camera/module/Camera2Module;->sendDelayTimeMessage()V

    :cond_a
    new-instance v6, Ljava/lang/StringBuilder;

    const-string/jumbo v10, "startNormalCapture ButtonStatus: "

    invoke-direct {v6, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v10, v0, Lcom/android/camera/module/Camera2Module;->mCaptureButtonStatus:Lrh/a;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-array v10, v7, [Ljava/lang/Object;

    invoke-static {v5, v6, v10}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v6, v0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {v6, v1}, LR6/l1;->mo(I)I

    move-result v6

    const/16 v10, 0x14

    if-gtz v6, :cond_c

    const/16 v12, 0x28

    if-eq v1, v12, :cond_c

    if-eq v1, v10, :cond_c

    const/16 v12, 0x64

    if-eq v1, v12, :cond_c

    const/16 v12, 0x78

    if-ne v1, v12, :cond_b

    goto :goto_0

    :cond_b
    move v12, v7

    goto :goto_1

    :cond_c
    :goto_0
    const/4 v12, 0x1

    :goto_1
    const-string v13, "countdown "

    const-string v14, ", mode "

    invoke-static {v6, v1, v13, v14}, LI0/c;->a(IILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-array v13, v7, [Ljava/lang/Object;

    invoke-static {v5, v6, v13}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v6

    check-cast v6, Lk6/a;

    iget-boolean v6, v6, Lk6/a;->i:Z

    iget v13, v0, Lcom/android/camera/module/y;->mOperatingMode:I

    iget-object v14, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-virtual {v0}, Lcom/android/camera/module/Camera2Module;->isZslPreferred()Z

    move-result v15

    invoke-virtual {v4}, LPe/c;->y2()Z

    move-result v16

    move/from16 v17, v3

    const/16 v18, 0x0

    if-eqz v16, :cond_47

    if-nez v6, :cond_47

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v6

    move/from16 v16, v10

    const/16 v10, 0xba

    if-eq v6, v10, :cond_47

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v6

    const/16 v10, 0xb6

    if-eq v6, v10, :cond_47

    if-nez v9, :cond_d

    goto/16 :goto_18

    :cond_d
    invoke-interface {v14}, Lk6/k;->T()Ll9/a;

    move-result-object v6

    invoke-virtual {v6}, Ll9/a;->t()Ll9/i0;

    move-result-object v6

    new-instance v10, Ll9/B1;

    invoke-direct {v10, v8}, Ll9/B1;-><init>(Ll9/B1$a;)V

    const/16 v19, -0x1

    const/4 v3, 0x2

    iput v3, v10, Ll9/B1;->h:I

    invoke-interface {v14}, Lk6/k;->T()Ll9/a;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ll9/a;->W()Z

    move-result v3

    const-string v11, "createSnapParam: needFlash: "

    invoke-static {v11, v3}, LE1/a0;->c(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v11

    new-array v2, v7, [Ljava/lang/Object;

    const-string v7, "SnapParamCreater"

    invoke-static {v7, v11, v2}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-boolean v3, v10, Ll9/B1;->b:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "createSnapParam: FusionType: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v10, Ll9/B1;->g:Ll9/B1$a;

    iget-object v3, v3, Ll9/B1$a;->f:Lrh/d;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    new-array v11, v3, [Ljava/lang/Object;

    invoke-static {v7, v2, v11}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v2, v10, Ll9/B1;->g:Ll9/B1$a;

    invoke-interface {v14}, Lk6/k;->T()Ll9/a;

    move-result-object v3

    check-cast v3, Ll9/z0;

    invoke-virtual {v3, v9}, Ll9/z0;->t2(Landroid/hardware/camera2/CaptureResult;)Z

    move-result v3

    iput-boolean v3, v2, Ll9/B1$a;->e:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "createSnapParam: FakeSatEnabled: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v10, Ll9/B1;->g:Ll9/B1$a;

    iget-boolean v3, v3, Ll9/B1$a;->e:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    new-array v11, v3, [Ljava/lang/Object;

    invoke-static {v7, v2, v11}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v2, v10, Ll9/B1;->g:Ll9/B1$a;

    invoke-interface {v14}, Lk6/k;->T()Ll9/a;

    move-result-object v3

    check-cast v3, Ll9/z0;

    iget-object v3, v3, Ll9/z0;->E:Ll9/h0;

    iget-object v3, v3, Ll9/h0;->a:Ll9/i0;

    iget-boolean v3, v3, Ll9/i0;->w1:Z

    iput-boolean v3, v2, Ll9/B1$a;->h:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "createSnapParam: QcfaEnabled: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v10, Ll9/B1;->g:Ll9/B1$a;

    iget-boolean v3, v3, Ll9/B1$a;->h:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    new-array v11, v3, [Ljava/lang/Object;

    invoke-static {v7, v2, v11}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v2, v6, Ll9/i0;->f3:I

    iput v2, v10, Ll9/B1;->e:I

    const-string v11, "createSnapParam: rawCallbackType: "

    invoke-static {v2, v11}, LUs/c;->b(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-array v11, v3, [Ljava/lang/Object;

    invoke-static {v7, v2, v11}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput v13, v10, Ll9/B1;->d:I

    const-string v2, "createSnapParam: opMode: "

    invoke-static {v13, v2}, LUs/c;->b(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-array v11, v3, [Ljava/lang/Object;

    invoke-static {v7, v2, v11}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object v2, Lia/B0;->g2:Lia/C0;

    const v3, 0xbabe

    invoke-static {v9, v2, v3}, Lia/D0;->l(Landroid/hardware/camera2/CaptureResult;Lia/C0;I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    iget v2, v6, Ll9/i0;->b1:I

    const-string/jumbo v11, "shotType is "

    invoke-static {v2, v11}, LUs/c;->b(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/4 v13, 0x0

    new-array v3, v13, [Ljava/lang/Object;

    invoke-static {v7, v11, v3}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v11, 0x7

    const/4 v13, 0x6

    const/4 v3, 0x5

    if-eq v2, v3, :cond_11

    if-eq v2, v13, :cond_11

    if-eq v2, v11, :cond_11

    move/from16 v30, v13

    const/16 v13, 0x8

    if-eq v2, v13, :cond_10

    const/16 v13, 0xb

    if-eq v2, v13, :cond_10

    const/16 v13, 0xd

    if-eq v2, v13, :cond_10

    const/16 v13, 0xf

    if-eq v2, v13, :cond_f

    const/16 v13, 0x13

    if-eq v2, v13, :cond_e

    const/4 v2, 0x0

    goto :goto_2

    :cond_e
    const/4 v2, 0x3

    goto :goto_2

    :cond_f
    const/4 v2, 0x4

    goto :goto_2

    :cond_10
    const/4 v2, 0x2

    goto :goto_2

    :cond_11
    move/from16 v30, v13

    const/4 v2, 0x1

    :goto_2
    const-string v13, "captureType is "

    invoke-static {v2, v13}, LUs/c;->b(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v13

    move/from16 v32, v3

    move/from16 v31, v11

    const/4 v11, 0x0

    new-array v3, v11, [Ljava/lang/Object;

    invoke-static {v7, v13, v3}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput v2, v10, Ll9/B1;->f:I

    iget-object v4, v4, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    const/4 v13, 0x1

    if-eq v2, v13, :cond_32

    const/16 v33, 0x11

    const/16 v13, 0x10

    const/16 v34, 0xc

    const/16 v35, 0x12

    const-class v11, Lv2/F0;

    const/4 v3, 0x2

    if-eq v2, v3, :cond_1a

    const/4 v3, 0x3

    if-eq v2, v3, :cond_14

    const/4 v3, 0x4

    if-eq v2, v3, :cond_12

    move-object/from16 v26, v4

    const/4 v3, 0x0

    goto/16 :goto_12

    :cond_12
    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v2

    invoke-virtual {v2, v11}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lv2/F0;

    if-eqz v2, :cond_13

    iget-object v3, v10, Ll9/B1;->g:Ll9/B1$a;

    iget-object v2, v2, Lv2/F0;->c:Lja/E;

    iput-object v2, v3, Ll9/B1$a;->J:Lja/E;

    goto :goto_3

    :cond_13
    iget-object v2, v10, Ll9/B1;->g:Ll9/B1$a;

    invoke-static {v10, v9}, Ll9/D1;->e(Ll9/B1;Landroid/hardware/camera2/CaptureResult;)Lja/E;

    move-result-object v3

    iput-object v3, v2, Ll9/B1$a;->J:Lja/E;

    :goto_3
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getRawBokehAlgoType: evValue = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v10, Ll9/B1;->g:Ll9/B1$a;

    iget-object v3, v3, Ll9/B1$a;->J:Lja/E;

    invoke-virtual {v3}, Lja/E;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    new-array v6, v3, [Ljava/lang/Object;

    invoke-static {v7, v2, v6}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v2, v10, Ll9/B1;->g:Ll9/B1$a;

    iget-object v3, v2, Ll9/B1$a;->J:Lja/E;

    iget v3, v3, Lja/E;->a:I

    iput v3, v2, Ll9/B1$a;->c:I

    iput v3, v2, Ll9/B1$a;->d:I

    move-object/from16 v26, v4

    const/16 v3, 0x13

    goto/16 :goto_12

    :cond_14
    iget-object v2, v10, Ll9/B1;->g:Ll9/B1$a;

    invoke-static {v9}, Ll9/p0;->t(Landroid/hardware/camera2/CaptureResult;)Z

    move-result v3

    iput-boolean v3, v2, Ll9/B1$a;->t:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getRawHDRAlgoType: isZslHDR: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v10, Ll9/B1;->g:Ll9/B1$a;

    iget-boolean v3, v3, Ll9/B1$a;->t:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    new-array v6, v3, [Ljava/lang/Object;

    invoke-static {v7, v2, v6}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object v2, Lia/B0;->e0:Lia/C0;

    const v3, 0xbabe

    invoke-static {v9, v2, v3}, Lia/D0;->l(Landroid/hardware/camera2/CaptureResult;Lia/C0;I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    const/16 v3, 0x15

    if-eqz v2, :cond_15

    array-length v6, v2

    const/4 v11, 0x1

    const/16 v23, 0x0

    if-lt v6, v11, :cond_16

    aget-byte v6, v2, v23

    if-nez v6, :cond_17

    goto :goto_4

    :cond_15
    const/4 v11, 0x1

    const/16 v23, 0x0

    :cond_16
    :goto_4
    const/16 v2, 0x1c

    new-array v2, v2, [B

    aput-byte v30, v2, v23

    aput-byte v23, v2, v11

    const/16 v21, 0x2

    aput-byte v23, v2, v21

    const/16 v25, 0x3

    aput-byte v23, v2, v25

    const/16 v24, 0x4

    aput-byte v11, v2, v24

    aput-byte v23, v2, v32

    aput-byte v23, v2, v30

    aput-byte v23, v2, v31

    const/16 v6, -0xc

    const/16 v22, 0x8

    aput-byte v6, v2, v22

    const/16 v6, 0x9

    aput-byte v19, v2, v6

    aput-byte v19, v2, v17

    const/16 v29, 0xb

    aput-byte v19, v2, v29

    const/16 v6, -0x18

    aput-byte v6, v2, v34

    const/16 v26, 0xd

    aput-byte v19, v2, v26

    const/16 v6, 0xe

    aput-byte v19, v2, v6

    const/16 v28, 0xf

    aput-byte v19, v2, v28

    const/16 v20, 0x1

    aput-byte v20, v2, v13

    const/16 v23, 0x0

    aput-byte v23, v2, v33

    aput-byte v23, v2, v35

    const/16 v27, 0x13

    aput-byte v23, v2, v27

    aput-byte v20, v2, v16

    aput-byte v23, v2, v3

    const/16 v6, 0x16

    aput-byte v23, v2, v6

    const/16 v6, 0x17

    aput-byte v23, v2, v6

    const/16 v6, 0x18

    aput-byte v20, v2, v6

    const/16 v6, 0x19

    aput-byte v23, v2, v6

    const/16 v6, 0x1a

    aput-byte v23, v2, v6

    const/16 v6, 0x1b

    aput-byte v23, v2, v6

    :cond_17
    invoke-static {}, Ll9/D1;->c()[I

    move-result-object v6

    new-instance v11, Lja/p;

    invoke-direct {v11, v6, v2}, Lja/p;-><init>([I[B)V

    iget v2, v11, Lja/p;->b:I

    iget-object v6, v11, Lja/p;->c:[I

    iget-object v11, v10, Ll9/B1;->g:Ll9/B1$a;

    iput v2, v11, Ll9/B1$a;->c:I

    iput v2, v11, Ll9/B1$a;->d:I

    iput-object v6, v11, Ll9/B1$a;->q:[I

    invoke-static {v9}, Ll9/p0;->g(Landroid/hardware/camera2/CaptureResult;)I

    move-result v2

    iput v2, v11, Ll9/B1$a;->r:I

    iget-object v2, v10, Ll9/B1;->g:Ll9/B1$a;

    invoke-static {v9}, Ll9/p0;->f(Landroid/hardware/camera2/CaptureResult;)I

    move-result v6

    iput v6, v2, Ll9/B1$a;->s:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "getRawHDRAlgoType: scene = "

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v10, Ll9/B1;->g:Ll9/B1$a;

    iget v6, v6, Ll9/B1$a;->r:I

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ",adrc = "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v10, Ll9/B1;->g:Ll9/B1$a;

    iget v6, v6, Ll9/B1$a;->s:I

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ",EvValue = "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v10, Ll9/B1;->g:Ll9/B1$a;

    iget-object v6, v6, Ll9/B1$a;->q:[I

    if-eqz v6, :cond_18

    invoke-static {v6}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v18

    :cond_18
    move-object/from16 v6, v18

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v11, 0x0

    new-array v6, v11, [Ljava/lang/Object;

    invoke-static {v7, v2, v6}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-interface {v14}, Lk6/k;->T()Ll9/a;

    move-result-object v2

    invoke-virtual {v2}, Ll9/a;->q()Ll9/h;

    move-result-object v2

    invoke-static {v2}, Ll9/i;->Z3(Ll9/h;)Z

    move-result v2

    if-eqz v2, :cond_19

    iget-object v2, v10, Ll9/B1;->g:Ll9/B1$a;

    invoke-interface {v14}, Lk6/k;->T()Ll9/a;

    move-result-object v6

    invoke-virtual {v6}, Ll9/a;->q()Ll9/h;

    move-result-object v6

    invoke-static {v9, v6}, Ll9/o0;->f(Landroid/hardware/camera2/CaptureResult;Ll9/h;)[B

    move-result-object v6

    iput-object v6, v2, Ll9/B1$a;->A:[B

    :cond_19
    move-object/from16 v26, v4

    goto/16 :goto_12

    :cond_1a
    const/16 v28, 0xf

    iget-boolean v2, v6, Ll9/i0;->W0:Z

    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object v3

    invoke-virtual {v3}, Lu2/V;->N()Z

    move-result v3

    if-eqz v3, :cond_1b

    iget v3, v10, Ll9/B1;->e:I

    if-ne v13, v3, :cond_1b

    const/4 v3, 0x0

    new-array v6, v3, [Ljava/lang/Object;

    const-string v11, "fillSnapParamForCup"

    invoke-static {v7, v11, v6}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    filled-new-array {v3}, [I

    move-result-object v6

    iget-object v3, v10, Ll9/B1;->g:Ll9/B1$a;

    const/4 v11, 0x1

    iput v11, v3, Ll9/B1$a;->c:I

    iput v11, v3, Ll9/B1$a;->d:I

    iput-object v6, v3, Ll9/B1$a;->q:[I

    move-object/from16 v26, v4

    move/from16 v3, v33

    goto/16 :goto_10

    :cond_1b
    iget v3, v10, Ll9/B1;->d:I

    const v13, 0x800a

    move-object/from16 v26, v4

    const/16 v4, 0x20

    if-eq v13, v3, :cond_2d

    iget v3, v10, Ll9/B1;->e:I

    const/16 v13, 0x8

    if-eq v13, v3, :cond_2d

    if-eq v4, v3, :cond_2d

    const/16 v13, 0x10

    if-eq v13, v3, :cond_2d

    invoke-virtual {v10}, Ll9/B1;->b()Ll9/B1$a;

    move-result-object v3

    iget-boolean v3, v3, Ll9/B1$a;->O:Z

    if-eqz v3, :cond_1c

    goto/16 :goto_d

    :cond_1c
    iget-object v3, v10, Ll9/B1;->g:Ll9/B1$a;

    iget-boolean v4, v3, Ll9/B1$a;->a:Z

    if-eqz v4, :cond_1e

    iget v4, v3, Ll9/B1$a;->b:I

    move/from16 v11, v19

    if-eq v4, v11, :cond_1d

    move v3, v4

    goto/16 :goto_10

    :cond_1d
    invoke-static {v14, v3, v9, v6}, Ll9/D1;->d(Lk6/k;Ll9/B1$a;Landroid/hardware/camera2/CaptureResult;Ll9/i0;)I

    move-result v3

    goto/16 :goto_10

    :cond_1e
    if-eqz v2, :cond_23

    invoke-interface {v14}, Lk6/k;->T()Ll9/a;

    move-result-object v3

    invoke-virtual {v3}, Ll9/a;->q()Ll9/h;

    move-result-object v3

    iget-object v4, v10, Ll9/B1;->g:Ll9/B1$a;

    if-eqz v3, :cond_22

    iget-object v6, v3, Ll9/h;->r4:Ljava/lang/Boolean;

    if-nez v6, :cond_21

    sget-object v6, Lia/v0;->T2:Lia/C0;

    invoke-virtual {v6}, Lia/C0;->b()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3, v11}, Ll9/h;->S0(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_20

    sget v11, Lia/D0;->a:I

    iget-object v13, v3, Ll9/h;->d:Landroid/hardware/camera2/CameraCharacteristics;

    invoke-static {v13, v6, v11}, Lia/D0;->i(Landroid/hardware/camera2/CameraCharacteristics;Lia/C0;I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    if-eqz v6, :cond_1f

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const/16 v21, 0x2

    and-int/lit8 v6, v6, 0x2

    if-eqz v6, :cond_1f

    const/4 v6, 0x1

    goto :goto_5

    :cond_1f
    const/4 v6, 0x0

    :goto_5
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    iput-object v6, v3, Ll9/h;->r4:Ljava/lang/Boolean;

    goto :goto_6

    :cond_20
    const/4 v11, 0x0

    new-array v6, v11, [Ljava/lang/Object;

    const-string v11, "CameraCapabilities"

    const-string v13, "isFusionSRZSLSupported : IS_FUSIONSR_ZSL_SUPPORT not defined"

    invoke-static {v11, v13, v6}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v6, v3, Ll9/h;->r4:Ljava/lang/Boolean;

    :cond_21
    :goto_6
    iget-object v3, v3, Ll9/h;->r4:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_22

    const/4 v3, 0x1

    goto :goto_7

    :cond_22
    const/4 v3, 0x0

    :goto_7
    iput-boolean v3, v4, Ll9/B1$a;->g:Z

    iget-object v3, v10, Ll9/B1;->g:Ll9/B1$a;

    invoke-static {v3}, Ll9/D1;->b(Ll9/B1$a;)V

    const/4 v3, 0x3

    goto/16 :goto_10

    :cond_23
    const/16 v21, 0x2

    sget-object v3, Landroid/hardware/camera2/CaptureResult;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v9, v3}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    iget-boolean v4, v6, Ll9/i0;->f1:Z

    iget-object v11, v10, Ll9/B1;->g:Ll9/B1$a;

    if-nez v3, :cond_24

    const/4 v3, 0x0

    goto :goto_8

    :cond_24
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :goto_8
    iput v3, v11, Ll9/B1$a;->z:I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v11, "getBurstAlgoType: iso = "

    invoke-direct {v3, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v11, v10, Ll9/B1;->g:Ll9/B1$a;

    iget v11, v11, Ll9/B1$a;->z:I

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " isHwMFNREnabled = "

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v11, 0x0

    new-array v13, v11, [Ljava/lang/Object;

    invoke-static {v7, v3, v13}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual/range {v26 .. v26}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->t4()Z

    move-result v3

    if-eqz v3, :cond_25

    iget-object v3, v10, Ll9/B1;->g:Ll9/B1$a;

    const/4 v11, 0x1

    iput-boolean v11, v3, Ll9/B1$a;->j:Z

    goto :goto_a

    :cond_25
    iget-object v3, v10, Ll9/B1;->g:Ll9/B1$a;

    iget v11, v3, Ll9/B1$a;->z:I

    const/16 v13, 0x320

    if-lt v11, v13, :cond_26

    const/4 v11, 0x1

    goto :goto_9

    :cond_26
    const/4 v11, 0x0

    :goto_9
    iput-boolean v11, v3, Ll9/B1$a;->j:Z

    :goto_a
    iget-object v3, v10, Ll9/B1;->g:Ll9/B1$a;

    iget-boolean v3, v3, Ll9/B1$a;->j:Z

    if-eqz v3, :cond_2c

    sget v3, Lcom/android/camera/module/g0;->a:I

    const/16 v11, 0xbc

    if-ne v3, v11, :cond_27

    if-nez v4, :cond_2c

    :cond_27
    invoke-virtual/range {v26 .. v26}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->t4()Z

    move-result v3

    if-eqz v3, :cond_2b

    iget-object v3, v10, Ll9/B1;->g:Ll9/B1$a;

    iget v3, v3, Ll9/B1$a;->z:I

    sget-object v4, LMp/g$c;->a:LMp/g;

    invoke-virtual {v4}, LMp/g;->a()LMp/g$b;

    move-result-object v4

    iget-boolean v11, v6, Ll9/i0;->l1:Z

    if-eqz v4, :cond_28

    if-nez v11, :cond_28

    invoke-virtual/range {v26 .. v26}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->x4()I

    move-result v13

    if-ge v3, v13, :cond_28

    invoke-virtual {v4}, LMp/g$b;->d()I

    move-result v3

    invoke-virtual/range {v26 .. v26}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v13, 0x1

    if-lt v3, v13, :cond_28

    iget-object v3, v10, Ll9/B1;->g:Ll9/B1$a;

    iput v13, v3, Ll9/B1$a;->c:I

    iput v13, v3, Ll9/B1$a;->d:I

    const-string/jumbo v3, "switch to quick shot hht(1 -> 1)"

    const/4 v11, 0x0

    new-array v4, v11, [Ljava/lang/Object;

    invoke-static {v7, v3, v4}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_b

    :cond_28
    if-eqz v4, :cond_29

    if-nez v11, :cond_29

    iget-object v3, v6, Ll9/i0;->N1:Lx4/p;

    if-eqz v3, :cond_29

    invoke-virtual {v3}, Lx4/p;->f()Z

    move-result v3

    if-nez v3, :cond_29

    invoke-virtual {v4}, LMp/g$b;->i()Z

    move-result v3

    if-nez v3, :cond_29

    iget-object v3, v10, Ll9/B1;->g:Ll9/B1$a;

    const/4 v4, 0x3

    iput v4, v3, Ll9/B1$a;->c:I

    iput v4, v3, Ll9/B1$a;->d:I

    const-string/jumbo v3, "switch to quick shot hht(3 -> 1)"

    const/4 v11, 0x0

    new-array v4, v11, [Ljava/lang/Object;

    invoke-static {v7, v3, v4}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_b

    :cond_29
    invoke-interface {v14}, Lk6/k;->T()Ll9/a;

    move-result-object v3

    invoke-virtual {v3}, Ll9/a;->q()Ll9/h;

    move-result-object v3

    invoke-static {v9, v3}, Ll9/o0;->d(Landroid/hardware/camera2/CaptureResult;Ll9/h;)I

    move-result v3

    if-lez v3, :cond_2a

    iget-object v4, v10, Ll9/B1;->g:Ll9/B1$a;

    iput v3, v4, Ll9/B1$a;->c:I

    iput v3, v4, Ll9/B1$a;->d:I

    const-string v4, "getHHTFrameNumber hht("

    const-string v6, " -> 1)"

    invoke-static {v3, v4, v6}, LFu/b2;->e(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v11, 0x0

    new-array v4, v11, [Ljava/lang/Object;

    invoke-static {v7, v3, v4}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_b

    :cond_2a
    const/4 v11, 0x0

    iget-object v3, v10, Ll9/B1;->g:Ll9/B1$a;

    move/from16 v4, v32

    iput v4, v3, Ll9/B1$a;->c:I

    iput v4, v3, Ll9/B1$a;->d:I

    const-string v3, "default hht(5 -> 1)"

    new-array v4, v11, [Ljava/lang/Object;

    invoke-static {v7, v3, v4}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_b
    move/from16 v3, v31

    goto :goto_c

    :cond_2b
    invoke-virtual/range {v26 .. v26}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->z1()Z

    move-result v3

    if-nez v3, :cond_2c

    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object v3

    invoke-virtual {v3}, Lu2/V;->N()Z

    move-result v3

    if-eqz v3, :cond_2c

    iget-object v3, v10, Ll9/B1;->g:Ll9/B1$a;

    const/4 v4, 0x5

    iput v4, v3, Ll9/B1$a;->c:I

    iput v4, v3, Ll9/B1$a;->d:I

    move/from16 v3, v21

    goto :goto_c

    :cond_2c
    const/4 v3, 0x0

    :goto_c
    if-nez v3, :cond_31

    iget-object v4, v10, Ll9/B1;->g:Ll9/B1$a;

    const/4 v11, 0x1

    iput v11, v4, Ll9/B1$a;->c:I

    iput v11, v4, Ll9/B1$a;->d:I

    goto :goto_10

    :cond_2d
    :goto_d
    iget v3, v10, Ll9/B1;->e:I

    const/16 v13, 0x8

    if-ne v13, v3, :cond_2e

    move/from16 v3, v34

    goto :goto_e

    :cond_2e
    if-ne v4, v3, :cond_2f

    move/from16 v3, v28

    goto :goto_e

    :cond_2f
    move/from16 v3, v17

    :goto_e
    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v4

    invoke-virtual {v4, v11}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lv2/F0;

    if-eqz v4, :cond_30

    iget-object v6, v10, Ll9/B1;->g:Ll9/B1$a;

    iget-object v4, v4, Lv2/F0;->c:Lja/E;

    iput-object v4, v6, Ll9/B1$a;->J:Lja/E;

    goto :goto_f

    :cond_30
    iget-object v4, v10, Ll9/B1;->g:Ll9/B1$a;

    invoke-static {v10, v9}, Ll9/D1;->e(Ll9/B1;Landroid/hardware/camera2/CaptureResult;)Lja/E;

    move-result-object v6

    iput-object v6, v4, Ll9/B1$a;->J:Lja/E;

    :goto_f
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "fillSnapParamForSN: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v10, Ll9/B1;->g:Ll9/B1$a;

    iget-object v6, v6, Ll9/B1$a;->J:Lja/E;

    invoke-virtual {v6}, Lja/E;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v11, 0x0

    new-array v6, v11, [Ljava/lang/Object;

    invoke-static {v7, v4, v6}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v4, v10, Ll9/B1;->g:Ll9/B1$a;

    iget-object v6, v4, Ll9/B1$a;->J:Lja/E;

    iget v6, v6, Lja/E;->a:I

    iput v6, v4, Ll9/B1$a;->c:I

    iput v6, v4, Ll9/B1$a;->d:I

    invoke-static {v9}, Ll9/p0;->n(Landroid/hardware/camera2/CaptureResult;)[I

    move-result-object v6

    iput-object v6, v4, Ll9/B1$a;->K:[I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "fillSnapParamForSN, mSuperNightAepLineValue: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v10, Ll9/B1;->g:Ll9/B1$a;

    iget-object v6, v6, Ll9/B1$a;->K:[I

    invoke-static {v6, v4}, LFu/c2;->k([ILjava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v4

    const/4 v11, 0x0

    new-array v6, v11, [Ljava/lang/Object;

    invoke-static {v7, v4, v6}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_31
    :goto_10
    sget-object v4, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    iget-object v4, v10, Ll9/B1;->g:Ll9/B1$a;

    iget v6, v4, Ll9/B1$a;->c:I

    iget-boolean v4, v4, Ll9/B1$a;->j:Z

    const-string v11, "prepare: algo="

    const-string v13, " captureNum="

    const-string v14, " doMFNR="

    invoke-static {v3, v6, v11, v13, v14}, LO1/b;->c(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v11, " doSR="

    invoke-static {v6, v4, v11, v2}, LE1/d;->e(Ljava/lang/StringBuilder;ZLjava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    const/4 v11, 0x0

    new-array v4, v11, [Ljava/lang/Object;

    invoke-static {v7, v2, v4}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_12

    :cond_32
    move-object/from16 v26, v4

    const/16 v13, 0x8

    const/16 v35, 0x12

    iget-boolean v2, v6, Ll9/i0;->c3:Z

    if-eqz v2, :cond_34

    iget-object v3, v6, Ll9/i0;->Q0:Ldv/c;

    invoke-virtual {v3}, Ldv/c;->a()Z

    move-result v3

    if-nez v3, :cond_33

    invoke-interface {v14}, Lk6/k;->T()Ll9/a;

    move-result-object v3

    check-cast v3, Ll9/z0;

    invoke-virtual {v3}, Ll9/z0;->r2()Z

    move-result v3

    if-eqz v3, :cond_34

    :cond_33
    const/4 v2, 0x0

    :cond_34
    const-string v3, "getSingleAlgoType: doRemosaic: "

    invoke-static {v3, v2}, LE1/a0;->c(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v3

    const/4 v11, 0x0

    new-array v4, v11, [Ljava/lang/Object;

    invoke-static {v7, v3, v4}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v3, v10, Ll9/B1;->g:Ll9/B1$a;

    iput-boolean v2, v3, Ll9/B1$a;->i:Z

    const/4 v11, 0x1

    iput v11, v3, Ll9/B1$a;->c:I

    iput v11, v3, Ll9/B1$a;->d:I

    invoke-interface {v14}, Lk6/k;->T()Ll9/a;

    move-result-object v3

    invoke-virtual {v3}, Ll9/a;->t()Ll9/i0;

    move-result-object v3

    iget-boolean v3, v3, Ll9/i0;->w1:Z

    if-eqz v3, :cond_35

    if-eqz v2, :cond_35

    goto :goto_11

    :cond_35
    const/16 v30, 0x0

    :goto_11
    iget-boolean v3, v6, Ll9/i0;->R0:Z

    if-eqz v3, :cond_36

    move/from16 v30, v13

    :cond_36
    if-eqz v2, :cond_37

    invoke-static {}, Lcom/android/camera/data/data/w;->e()V

    :cond_37
    move/from16 v3, v30

    :goto_12
    const-string v2, "createSnapParam: algoType: "

    invoke-static {v3, v2}, LUs/c;->b(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v11, 0x0

    new-array v4, v11, [Ljava/lang/Object;

    invoke-static {v7, v2, v4}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput v3, v10, Ll9/B1;->a:I

    if-eqz v12, :cond_38

    const-string v2, "createSnapParam: forbidden zsl "

    invoke-static {v2, v12}, LE1/a0;->c(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    new-array v3, v11, [Ljava/lang/Object;

    invoke-static {v7, v2, v3}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-boolean v11, v10, Ll9/B1;->c:Z

    goto/16 :goto_19

    :cond_38
    iget-boolean v2, v10, Ll9/B1;->b:Z

    if-eqz v2, :cond_39

    move v15, v11

    goto/16 :goto_17

    :cond_39
    const-string v2, "isZslCapture: preferredZsl is "

    invoke-static {v2, v15}, LE1/a0;->c(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    new-array v4, v11, [Ljava/lang/Object;

    invoke-static {v7, v2, v4}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v2, v10, Ll9/B1;->f:I

    const/4 v13, 0x1

    if-ne v2, v13, :cond_3a

    goto/16 :goto_17

    :cond_3a
    const/4 v4, 0x3

    if-ne v2, v4, :cond_3b

    const-string v2, "raw hdr zsl "

    invoke-static {v2, v15}, LE1/a0;->c(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    new-array v3, v11, [Ljava/lang/Object;

    invoke-static {v7, v2, v3}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_17

    :cond_3b
    const/4 v4, 0x4

    if-ne v2, v4, :cond_3c

    const-string v2, "raw bokeh zsl "

    invoke-static {v2, v15}, LE1/a0;->c(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    new-array v3, v11, [Ljava/lang/Object;

    invoke-static {v7, v2, v3}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_17

    :cond_3c
    sget v2, Lcom/android/camera/module/g0;->a:I

    const/16 v11, 0xbc

    if-ne v2, v11, :cond_40

    const/4 v4, 0x3

    if-ne v3, v4, :cond_3e

    invoke-virtual/range {v26 .. v26}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->O3()Z

    move-result v2

    if-eqz v2, :cond_3d

    goto :goto_13

    :cond_3d
    const/4 v15, 0x0

    goto :goto_14

    :cond_3e
    :goto_13
    const/4 v15, 0x1

    :goto_14
    if-eqz v15, :cond_3f

    const-string v2, "enable"

    goto :goto_15

    :cond_3f
    const-string v2, "disable"

    :goto_15
    const-string v3, " ZSL for SuperMoonMode"

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v11, 0x0

    new-array v3, v11, [Ljava/lang/Object;

    invoke-static {v7, v2, v3}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_17

    :cond_40
    const/4 v11, 0x0

    const/4 v13, 0x1

    if-eq v3, v13, :cond_41

    const/4 v4, 0x3

    if-eq v3, v4, :cond_44

    move/from16 v2, v31

    if-eq v3, v2, :cond_43

    move/from16 v2, v35

    if-eq v3, v2, :cond_42

    move/from16 v2, v16

    if-eq v3, v2, :cond_41

    const-string v2, "default burst zsl false. algoType = "

    invoke-static {v3, v2}, LUs/c;->b(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-array v3, v11, [Ljava/lang/Object;

    invoke-static {v7, v2, v3}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_41
    const/4 v15, 0x0

    goto :goto_17

    :cond_42
    :goto_16
    const/4 v15, 0x1

    goto :goto_17

    :cond_43
    invoke-virtual/range {v26 .. v26}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->v3()Z

    move-result v15

    goto :goto_17

    :cond_44
    iget-object v2, v10, Ll9/B1;->g:Ll9/B1$a;

    iget-boolean v2, v2, Ll9/B1$a;->e:Z

    if-nez v2, :cond_41

    invoke-virtual {v10}, Ll9/B1;->a()Z

    move-result v2

    if-eqz v2, :cond_45

    iget-object v2, v10, Ll9/B1;->g:Ll9/B1$a;

    iget-boolean v2, v2, Ll9/B1$a;->g:Z

    if-eqz v2, :cond_41

    :cond_45
    iget-object v2, v10, Ll9/B1;->g:Ll9/B1$a;

    iget-boolean v3, v2, Ll9/B1$a;->o:Z

    if-eqz v3, :cond_46

    iget-boolean v2, v2, Ll9/B1$a;->p:Z

    if-eqz v2, :cond_41

    :cond_46
    invoke-static {}, Lcom/android/camera/module/g0;->j()Z

    move-result v2

    if-nez v2, :cond_41

    invoke-virtual/range {v26 .. v26}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->O3()Z

    move-result v2

    if-eqz v2, :cond_41

    goto :goto_16

    :goto_17
    const-string v2, "createSnapParam: zsl "

    invoke-static {v2, v15}, LE1/a0;->c(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    const/4 v11, 0x0

    new-array v3, v11, [Ljava/lang/Object;

    invoke-static {v7, v2, v3}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-boolean v15, v10, Ll9/B1;->c:Z

    goto :goto_19

    :cond_47
    :goto_18
    move-object/from16 v10, v18

    :goto_19
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "create snapParamV2: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v11, 0x0

    new-array v3, v11, [Ljava/lang/Object;

    invoke-static {v5, v2, v3}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {v0, v10}, Lcom/android/camera/module/Camera2Module;->changeDefaultAlgoIfNeeded(Ll9/B1;)V

    if-nez v10, :cond_48

    invoke-virtual {v0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v2

    invoke-static {v2, v8, v9, v12}, Ll9/D1;->a(ILl9/B1$a;Landroid/hardware/camera2/CaptureResult;Z)Ll9/B1;

    move-result-object v10

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "create snapParamV1: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v3, v11, [Ljava/lang/Object;

    invoke-static {v5, v2, v3}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_48
    iget-object v2, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->T()Ll9/a;

    move-result-object v2

    invoke-virtual {v2, v10}, Ll9/a;->S0(Ll9/B1;)V

    invoke-virtual {v0, v10}, Lcom/android/camera/module/Camera2Module;->handleZslSoundAndAnim(Ll9/B1;)V

    invoke-static {}, Lcom/android/camera/data/data/I;->W()Z

    move-result v2

    if-eqz v2, :cond_49

    const/4 v11, 0x1

    invoke-virtual {v0, v11}, Lcom/xiaomi/camera/module/PhotoBase;->setNeedBlockQuickShot(Z)V

    const/4 v11, -0x1

    iput v11, v0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    const-string v1, "isSuperNightOn, and block quick shot"

    const/4 v3, 0x0

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v5, v1, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1a

    :cond_49
    const/4 v3, 0x0

    const/4 v11, -0x1

    invoke-virtual {v0}, Lcom/android/camera/module/Camera2Module;->needQuickShot()Z

    move-result v2

    if-eqz v2, :cond_4a

    const/16 v2, 0x5a

    if-eq v1, v2, :cond_4a

    iget v1, v0, Lcom/android/camera/module/Camera2Module;->mFixedShot2ShotTime:I

    if-ne v1, v11, :cond_4a

    const-string/jumbo v1, "startNormalCapture force set CameraStateConstant.IDLE"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v5, v1, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    const/4 v11, 0x1

    invoke-interface {v1, v11}, Lk6/k;->B(I)V

    invoke-virtual {v0, v11}, Lcom/android/camera/module/y;->enableCameraControls(Z)V

    goto :goto_1a

    :cond_4a
    const/4 v11, 0x1

    invoke-virtual {v0, v11}, Lcom/xiaomi/camera/module/PhotoBase;->setNeedBlockQuickShot(Z)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "isParallelSessionEnable:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/android/camera/module/Camera2Module;->isParallelSessionEnable()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", and block quick shot"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v11, 0x0

    new-array v2, v11, [Ljava/lang/Object;

    invoke-static {v5, v1, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_1a
    invoke-static {}, Lcom/android/camera/module/Camera2Module;->trackFluencyCaptureStart()V

    iget-object v1, v0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->T()Ll9/a;

    move-result-object v1

    iget-object v2, v0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {v2}, Lcom/android/camera/module/f0;->G7()Ll7/l;

    move-result-object v2

    iget-object v3, v0, Lcom/android/camera/module/Camera2Module;->mCaptureButtonStatus:Lrh/a;

    invoke-virtual {v1, v0, v2, v3}, Ll9/a;->s1(Ll9/a$j;Ll7/l;Lrh/a;)V

    const/16 v20, 0x1

    return v20
.end method

.method public startPreview()V
    .locals 10

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->T()Ll9/a;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {p0, v1}, Lcom/android/camera/module/Camera2Module;->setupCameraDeviceForPreview(Ll9/a;)V

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->updateCameraConfig()V

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->initPreviewDecoders()I

    move-result v3

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->genPreviewSurface()Landroid/view/Surface;

    move-result-object v2

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->getZoomMapSurface()Landroid/view/Surface;

    move-result-object v5

    iget v0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v0}, Lcom/android/camera/data/data/k;->B(I)Ljava/lang/String;

    iget v0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v0}, Lcom/android/camera/data/data/k;->R0(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v4, p0, Lcom/android/camera/module/Camera2Module;->mRawCallbackType:I

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getLivephotoEisSurface()Landroid/view/Surface;

    iget v6, p0, Lcom/android/camera/module/y;->mOperatingMode:I

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v7, v0, Lw6/b;->e:Z

    new-instance v8, Landroid/util/Range;

    const/16 v0, 0x78

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {v8, v9, v0}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    move-object v9, p0

    invoke-virtual/range {v1 .. v9}, Ll9/a;->Y0(Landroid/view/Surface;IILandroid/view/Surface;IZLandroid/util/Range;Lcom/android/camera/module/Camera2Module;)V

    goto :goto_0

    :cond_0
    move-object v9, p0

    iget v4, v9, Lcom/android/camera/module/Camera2Module;->mRawCallbackType:I

    invoke-virtual {v9}, Lcom/android/camera/module/Camera2Module;->getLivephotoEisSurface()Landroid/view/Surface;

    move-result-object v6

    iget v7, v9, Lcom/android/camera/module/y;->mOperatingMode:I

    iget-object p0, v9, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v8, p0, Lw6/b;->e:Z

    invoke-virtual/range {v1 .. v9}, Ll9/a;->h1(Landroid/view/Surface;IILandroid/view/Surface;Landroid/view/Surface;IZLcom/android/camera/module/Camera2Module;)V

    goto :goto_0

    :cond_1
    move-object v9, p0

    :goto_0
    iget-object p0, v9, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->c()Ll9/h;

    move-result-object p0

    if-eqz p0, :cond_2

    iget-object p0, p0, Ll9/h;->d:Landroid/hardware/camera2/CameraCharacteristics;

    sget v0, Lh3/a;->a:I

    sget v0, Lh3/b;->a:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_2

    sget-object v0, Lh3/a$a;->c:Lh3/a$a;

    const-string/jumbo v1, "startPreview: preview for camera"

    invoke-static {v0, v1, p0}, Lh3/a;->c(Lh3/a$a;Ljava/lang/String;Landroid/hardware/camera2/CameraMetadata;)V

    :cond_2
    iget-object p0, v9, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-object p0, p0, Lw6/b;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/camera/module/Camera2Module;

    if-eqz p0, :cond_3

    sget-object v0, LMp/g$c;->a:LMp/g;

    invoke-virtual {v0}, LMp/g;->a()LMp/g$b;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-boolean v1, p0, Lcom/android/camera/module/Camera2Module;->mSupportAnchorFrameAsThumbnail:Z

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object p0

    invoke-interface {p0}, Lk6/k;->f0()LSh/i;

    move-result-object p0

    invoke-virtual {v0}, LMp/g$b;->c()LMp/m;

    move-result-object v0

    if-eqz v0, :cond_3

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, v0, LMp/m;->u:Ljava/lang/ref/WeakReference;

    :cond_3
    invoke-virtual {v9}, Lcom/android/camera/module/y;->getModuleCallback()Lcom/android/camera/module/f0;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-virtual {v9}, Lcom/android/camera/module/y;->getModuleCallback()Lcom/android/camera/module/f0;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/module/f0;->Ui()LJu/A;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-virtual {v9}, Lcom/android/camera/module/y;->getModuleCallback()Lcom/android/camera/module/f0;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/module/f0;->Ui()LJu/A;

    move-result-object p0

    invoke-interface {p0}, LJu/A;->k1()LJu/x;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-virtual {v9}, Lcom/android/camera/module/y;->getModuleCallback()Lcom/android/camera/module/f0;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/module/f0;->Ui()LJu/A;

    move-result-object p0

    invoke-interface {p0}, LJu/A;->k1()LJu/x;

    move-result-object p0

    iget-object p0, p0, LJu/x;->h:LYu/c;

    if-eqz p0, :cond_4

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Object;

    const-string v0, "Camera2Module"

    const-string v1, "Set callback"

    invoke-static {v0, v1, p0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v9}, Lcom/android/camera/module/y;->getModuleCallback()Lcom/android/camera/module/f0;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/camera/module/f0;->Ui()LJu/A;

    move-result-object p0

    invoke-interface {p0}, LJu/A;->k1()LJu/x;

    move-result-object p0

    iget-object p0, p0, LJu/x;->h:LYu/c;

    invoke-static {p0}, Lcom/xiaomi/camera/mivi/MIVICaptureManager;->setInsertionFrame(LYu/c;)V

    :cond_4
    return-void
.end method

.method public startTimerCapture(I)V
    .locals 1

    iget-object v0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/android/camera/module/f0;->isActivityPaused()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/android/camera/module/Camera2Module;->startNormalCapture(I)Z

    return-void

    :cond_1
    :goto_0
    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Object;

    const-string p1, "Camera2Module"

    const-string/jumbo v0, "startNormalCapture : Activity already paused, ignore!"

    invoke-static {p1, v0, p0}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public supportAnchorFrameAsThumbnail()Z
    .locals 0
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "!isSupportMIVI2"
        type = 0x0
    .end annotation

    const/4 p0, 0x0

    return p0
.end method

.method public supportEdgeWideLDC()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic supportEvOverlap()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public supportMTKHDRReprocess()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public supportMTKMFNRAlgo()Z
    .locals 0
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "supportMtkIspHidl"
        type = 0x0
    .end annotation

    const/4 p0, 0x0

    return p0
.end method

.method public trackBeautyInfo(IZLx4/p;J)V
    .locals 2

    iget p0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    move-wide v0, p4

    move p5, p0

    move p0, p1

    move p1, p2

    move-object p2, p3

    move-wide p3, v0

    invoke-static/range {p0 .. p5}, LC7/a;->b(IZLx4/p;JI)V

    return-void
.end method

.method public trackMultiCapture()V
    .locals 9

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget v0, v0, Lm6/t;->b:I

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v1

    invoke-interface {v1}, Lk6/g;->z()Lx4/p;

    move-result-object v4

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v1

    check-cast v1, Lk6/a;

    iget-object v1, v1, Lk6/a;->q:Landroid/location/Location;

    const/4 v8, 0x1

    if-eqz v1, :cond_0

    move v5, v8

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    move v5, v1

    :goto_0
    iget-object v1, p0, Lcom/android/camera/module/Camera2Module;->mAiSceneMgr:Lm6/a;

    iget v6, v1, Lm6/a;->b:I

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v1

    invoke-interface {v1}, Lk6/k;->S()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    const/4 v3, 0x1

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lcom/android/camera/module/y;->trackGeneralInfo(ZLx4/p;ZILjava/lang/Boolean;)V

    new-instance p0, Lrh/g;

    invoke-direct {p0}, Lrh/g;-><init>()V

    iput v0, p0, Lrh/g;->a:I

    iput-boolean v8, p0, Lrh/g;->b:Z

    invoke-virtual {v2}, Lcom/android/camera/module/y;->getAppStateMgr()Lk6/b;

    move-result-object v0

    check-cast v0, Lk6/a;

    iget-object v0, v0, Lk6/a;->q:Landroid/location/Location;

    iget-object v0, v2, Lcom/android/camera/module/Camera2Module;->mAiSceneMgr:Lm6/a;

    iget v0, v0, Lm6/a;->b:I

    iput v0, p0, Lrh/g;->c:I

    iget-object v0, v2, Lcom/android/camera/module/Camera2Module;->mNightManager:Lm6/x;

    iget v0, v0, Lm6/x;->j:I

    iput v0, p0, Lrh/g;->e:I

    iget v0, v2, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v0}, Lcom/android/camera/data/data/r;->j0(I)Z

    move-result v0

    iput-boolean v0, p0, Lrh/g;->f:Z

    invoke-virtual {v2}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v0

    invoke-interface {v0}, Lk6/g;->z()Lx4/p;

    move-result-object v0

    iput-object v0, p0, Lrh/g;->g:Lx4/p;

    invoke-virtual {v2}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v0

    invoke-interface {v0}, Lk6/g;->F()Z

    move-result v0

    iput-boolean v0, p0, Lrh/g;->h:Z

    invoke-virtual {v2}, Lcom/android/camera/module/Camera2Module;->getWatermarkItem()LM1/o;

    move-result-object v0

    iput-object v0, p0, Lrh/g;->j:LM1/o;

    invoke-virtual {v2}, Lcom/android/camera/module/Camera2Module;->getJpegRotation()I

    move-result v0

    iput v0, p0, Lrh/g;->k:I

    invoke-virtual {v2}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v0

    iput v0, p0, Lrh/g;->l:I

    invoke-virtual {v2}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v0

    invoke-interface {v0}, Lk6/k;->b0()Z

    move-result v0

    iput-boolean v0, p0, Lrh/g;->m:Z

    invoke-virtual {v2}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v0

    invoke-interface {v0}, Lk6/k;->y()I

    move-result v0

    iput v0, p0, Lrh/g;->n:I

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/xiaomi/camera/effect/EffectController;->n()I

    move-result v0

    iput v0, p0, Lrh/g;->o:I

    invoke-virtual {v2, p0}, Lcom/android/camera/module/y;->trackPictureTaken(Lrh/g;)V

    return-void
.end method

.method public tryRemoveCountDownMessage()V
    .locals 2

    iget-object v0, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {v0}, LR6/l1;->Fl()V

    iget-object v0, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {v0}, LR6/l1;->tryRemoveCountDownMessage()V

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v0

    const-class v1, Lv2/w0;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv2/w0;

    invoke-virtual {v0}, Lv2/w0;->k()Z

    move-result v0

    if-nez v0, :cond_1

    const/16 v0, 0xa3

    iget p0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    if-ne v0, p0, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    invoke-static {}, LR6/n1;->a()Ljava/util/Optional;

    move-result-object p0

    new-instance v0, LE3/j;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, LE3/j;-><init>(I)V

    invoke-virtual {p0, v0}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public unRegisterProtocol()V
    .locals 2

    invoke-super {p0}, Lcom/android/camera/module/y;->unRegisterProtocol()V

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mCameraAction:Lm6/e;

    invoke-virtual {v0}, Lm6/e;->unRegisterProtocol()V

    iget-object v0, p0, Lcom/android/camera/module/y;->mTimerBurst:LR6/l1;

    invoke-interface {v0}, LO6/a;->unRegisterProtocol()V

    sget-object v0, LO6/i$a;->a:LO6/i;

    const-class v1, LR6/b1;

    invoke-virtual {v0, v1, p0}, LO6/i;->b(Ljava/lang/Class;LO6/a;)V

    const-class v1, LR6/M;

    invoke-virtual {v0, v1, p0}, LO6/i;->b(Ljava/lang/Class;LO6/a;)V

    const-class v1, LR6/n0;

    invoke-virtual {v0, v1, p0}, LO6/i;->b(Ljava/lang/Class;LO6/a;)V

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mTopConfigImpl:LR6/q1;

    invoke-interface {v0}, LO6/a;->unRegisterProtocol()V

    iget-object p0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {p0}, Lcom/android/camera/module/f0;->Nc()Lq6/b;

    move-result-object p0

    invoke-virtual {p0}, Lq6/b;->c()V

    return-void
.end method

.method public updateASD()V
    .locals 1

    invoke-virtual {p0}, Lcom/xiaomi/camera/module/PhotoBase;->needASD()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    const/4 v0, 0x1

    invoke-interface {p0, v0}, Lk6/k;->m0(Z)V

    :cond_0
    return-void
.end method

.method public updateAiScene()V
    .locals 8

    const/4 v0, 0x1

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mAiSceneMgr:Lm6/a;

    iget-object v1, p0, Lm6/a;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/camera/module/Camera2Module;

    if-nez v1, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual {v1}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v2

    invoke-interface {v2}, Lk6/k;->K0()Ll9/h0;

    move-result-object v3

    invoke-virtual {v1}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v4

    invoke-static {v4}, Lcom/android/camera/data/data/k;->i(I)Z

    move-result v4

    iget-object v5, v3, Ll9/h0;->a:Ll9/i0;

    iget-boolean v6, v5, Ll9/i0;->n1:Z

    if-eq v6, v4, :cond_1

    iput-boolean v4, v5, Ll9/i0;->n1:Z

    invoke-virtual {v3}, Ll9/h0;->d()Ljava/util/Optional;

    move-result-object v4

    new-instance v5, LK4/q;

    const/16 v6, 0xc

    invoke-direct {v5, v3, v6}, LK4/q;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v4, v5}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    :cond_1
    invoke-virtual {v1}, Lcom/android/camera/module/Camera2Module;->getAiSceneEnabled()Z

    move-result v3

    iput-boolean v3, p0, Lm6/a;->c:Z

    const/4 v3, 0x0

    iput v3, p0, Lm6/a;->b:I

    invoke-interface {v2}, Lk6/k;->K0()Ll9/h0;

    move-result-object v4

    invoke-virtual {v1}, Lcom/android/camera/module/Camera2Module;->getAiSceneEnabled()Z

    move-result v5

    invoke-virtual {v4, v5}, Ll9/h0;->l(Z)V

    iget-boolean v4, p0, Lm6/a;->c:Z

    if-eqz v4, :cond_2

    invoke-interface {v2}, Lk6/k;->c()Ll9/h;

    move-result-object v4

    invoke-static {v4}, Ll9/i;->c2(Ll9/h;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v2}, Lk6/k;->K0()Ll9/h0;

    move-result-object v4

    invoke-virtual {v4, v0}, Ll9/h0;->h(Z)V

    goto :goto_0

    :cond_2
    invoke-interface {v2}, Lk6/k;->K0()Ll9/h0;

    move-result-object v4

    invoke-virtual {v4, v3}, Ll9/h0;->h(Z)V

    :goto_0
    invoke-interface {v2}, Lk6/k;->b0()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-static {}, Lcom/android/camera/module/g0;->c()Z

    move-result v4

    if-nez v4, :cond_4

    :cond_3
    iget-boolean v4, p0, Lm6/a;->c:Z

    if-nez v4, :cond_5

    :cond_4
    invoke-interface {v2}, Lk6/k;->K0()Ll9/h0;

    move-result-object v4

    iget-boolean v5, p0, Lm6/a;->c:Z

    iget-object v6, v4, Ll9/h0;->a:Ll9/i0;

    iget-boolean v7, v6, Ll9/i0;->r1:Z

    if-eq v7, v5, :cond_5

    iput-boolean v5, v6, Ll9/i0;->r1:Z

    invoke-virtual {v4}, Ll9/h0;->d()Ljava/util/Optional;

    move-result-object v5

    new-instance v6, Ll9/A;

    invoke-direct {v6, v4, v0}, Ll9/A;-><init>(Ll9/h0;I)V

    invoke-virtual {v5, v6}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    :cond_5
    iget v4, p0, Lm6/a;->b:I

    invoke-virtual {p0, v4}, Lm6/a;->j(I)V

    iget v4, p0, Lm6/a;->b:I

    const-string/jumbo v5, "updateAiScene: aiScene "

    invoke-static {v4, v5}, LUs/c;->b(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-array v3, v3, [Ljava/lang/Object;

    const-string v6, "AiSceneManager"

    invoke-static {v6, v5, v3}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-boolean v3, LPe/c;->j:Z

    sget-object v3, LPe/c$b;->a:LPe/c;

    iget-object v5, v3, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v5}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->n2()Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-static {}, Lcom/android/camera/data/data/k;->o()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "1"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9

    iget-object v5, v3, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v5}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->x()I

    move-result v6

    if-ne v6, v0, :cond_6

    invoke-static {v4}, Lm6/a;->f(I)I

    move-result v4

    goto :goto_1

    :cond_6
    invoke-virtual {v5}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->x()I

    move-result v6

    const/4 v7, 0x2

    if-ne v6, v7, :cond_7

    invoke-static {v4}, Lm6/a;->e(I)I

    move-result v4

    goto :goto_1

    :cond_7
    invoke-virtual {v5}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->x()I

    move-result v5

    const/4 v6, 0x3

    if-ne v5, v6, :cond_8

    invoke-static {v4}, Lm6/a;->c(I)I

    move-result v4

    goto :goto_1

    :cond_8
    invoke-static {v4}, Lm6/a;->d(I)I

    move-result v4

    :goto_1
    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/xiaomi/camera/effect/EffectController;->b0(I)V

    invoke-virtual {v3}, LPe/c;->K2()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-static {v4}, Lcom/xiaomi/camera/mivi/filter/MIVILutSaver;->saveLutByFilterId(I)V

    goto :goto_2

    :cond_9
    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v3

    sget v4, Li3/b;->P:I

    invoke-virtual {v3, v4}, Lcom/xiaomi/camera/effect/EffectController;->b0(I)V

    :cond_a
    :goto_2
    invoke-interface {v2}, Lk6/k;->K0()Ll9/h0;

    move-result-object v3

    iget v4, p0, Lm6/a;->b:I

    invoke-virtual {v3, v4}, Ll9/h0;->i(I)V

    iget-boolean p0, p0, Lm6/a;->c:Z

    if-eqz p0, :cond_c

    invoke-interface {v2}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    iget-object v1, p0, Ll9/h0;->a:Ll9/i0;

    iget v2, v1, Ll9/i0;->s1:I

    const/16 v3, 0x12c

    if-eq v2, v3, :cond_b

    iput v3, v1, Ll9/i0;->s1:I

    invoke-virtual {p0}, Ll9/h0;->d()Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Ll9/l;

    invoke-direct {v2, p0, v0}, Ll9/l;-><init>(Ll9/h0;I)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    :cond_b
    :goto_3
    return-void

    :cond_c
    invoke-virtual {v1}, Lcom/android/camera/module/y;->getUserEventMgr()Lk6/j;

    move-result-object p0

    const/16 v0, 0xd

    const/16 v1, 0x95

    const/16 v2, 0xb

    const/16 v3, 0xa

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    invoke-interface {p0, v0}, Lk6/j;->updatePreferenceTrampoline([I)V

    return-void
.end method

.method public updateBeauty()V
    .locals 5

    iget v0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v1, 0xaf

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object v0

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    invoke-static {v0}, Ll9/i;->p5(Ll9/h;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    iget v1, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v3, 0xa3

    if-eq v1, v3, :cond_1

    const/16 v3, 0xa8

    if-eq v1, v3, :cond_1

    const/16 v3, 0xe7

    if-eq v1, v3, :cond_1

    const/16 v3, 0xcd

    if-eq v1, v3, :cond_1

    const/16 v3, 0xe6

    if-eq v1, v3, :cond_1

    if-nez v0, :cond_1

    goto/16 :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v0

    invoke-interface {v0}, Lk6/g;->z()Lx4/p;

    move-result-object v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v0

    new-instance v1, Lx4/p;

    invoke-direct {v1}, Lx4/p;-><init>()V

    invoke-interface {v0, v1}, Lk6/g;->h(Lx4/p;)V

    :cond_2
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v0

    invoke-interface {v0}, Lk6/g;->z()Lx4/p;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->c()Ll9/h;

    move-result-object v1

    iget v3, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v0, v1, v3}, Lcom/android/camera/data/data/k;->e0(Lx4/p;Ll9/h;I)V

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v0

    const-class v1, Lr2/M;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/M;

    iget v1, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {v0, v1}, Lr2/M;->g(I)Z

    move-result v0

    const-string v1, "Camera2Module"

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mAiSceneMgr:Lm6/a;

    iget v0, v0, Lm6/a;->b:I

    const/16 v3, 0x19

    if-ne v0, v3, :cond_4

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    new-instance v3, LH3/m;

    const/4 v4, 0x2

    invoke-direct {v3, v4}, LH3/m;-><init>(I)V

    invoke-virtual {v0, v3}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    new-instance v3, LH4/M;

    const/4 v4, 0x2

    invoke-direct {v3, v4}, LH4/M;-><init>(I)V

    invoke-virtual {v0, v3}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v3}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v0

    const-class v3, Lv2/l0;

    invoke-virtual {v0, v3}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv2/l0;

    iget-boolean v0, v0, Lv2/l0;->n:Z

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v0

    invoke-interface {v0}, Lk6/g;->z()Lx4/p;

    move-result-object v0

    const-string v3, "i:1"

    iput-object v3, v0, Lx4/p;->a:Ljava/lang/String;

    :cond_3
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v0

    invoke-interface {v0}, Lk6/g;->z()Lx4/p;

    move-result-object v0

    iget-object v0, v0, Lx4/p;->a:Ljava/lang/String;

    const-string v3, "Human scene mode detected, auto set beauty level from i:0 to "

    invoke-static {v3, v0}, LAt/a;->g(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v1, v0, v3}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "updateBeauty(): "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v3

    invoke-interface {v3}, Lk6/g;->z()Lx4/p;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1, v0, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v1

    invoke-interface {v1}, Lk6/g;->z()Lx4/p;

    move-result-object v1

    invoke-virtual {v0, v1}, Ll9/h0;->r(Lx4/p;)V

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v0

    invoke-interface {v0}, Lk6/g;->z()Lx4/p;

    move-result-object v0

    invoke-virtual {v0}, Lx4/p;->b()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mIsBeautyBodySlimOn:Z

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->updateFaceAgeAnalyze()V

    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mFaceAnim:Lo6/d;

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object p0

    invoke-interface {p0}, Lk6/g;->z()Lx4/p;

    move-result-object p0

    invoke-virtual {v0, p0}, Lo6/d;->v(Lx4/p;)V

    :cond_5
    :goto_1
    return-void
.end method

.method public updateCinematicPhoto()V
    .locals 1

    iget v0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v0}, Lcom/android/camera/data/data/I;->B(I)Z

    move-result v0

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    iget-object p0, p0, Ll9/h0;->a:Ll9/i0;

    iput-boolean v0, p0, Ll9/i0;->C1:Z

    return-void
.end method

.method public bridge synthetic updateColorSpace(LOu/a$k;)V
    .locals 0

    return-void
.end method

.method public updateContrast()V
    .locals 1
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportContrast"
        type = 0x2
    .end annotation

    sget-boolean v0, LPe/d;->j:Z

    if-eqz v0, :cond_0

    const-string v0, "5"

    goto :goto_0

    :cond_0
    const-string v0, "-1"

    :goto_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    invoke-virtual {p0, v0}, Ll9/h0;->v(I)V

    return-void
.end method

.method public updateCvType()V
    .locals 2

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getCameraManager()Lk6/k;

    move-result-object p0

    invoke-interface {p0}, Lk6/k;->T()Ll9/a;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ll9/a;->T0(Z)V

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v0

    const-class v1, Lr2/m;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/m;

    iget-boolean v0, v0, Lr2/m;->e:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/android/camera/data/data/k;->o()I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ll9/a;->T0(Z)V

    invoke-virtual {p0, v0}, Ll9/a;->A0(I)V

    return-void
.end method

.method public updateDepthExpand(Landroid/hardware/camera2/CaptureResult;Ll9/B1$a;)V
    .locals 0
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportDepthExpand"
        type = 0x2
    .end annotation

    return-void
.end method

.method public updateESPDisplay()V
    .locals 1

    invoke-super {p0}, Lcom/android/camera/module/y;->updateESPDisplay()V

    invoke-static {}, Lcom/android/camera/data/data/r;->V0()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/android/camera/data/data/A;->W()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/camera/module/Camera2Module;->onHandGestureSwitched(Z)V

    :cond_0
    return-void
.end method

.method public updateEnablePreviewThumbnail(Z)V
    .locals 2

    invoke-static {}, LPe/c;->l0()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v1}, Lcom/xiaomi/camera/module/PhotoBase;->setEnabledPreviewThumbnail(Z)V

    goto :goto_0

    :cond_0
    sget-object v0, LPe/c$b;->a:LPe/c;

    iget-object v0, v0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v0}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->g5()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isPreviewThumbnailWhenFlash()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0, v1}, Lcom/xiaomi/camera/module/PhotoBase;->setEnabledPreviewThumbnail(Z)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mParalManager:Lw6/b;

    iget-boolean v0, v0, Lw6/b;->e:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/android/camera/module/Camera2Module;->mEnableShot2Gallery:Z

    if-nez v0, :cond_2

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/android/camera/module/Camera2Module;->mMultiCap:Lm6/t;

    iget p1, p1, Lm6/t;->b:I

    if-nez p1, :cond_3

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->enablePreviewAsThumbnail()Z

    move-result p1

    if-eqz p1, :cond_3

    :cond_2
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/xiaomi/camera/module/PhotoBase;->setEnabledPreviewThumbnail(Z)V

    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-static {p1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, LK4/q;

    const/16 v1, 0x9

    invoke-direct {v0, p0, v1}, LK4/q;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1, v0}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public updateFaceAgeAnalyze()V
    .locals 3
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportFaceAgeAnalyze"
        type = 0x2
    .end annotation

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, LH3/m;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, LH3/m;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, LH4/M;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, LH4/M;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    iget-object v1, p0, Ll9/h0;->a:Ll9/i0;

    iget-boolean v2, v1, Ll9/i0;->k1:Z

    if-eq v2, v0, :cond_0

    iput-boolean v0, v1, Ll9/i0;->k1:Z

    invoke-virtual {p0}, Ll9/h0;->d()Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Ll9/L;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Ll9/L;-><init>(Ll9/h0;I)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    :cond_0
    return-void
.end method

.method public updateFilter()V
    .locals 10

    .line 1
    invoke-static {}, Lcom/android/camera/data/data/k;->Q()I

    move-result v0

    .line 2
    const-string/jumbo v1, "setEffectFilter: "

    .line 3
    invoke-static {v0, v1}, LUs/c;->b(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 4
    new-array v4, v3, [Ljava/lang/Object;

    const-string v5, "Camera2Module"

    invoke-static {v5, v2, v4}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 5
    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v2

    const-class v4, Lr2/P;

    invoke-virtual {v2, v4}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lr2/P;

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleIndex()I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/android/camera/data/data/c;->getComponentValue(I)Ljava/lang/String;

    move-result-object v2

    .line 6
    const-string v4, "0"

    invoke-static {v2, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v4, " | "

    if-nez v2, :cond_0

    .line 7
    invoke-static {}, Lg2/a;->k()Lx2/b;

    move-result-object v0

    .line 8
    sget-object v2, Lr2/t;->e:Ljava/util/List;

    .line 9
    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v2

    .line 10
    const-class v6, Lr2/t;

    invoke-virtual {v2, v6}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lv2/T;

    .line 11
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget v7, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {v2, v7}, Lv2/T;->getKey(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 12
    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v7

    .line 13
    iget v7, v7, Lv2/E0;->R:I

    .line 14
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    sget v7, Li3/b;->N:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v6, v7}, LXh/a;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 15
    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v7

    const-class v8, Lv2/U;

    invoke-virtual {v7, v8}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lv2/U;

    .line 16
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget v9, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {v7, v9}, Lv2/U;->getKey(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v2

    .line 18
    iget v2, v2, Lv2/E0;->R:I

    .line 19
    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v8, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {v7, v8}, Lv2/U;->getDefaultValue(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v2, v7}, LXh/a;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 20
    const-string/jumbo v2, "setEffectFilter portrait star: "

    .line 21
    invoke-static {v6, v0, v2, v4}, LI0/c;->a(IILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 22
    new-array v7, v3, [Ljava/lang/Object;

    invoke-static {v5, v2, v7}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    move v2, v0

    move v0, v6

    goto :goto_1

    .line 23
    :cond_0
    iget v2, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-static {v2}, Lr2/u;->l(I)Z

    move-result v2

    if-nez v2, :cond_1

    .line 24
    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v2

    const-class v6, Lv2/V;

    invoke-virtual {v2, v6}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lv2/V;

    iget v6, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {v2, v6, v0}, Lv2/V;->g(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    goto :goto_1

    .line 25
    :cond_1
    invoke-static {}, Lcom/android/camera/data/data/k;->x0()Z

    move-result v2

    if-eqz v2, :cond_2

    sget-object v2, Lcom/xiaomi/camera/cloudfilter/constant/CameraType;->CAMERA_FRONT_ID:Lcom/xiaomi/camera/cloudfilter/constant/CameraType;

    invoke-virtual {v2}, Lcom/xiaomi/camera/cloudfilter/constant/CameraType;->getValue()I

    move-result v2

    goto :goto_0

    :cond_2
    iget-object v2, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->n0()I

    move-result v2

    .line 26
    :goto_0
    invoke-static {}, Lg2/a;->i()Lbi/a;

    move-result-object v6

    check-cast v6, LA2/a$a;

    invoke-virtual {v6, v2}, LA2/a$a;->b(I)Lr2/t1;

    move-result-object v2

    .line 27
    const-class v6, Lr2/u;

    invoke-virtual {v2, v6}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lr2/u;

    iget v6, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {v2, v6, v0}, Lv2/V;->g(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 28
    :goto_1
    invoke-static {v0, v2, v1, v4}, LI0/c;->a(IILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 29
    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v5, v1, v3}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 30
    iget v1, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v3, 0x100

    if-ne v1, v3, :cond_5

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v1

    const-class v4, Lr2/D;

    invoke-virtual {v1, v4}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lr2/D;

    if-eqz v1, :cond_5

    invoke-virtual {v1, v3}, Lcom/android/camera/data/data/c;->getComponentValue(I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "M3"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    const v0, 0x10057

    const/16 v2, 0x64

    goto :goto_2

    :cond_3
    const-string v3, "M9"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const v0, 0x1004c

    const/16 v2, 0x64

    goto :goto_2

    :cond_4
    const v0, 0x10045

    const/16 v2, 0x64

    :cond_5
    :goto_2
    sget v1, Li3/b;->N:I

    if-ne v0, v1, :cond_9

    iget v3, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v1, 0xa3

    if-eq v3, v1, :cond_6

    const/16 v1, 0xab

    if-eq v3, v1, :cond_6

    const/16 v1, 0xa7

    if-eq v3, v1, :cond_6

    const/16 v1, 0xad

    if-eq v3, v1, :cond_6

    const/16 v1, 0xe4

    if-ne v3, v1, :cond_9

    :cond_6
    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v1

    const-class v4, Lr2/m;

    invoke-virtual {v1, v4}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lr2/m;

    if-eqz v1, :cond_9

    invoke-virtual {v1}, Lcom/android/camera/data/data/c;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_9

    invoke-virtual {v1, v3}, Lr2/m;->getComponentValue(I)Ljava/lang/String;

    move-result-object v1

    const-string v4, "1"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    const v0, 0x10035

    const/16 v2, 0x23

    goto :goto_3

    :cond_7
    const-string v4, "2"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    const v0, 0x10034

    const/16 v2, 0x2d

    goto :goto_3

    :cond_8
    const v0, 0x10033

    const/16 v2, 0x3c

    :cond_9
    :goto_3
    invoke-virtual {p0, v0, v2}, Lcom/android/camera/module/Camera2Module;->updateFilter(II)V

    return-void
.end method

.method public updateFilter(II)V
    .locals 3

    .line 47
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    sget v1, Li3/b;->N:I

    const/4 v2, 0x1

    if-eq v1, p1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Ll9/h0;->s(Z)V

    .line 48
    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {v1}, Lcom/android/camera/module/f0;->Ui()LJu/A;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/xiaomi/camera/effect/EffectController;->s0(LJu/A;)V

    .line 49
    sget-boolean v0, Lcom/android/camera/module/Camera2Module;->DEBUG_LUT:Z

    if-eqz v0, :cond_1

    .line 50
    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object p2

    sget-object v0, Lo3/d;->d:Lo3/d;

    const/16 v0, 0xed

    invoke-static {v2, v0}, Li3/b;->c(II)I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/xiaomi/camera/effect/EffectController;->d0(I)V

    goto :goto_1

    .line 51
    :cond_1
    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/xiaomi/camera/effect/EffectController;->e0(II)V

    .line 52
    :goto_1
    iget-object p2, p0, Lcom/android/camera/module/Camera2Module;->mAiSceneMgr:Lm6/a;

    .line 53
    iget v0, p2, Lm6/a;->b:I

    .line 54
    invoke-virtual {p2, v0}, Lm6/a;->j(I)V

    .line 55
    invoke-virtual {p0}, Lcom/android/camera/module/y;->getModuleState()Lk6/g;

    move-result-object p0

    invoke-interface {p0, p1}, Lk6/g;->c(I)V

    return-void
.end method

.method public updateFlashPreference()V
    .locals 6

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v0

    const-class v1, Lr2/y;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/y;

    iget v1, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {v0, v1}, Lr2/y;->getComponentValue(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->getRequestFlashMode()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, LLl/g;->g(ILjava/lang/String;)I

    move-result v3

    invoke-static {v2, v1}, LLl/g;->g(ILjava/lang/String;)I

    move-result v4

    if-eqz v4, :cond_0

    iget-object v4, p0, Lcom/android/camera/module/Camera2Module;->mAiSceneMgr:Lm6/a;

    invoke-virtual {v4}, Lm6/a;->i()V

    :cond_0
    invoke-virtual {p0, v1}, Lcom/android/camera/module/y;->setFlashMode(Ljava/lang/String;)V

    invoke-direct {p0, v0, v3}, Lcom/android/camera/module/Camera2Module;->handleHaloFlash(Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_1

    iput-object v0, p0, Lcom/android/camera/module/Camera2Module;->mLastFlashMode:Ljava/lang/String;

    return-void

    :cond_1
    iget-object v3, p0, Lcom/android/camera/module/Camera2Module;->mLastFlashMode:Ljava/lang/String;

    invoke-static {v0, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_6

    invoke-static {v2, v0}, LLl/g;->g(ILjava/lang/String;)I

    move-result v3

    const/16 v4, 0x67

    if-eq v3, v4, :cond_2

    invoke-static {v2, v0}, LLl/g;->g(ILjava/lang/String;)I

    move-result v2

    if-nez v2, :cond_6

    :cond_2
    iget-object v2, p0, Lcom/android/camera/module/y;->mFlashAsdManager:Lk6/h;

    iget-object v3, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v3}, Lk6/k;->b0()Z

    move-result v3

    iget-object v4, p0, Lcom/android/camera/module/y;->mHandler:Landroid/os/Handler;

    check-cast v2, Ln6/a;

    if-eqz v3, :cond_5

    iget v3, v2, Ln6/a;->a:I

    const/4 v5, -0x1

    if-ne v3, v5, :cond_3

    goto :goto_0

    :cond_3
    const/16 v5, 0x9

    if-eq v3, v5, :cond_4

    const/16 v5, 0xa

    if-ne v3, v5, :cond_6

    :cond_4
    new-instance v3, LF5/b;

    const/16 v5, 0x9

    invoke-direct {v3, v2, v5}, LF5/b;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v4, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_5
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_6
    :goto_0
    iget-object v2, p0, Lcom/android/camera/module/Camera2Module;->mLastFlashMode:Ljava/lang/String;

    invoke-static {v2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    iget-object v2, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->T()Ll9/a;

    move-result-object v2

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->T()Ll9/a;

    move-result-object v2

    invoke-virtual {v2}, Ll9/a;->o0()V

    :cond_7
    iget-object v2, p0, Lcom/android/camera/module/Camera2Module;->mLastFlashMode:Ljava/lang/String;

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_9

    const-string v2, "3"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "105"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    :cond_8
    iget-object v1, p0, Lcom/android/camera/module/y;->mFlashAsdManager:Lk6/h;

    check-cast v1, Ln6/a;

    iget v2, v1, Ln6/a;->a:I

    iput v2, v1, Ln6/a;->b:I

    :cond_9
    iput-object v0, p0, Lcom/android/camera/module/Camera2Module;->mLastFlashMode:Ljava/lang/String;

    return-void
.end method

.method public updateHighQualityPreferred()V
    .locals 4

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    invoke-static {}, Lcom/android/camera/data/data/A;->Y()Z

    move-result v0

    invoke-virtual {p0}, Ll9/h0;->d()Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lcom/android/camera/module/H;

    const/4 v3, 0x1

    invoke-direct {v2, v3, p0, v0}, Lcom/android/camera/module/H;-><init>(ILjava/lang/Object;Z)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public updateIsoRange()V
    .locals 2

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v0

    const-class v1, Lr2/S0;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/S0;

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    iget-object p0, p0, Ll9/h0;->a:Ll9/i0;

    iget-object v0, v0, Lr2/S0;->f:Landroid/util/Range;

    iget-object v1, p0, Ll9/i0;->t0:Landroid/util/Range;

    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Landroid/util/Range;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    iput-object v0, p0, Ll9/i0;->t0:Landroid/util/Range;

    :cond_1
    return-void
.end method

.method public updateLiteGalleryStatus()V
    .locals 4

    invoke-static {}, Ld6/x;->d()Ld6/x;

    move-result-object v0

    iget-boolean v0, v0, Ld6/x;->p:Z

    const-string/jumbo v1, "updateLiteGalleryStatus: status = "

    invoke-static {v0, v1}, LUs/c;->b(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "Camera2Module"

    invoke-static {v3, v1, v2}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    iget-object v1, p0, Ll9/h0;->a:Ll9/i0;

    iput v0, v1, Ll9/i0;->F1:I

    invoke-virtual {p0}, Ll9/h0;->d()Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Ll9/r;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Ll9/r;-><init>(Ll9/h0;I)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public updateLocation()Landroid/location/Location;
    .locals 0

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isTestImageCaptureWithoutLocation()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-static {}, Li6/b;->j()Li6/b;

    move-result-object p0

    iget-object p0, p0, Li6/b;->a:Li6/a;

    invoke-interface {p0}, Li6/a;->c()Landroid/location/Location;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public updateMfnr(Z)V
    .locals 3
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportMfnr"
        type = 0x2
    .end annotation

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isUseSwMfnr()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    move v2, v1

    goto/16 :goto_1

    :cond_1
    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    iget p1, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v0, 0xaf

    const/4 v2, 0x1

    if-ne p1, v0, :cond_3

    sget-boolean p1, LPe/c;->j:Z

    sget-object p1, LPe/c$b;->a:LPe/c;

    iget-object p1, p1, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {p1}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->V2()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object p1

    const-class v0, Lr2/h0;

    invoke-virtual {p1, v0}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lr2/h0;

    invoke-virtual {p1}, Lr2/h0;->J()Z

    move-result p1

    if-eqz p1, :cond_3

    goto/16 :goto_1

    :cond_3
    iget p1, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const/16 v0, 0xba

    if-ne p1, v0, :cond_4

    sget-boolean p1, LPe/c;->j:Z

    sget-object p1, LPe/c$b;->a:LPe/c;

    iget-object p1, p1, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_4
    iget-boolean p1, p0, Lcom/android/camera/module/Camera2Module;->mMFNRReplaceSRWhenMotion:Z

    if-eqz p1, :cond_5

    goto :goto_1

    :cond_5
    iget-object p1, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    iget p1, p1, LE1/h4;->b:I

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->b0()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-direct {p0}, Lcom/android/camera/module/Camera2Module;->enableFrontMFNR()Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_0

    :cond_6
    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->getActualCameraId()I

    move-result p1

    invoke-static {p1}, Lv6/f;->d0(I)Z

    move-result p1

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->c()Ll9/h;

    move-result-object p1

    invoke-static {p1}, Ll9/i;->F1(Ll9/h;)Z

    move-result p1

    if-eqz p1, :cond_7

    goto :goto_1

    :cond_7
    sget-object p1, LPe/c$b;->a:LPe/c;

    iget-object p1, p1, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {p1}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->f5()Z

    move-result p1

    if-nez p1, :cond_8

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getZoomManager()Lh9/a;

    move-result-object p1

    invoke-interface {p1}, Lh9/a;->g1()F

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float p1, p1, v0

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->b0()Z

    move-result p1

    if-nez p1, :cond_8

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->getActualCameraId()I

    move-result p1

    invoke-static {p1}, Lv6/f;->f0(I)Z

    move-result p1

    if-nez p1, :cond_8

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->l()Z

    move-result p1

    if-nez p1, :cond_8

    goto/16 :goto_0

    :cond_8
    :goto_1
    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->T()Ll9/a;

    move-result-object p1

    if-eqz p1, :cond_a

    iget-object p1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p1}, Lk6/k;->T()Ll9/a;

    move-result-object p1

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Ll9/a;->Q()Z

    move-result p1

    if-nez p1, :cond_a

    const-string/jumbo p1, "setMfnr to "

    invoke-static {p1, v2}, LE1/a0;->c(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "Camera2Module"

    invoke-static {v1, p1, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v2, :cond_9

    invoke-static {}, Lcom/android/camera/data/data/A;->Y()Z

    move-result p1

    if-nez p1, :cond_9

    sget-object p1, LPe/c$b;->a:LPe/c;

    iget-object p1, p1, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {p1}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->a0()I

    move-result p1

    goto :goto_2

    :cond_9
    const/4 p1, -0x1

    :goto_2
    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    invoke-virtual {p0, p1, v2}, Ll9/h0;->P(IZ)V

    :cond_a
    return-void
.end method

.method public updateOnTripMode()V
    .locals 3

    iget-object v0, p0, Lcom/android/camera/module/y;->mFlashAsdManager:Lk6/h;

    check-cast v0, Ln6/a;

    iget-object v0, v0, Ln6/a;->c:[Lja/r$a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->K0()Ll9/h0;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/module/y;->mFlashAsdManager:Lk6/h;

    check-cast p0, Ln6/a;

    iget-object p0, p0, Ln6/a;->c:[Lja/r$a;

    iget-object v1, v0, Ll9/h0;->a:Ll9/i0;

    iput-object p0, v1, Ll9/i0;->t2:[Lja/r$a;

    invoke-virtual {v0}, Ll9/h0;->d()Ljava/util/Optional;

    move-result-object p0

    new-instance v1, Ll9/A;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Ll9/A;-><init>(Ll9/h0;I)V

    invoke-virtual {p0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    :cond_0
    return-void
.end method

.method public updatePortraitBokehRole()V
    .locals 5

    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object v0

    invoke-virtual {v0}, Lu2/V;->N()Z

    move-result v0

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v1

    const-string v2, "pref_ultra_wide_bokeh_enabled"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, LXh/a;->h(Ljava/lang/String;Z)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/android/camera/data/data/I;->H()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v1

    const-class v4, Lv2/C0;

    invoke-virtual {v1, v4}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv2/C0;

    invoke-virtual {v1}, Lv2/C0;->r()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v1

    iget v1, v1, Lv2/E0;->A:I

    if-lez v1, :cond_2

    :cond_1
    move v3, v2

    :cond_2
    if-nez v3, :cond_4

    invoke-static {}, Lv6/f;->R()Lv6/f;

    move-result-object v1

    iget-object v1, v1, Lv6/f;->a:Lv6/b;

    invoke-interface {v1}, Lv6/a;->k()Z

    move-result v1

    if-nez v1, :cond_4

    if-nez v0, :cond_3

    invoke-static {}, Lv6/f;->R()Lv6/f;

    move-result-object v1

    iget-object v1, v1, Lv6/f;->a:Lv6/b;

    invoke-interface {v1}, Lv6/a;->h()Z

    move-result v1

    if-nez v1, :cond_5

    :cond_3
    if-eqz v0, :cond_4

    invoke-static {}, Lv6/f;->R()Lv6/f;

    move-result-object v1

    invoke-virtual {v1}, Lv6/f;->l()I

    move-result v1

    if-lez v1, :cond_4

    goto :goto_0

    :cond_4
    move v2, v3

    :cond_5
    :goto_0
    if-eqz v2, :cond_6

    const/16 v1, 0x3f

    goto :goto_1

    :cond_6
    const/16 v1, 0x3d

    :goto_1
    invoke-static {}, Lcom/android/camera/data/data/I;->H()Z

    move-result v2

    if-nez v2, :cond_7

    invoke-static {}, Lcom/android/camera/data/data/k;->x0()Z

    move-result v2

    invoke-static {v0, v2}, Ll9/r0;->d(ZZ)Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getZoomManager()Lh9/a;

    move-result-object v1

    invoke-interface {v1}, Lh9/a;->g1()F

    move-result v1

    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v2

    const-class v3, Lv2/j0;

    invoke-virtual {v2, v3}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lv2/j0;

    invoke-virtual {v2, v1, v0}, Lv2/j0;->A(FZ)F

    move-result v1

    invoke-static {v1, v0}, Ll9/r0;->c(FZ)I

    move-result v2

    invoke-static {v1, v0}, Ll9/r0;->b(FZ)I

    move-result v0

    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->K0()Ll9/h0;

    move-result-object v1

    iget-object v1, v1, Ll9/h0;->a:Ll9/i0;

    iput v0, v1, Ll9/i0;->A2:I

    move v1, v2

    :cond_7
    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0, v1}, Lk6/k;->z(I)V

    return-void
.end method

.method public updatePortraitRepairEnable()V
    .locals 1
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportPortraitRepair"
        type = 0x2
    .end annotation

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    invoke-static {}, Lcom/android/camera/data/data/k;->Z0()Z

    move-result v0

    iget-object p0, p0, Ll9/h0;->a:Ll9/i0;

    iput-boolean v0, p0, Ll9/i0;->J0:Z

    return-void
.end method

.method public updatePreviewSurface()V
    .locals 5

    invoke-super {p0}, Lcom/android/camera/module/y;->updatePreviewSurface()V

    iget-object v0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string p0, "Camera2Module"

    const-string/jumbo v0, "updatePreviewSurface failed because activity is null"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_0
    iget-object v2, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->a()Landroid/util/Size;

    move-result-object v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->a()Landroid/util/Size;

    move-result-object v2

    invoke-virtual {v2}, Landroid/util/Size;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v3}, Lk6/k;->a()Landroid/util/Size;

    move-result-object v3

    invoke-virtual {v3}, Landroid/util/Size;->getHeight()I

    move-result v3

    invoke-virtual {p0, v2, v3}, Lcom/android/camera/module/y;->updateCameraScreenNailSize(II)V

    :cond_1
    const-string v2, "Camera2Module"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "updatePreviewSurface: surfaceTexture = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Lcom/android/camera/module/f0;->D0()LWu/e;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2, v3, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-interface {v0}, Lcom/android/camera/module/f0;->D0()LWu/e;

    move-result-object v1

    invoke-interface {v1}, LWu/e;->g()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-interface {v0}, Lcom/android/camera/module/f0;->v()J

    move-result-wide v2

    invoke-interface {v1, v2, v3}, Lk6/g;->N(J)V

    :cond_2
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->z0()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v2}, Lk6/k;->T()Ll9/a;

    move-result-object v2

    if-eqz v2, :cond_3

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->T()Ll9/a;

    move-result-object p0

    invoke-interface {v0}, Lcom/android/camera/module/f0;->D0()LWu/e;

    move-result-object v0

    invoke-interface {v0}, LWu/e;->h()Landroid/view/Surface;

    move-result-object v0

    invoke-virtual {p0, v0}, Ll9/a;->w1(Landroid/view/Surface;)Z

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_3
    :goto_0
    monitor-exit v1

    return-void

    :goto_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public updateQuickshotISORight4HWMFNR(ZZZ)V
    .locals 0
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportQuickshotIsoThresholds"
        type = 0x2
    .end annotation

    iput-boolean p1, p0, Lcom/android/camera/module/Camera2Module;->mIsISORight4HWMFNR:Z

    iput-boolean p2, p0, Lcom/android/camera/module/Camera2Module;->mIsISORight4MFNRReplaceSR:Z

    iput-boolean p3, p0, Lcom/android/camera/module/Camera2Module;->mShouldDoMFNR:Z

    return-void
.end method

.method public updateRawCapture()V
    .locals 0

    return-void
.end method

.method public updateSATZooming(I)V
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p0, p1, v0}, Lcom/android/camera/module/Camera2Module;->updateSATZooming(IZ)V

    return-void
.end method

.method public updateSATZooming(IZ)V
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getZoomManager()Lh9/a;

    move-result-object v1

    invoke-interface {v1, p1}, Lh9/a;->q(I)B

    move-result p1

    invoke-interface {v0, p1, p2}, Lk6/k;->s0(BZ)V

    const/16 p1, 0x5d

    .line 3
    filled-new-array {p1}, [I

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/camera/module/y;->updatePreferenceInWorkThread([I)V

    return-void
.end method

.method public updateSaturation()V
    .locals 2

    invoke-static {}, Lcom/xiaomi/camera/basic/Global;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f140f3a

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    invoke-virtual {p0, v0}, Ll9/h0;->U(I)V

    return-void
.end method

.method public updateSharpness()V
    .locals 1

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->c()Ll9/h;

    move-result-object v0

    invoke-static {v0}, Ll9/i;->n0(Ll9/h;)I

    move-result v0

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    invoke-virtual {p0, v0}, Ll9/h0;->W(I)V

    return-void
.end method

.method public updateSmartCompositionCropState(I)V
    .locals 3

    invoke-static {}, Lg2/a;->g()Lu2/V;

    move-result-object v0

    const-class v1, Lu2/G;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lu2/G;

    iget-boolean v0, v0, Lu2/G;->a:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string/jumbo v0, "updateSmartCompositionCropState: "

    invoke-static {p1, v0}, LUs/c;->b(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "Camera2Module"

    invoke-static {v2, v0, v1}, Lcom/android/camera/log/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0, p1}, Lk6/k;->updateSmartCompositionCropState(I)V

    const/16 p1, 0x9d

    filled-new-array {p1}, [I

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/camera/module/y;->updatePreferenceInWorkThread([I)V

    return-void
.end method

.method public updateSoftLightRing()V
    .locals 2

    invoke-static {}, Lf2/a;->k()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v0

    sget-object v1, Lf2/a;->f:Lf2/a;

    iget-boolean v1, v1, Lf2/a;->a:Z

    iget-object p0, p0, Lcom/android/camera/module/y;->mCallback:Lcom/android/camera/module/f0;

    invoke-interface {p0}, Lcom/android/camera/module/f0;->Ui()LJu/A;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lcom/xiaomi/camera/effect/EffectController;->t0(ZLJu/A;)V

    :cond_0
    return-void
.end method

.method public updateStyleLoadAndUse()V
    .locals 4

    invoke-static {}, Lcom/android/camera/data/data/I;->R0()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v0

    const-class v1, Lr2/f1;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/f1;

    iget v1, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {v0, v1}, Lr2/f1;->getComponentValue(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    :cond_1
    iget-object v1, p0, Lcom/android/camera/module/Camera2Module;->mCamStyleWorkspaceItem:Lcom/android/camera/features/mode/capture/e;

    if-eqz v1, :cond_2

    iget-object v1, v1, LU9/Q;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    iget-object v1, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v1}, Lk6/k;->b0()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-static {}, LK2/b;->a0()Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_0

    :cond_3
    iget v1, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const-string v2, "MiCamStyleRear"

    const-class v3, Lcom/android/camera/features/mode/capture/l;

    invoke-static {v1, v2, v3, v0}, LU9/Q;->O(ILjava/lang/String;Ljava/lang/Class;Ljava/lang/String;)LU9/Q;

    move-result-object v0

    check-cast v0, Lcom/android/camera/features/mode/capture/e;

    iput-object v0, p0, Lcom/android/camera/module/Camera2Module;->mCamStyleWorkspaceItem:Lcom/android/camera/features/mode/capture/e;

    goto :goto_1

    :cond_4
    :goto_0
    iget v1, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    const-string v2, "MiCamStyleFront"

    const-class v3, Lcom/android/camera/features/mode/capture/j;

    invoke-static {v1, v2, v3, v0}, LU9/Q;->O(ILjava/lang/String;Ljava/lang/Class;Ljava/lang/String;)LU9/Q;

    move-result-object v0

    check-cast v0, Lcom/android/camera/features/mode/capture/e;

    iput-object v0, p0, Lcom/android/camera/module/Camera2Module;->mCamStyleWorkspaceItem:Lcom/android/camera/features/mode/capture/e;

    :goto_1
    iget-object v0, p0, Lcom/android/camera/module/Camera2Module;->mCamStyleWorkspaceItem:Lcom/android/camera/features/mode/capture/e;

    if-nez v0, :cond_5

    :goto_2
    return-void

    :cond_5
    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/module/Camera2Module;->mCamStyleWorkspaceItem:Lcom/android/camera/features/mode/capture/e;

    invoke-virtual {p0}, Lcom/android/camera/module/y;->getActivity()Landroidx/fragment/app/l;

    iget-boolean v2, v1, LU9/Q;->p:Z

    if-nez v2, :cond_6

    iget-object v1, v1, LU9/Q;->l:Ljava/lang/String;

    goto :goto_3

    :cond_6
    const-string v1, ""

    :goto_3
    iput-object v1, v0, Lcom/xiaomi/camera/effect/EffectController;->Y:Ljava/lang/String;

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v0

    iget-object v1, p0, Lcom/android/camera/module/Camera2Module;->mCamStyleWorkspaceItem:Lcom/android/camera/features/mode/capture/e;

    iget-object v1, v1, LU9/Q;->t:Ljava/lang/String;

    iput-object v1, v0, Lcom/xiaomi/camera/effect/EffectController;->X:Ljava/lang/String;

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v0

    iget-object p0, p0, Lcom/android/camera/module/Camera2Module;->mCamStyleWorkspaceItem:Lcom/android/camera/features/mode/capture/e;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public updateStyleNoise()V
    .locals 2

    invoke-static {}, Lcom/android/camera/data/data/I;->R0()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v0

    const-class v1, Lr2/X0;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/X0;

    invoke-virtual {p0, v0}, Lcom/android/camera/module/Camera2Module;->getComponentManuallyStyleValue(Lr2/e1;)I

    move-result p0

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/xiaomi/camera/effect/EffectController;->k0(I)V

    :cond_0
    return-void
.end method

.method public updateStyleSoftLight()V
    .locals 4

    invoke-static {}, Lcom/android/camera/data/data/I;->R0()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v0

    const-class v1, Lr2/d1;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/d1;

    invoke-virtual {p0, v0}, Lcom/android/camera/module/Camera2Module;->getComponentManuallyStyleValue(Lr2/e1;)I

    move-result v1

    iget p0, p0, Lcom/android/camera/module/y;->mModuleIndex:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Lv2/i0;->o(I)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    move v1, v0

    :cond_0
    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "setPictureTypeSoftLight: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v0, v0, [Ljava/lang/Object;

    const-string v3, "EffectController"

    invoke-static {v3, v2, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput v1, p0, Lcom/xiaomi/camera/effect/EffectController;->J:I

    invoke-virtual {p0}, Lcom/xiaomi/camera/effect/EffectController;->g0()V

    :cond_1
    return-void
.end method

.method public updateStyleTemperature()V
    .locals 2

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v0

    const-class v1, Lr2/u0;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/u0;

    invoke-virtual {p0, v0}, Lcom/android/camera/module/Camera2Module;->getComponentManuallyStyleValue(Lr2/e1;)I

    move-result v0

    invoke-static {}, Lcom/android/camera/data/data/I;->R0()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/xiaomi/camera/effect/EffectController;->l0(I)V

    return-void

    :cond_0
    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    invoke-virtual {p0, v0}, Ll9/h0;->y(I)V

    return-void
.end method

.method public updateStyleTexture()V
    .locals 2

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v0

    const-class v1, Lr2/j1;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/j1;

    invoke-virtual {p0, v0}, Lcom/android/camera/module/Camera2Module;->getComponentManuallyStyleValue(Lr2/e1;)I

    move-result v0

    invoke-static {}, Lcom/android/camera/data/data/I;->R0()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/xiaomi/camera/effect/EffectController;->m0(I)V

    return-void

    :cond_0
    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    invoke-virtual {p0, v0}, Ll9/h0;->z(I)V

    return-void
.end method

.method public updateStyleTone()V
    .locals 2

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v0

    const-class v1, Lr2/l1;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/l1;

    invoke-virtual {p0, v0}, Lcom/android/camera/module/Camera2Module;->getComponentManuallyStyleValue(Lr2/e1;)I

    move-result v0

    invoke-static {}, Lcom/android/camera/data/data/I;->R0()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/xiaomi/camera/effect/EffectController;->n0(I)V

    return-void

    :cond_0
    invoke-static {}, Lg2/a;->j()Lv2/E0;

    move-result-object v1

    iget-boolean v1, v1, Lv2/E0;->O:Z

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/xiaomi/camera/effect/EffectController;->u0(I)V

    return-void

    :cond_1
    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    invoke-virtual {p0, v0}, Ll9/h0;->x(I)V

    return-void
.end method

.method public updateStyleTune()V
    .locals 2

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v0

    const-class v1, Lr2/w0;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/w0;

    invoke-virtual {p0, v0}, Lcom/android/camera/module/Camera2Module;->getComponentManuallyStyleValue(Lr2/e1;)I

    move-result v0

    invoke-static {}, Lcom/android/camera/data/data/I;->R0()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/xiaomi/camera/effect/EffectController;->o0(I)V

    return-void

    :cond_0
    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    invoke-virtual {p0, v0}, Ll9/h0;->A(I)V

    return-void
.end method

.method public updateStyleVibrance()V
    .locals 2

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v0

    const-class v1, Lr2/n1;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/n1;

    invoke-virtual {p0, v0}, Lcom/android/camera/module/Camera2Module;->getComponentManuallyStyleValue(Lr2/e1;)I

    move-result v0

    invoke-static {}, Lcom/android/camera/data/data/I;->R0()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/xiaomi/camera/effect/EffectController;->p0(I)V

    return-void

    :cond_0
    invoke-static {}, Lcom/android/camera/data/data/I;->Q0()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/xiaomi/camera/effect/EffectController;->v0(I)V

    return-void

    :cond_1
    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    invoke-virtual {p0, v0}, Ll9/h0;->x(I)V

    return-void
.end method

.method public updateStyleVignette()V
    .locals 2

    invoke-static {}, Lcom/android/camera/data/data/I;->R0()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v0

    const-class v1, Lr2/p1;

    invoke-virtual {v0, v1}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/p1;

    invoke-virtual {p0, v0}, Lcom/android/camera/module/Camera2Module;->getComponentManuallyStyleValue(Lr2/e1;)I

    move-result p0

    invoke-static {}, Lcom/xiaomi/camera/effect/EffectController;->u()Lcom/xiaomi/camera/effect/EffectController;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/xiaomi/camera/effect/EffectController;->q0(I)V

    :cond_0
    return-void
.end method

.method public updateSuperResolution()V
    .locals 6
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportSuperResolution"
        type = 0x0
    .end annotation

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->checkSuperResolutionValid()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    :cond_0
    invoke-static {}, Lcom/android/camera/data/data/r;->m0()Z

    move-result v0

    const-string v1, "Camera2Module"

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    invoke-static {}, Lg2/a;->a()Lr2/t1;

    move-result-object v0

    const-class v3, Lr2/h0;

    invoke-virtual {v0, v3}, LXh/b;->x(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr2/h0;

    invoke-virtual {v0}, Lr2/h0;->J()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-boolean v0, LPe/c;->j:Z

    sget-object v0, LPe/c$b;->a:LPe/c;

    iget-object v3, v0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v3}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->V2()Z

    move-result v3

    if-eqz v3, :cond_1

    const-string p0, "UltraPixel: digital zoom, disable SR"

    new-array v0, v2, [Ljava/lang/Object;

    invoke-static {v1, p0, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_1
    iget-object v0, v0, LPe/c;->e:L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;

    invoke-virtual {v0}, L䨦䨪䨨䩫䨨䨬䩫䨡䨠䨳䨬䨦䨠䩫䨦䨪䨨䨨䨪䨫䩫䨆䨪䨨䨨䨪䨫;->U2()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "UltraPixel: optical zoom, disable SR"

    new-array v0, v2, [Ljava/lang/Object;

    invoke-static {v1, p0, v0}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_2
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->getZoomManager()Lh9/a;

    move-result-object v0

    invoke-interface {v0}, Lh9/a;->g1()F

    move-result v0

    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isMfnrNeeded()Z

    move-result v3

    if-eqz v3, :cond_4

    iget-object v0, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {v0}, LE1/h4;->b()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object p0, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {p0}, LE1/h4;->d()V

    return-void

    :cond_3
    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    invoke-virtual {p0, v2}, Ll9/h0;->a0(Z)V

    return-void

    :cond_4
    sget-boolean v3, LPe/d;->i:Z

    if-eqz v3, :cond_7

    iget-object v3, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v3}, Lk6/k;->T()Ll9/a;

    move-result-object v3

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v3}, Lk6/k;->T()Ll9/a;

    move-result-object v3

    invoke-virtual {v3}, Ll9/a;->H()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_5

    goto :goto_0

    :cond_5
    move v4, v2

    :goto_0
    invoke-virtual {p0}, Lcom/android/camera/module/Camera2Module;->isFallbackToWide()Z

    move-result v3

    if-eqz v3, :cond_7

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "currentZoomRatio: "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, "isUW: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v1, v0, v3}, Lcom/android/camera/log/Log;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {v0}, LE1/h4;->b()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object p0, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {p0}, LE1/h4;->d()V

    return-void

    :cond_6
    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    invoke-virtual {p0, v2}, Ll9/h0;->a0(Z)V

    return-void

    :cond_7
    invoke-static {}, Lcom/android/camera/data/data/I;->W()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {v0}, LE1/h4;->b()Z

    move-result v0

    if-eqz v0, :cond_8

    iget-object p0, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    invoke-virtual {p0}, LE1/h4;->d()V

    :cond_8
    :goto_1
    return-void

    :cond_9
    iget-object v0, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    iget v0, v0, LE1/h4;->b:I

    if-nez v0, :cond_a

    iget-object p0, p0, Lcom/android/camera/module/y;->mMutexModePicker:LE1/h4;

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, LE1/h4;->e(I)V

    :cond_a
    return-void
.end method

.method public updateTrackEye()V
    .locals 4
    .annotation build Lcom/android/camera/jacoco/JacocoIgnore;
        ignore = false
        key = "isSupportTrackEye"
        type = 0x2
    .end annotation

    invoke-static {}, Lcom/android/camera/data/data/k;->w1()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {v0}, Lk6/k;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    iget-object v2, p0, Lcom/android/camera/module/y;->mModuleStateMgr:Lk6/g;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Lcom/android/camera/module/y;->mCameraManager:Lk6/k;

    invoke-interface {p0}, Lk6/k;->K0()Ll9/h0;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "setTrackEyeEnable "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    const-string v3, "CameraConfigManager"

    invoke-static {v3, v2, v1}, Lcom/android/camera/log/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Ll9/h0;->a:Ll9/i0;

    iget-boolean v2, v1, Ll9/i0;->a3:Z

    if-eq v2, v0, :cond_1

    iput-boolean v0, v1, Ll9/i0;->a3:Z

    invoke-virtual {p0}, Ll9/h0;->d()Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Ll9/x;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Ll9/x;-><init>(Ll9/h0;I)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    :cond_1
    return-void
.end method
