.class public Lcom/samsung/android/allshare/ERROR;
.super Ljava/lang/Object;

.field public static CONTENT_NOT_AVAILABLE:Lcom/samsung/android/allshare/ERROR;
.field public static FAIL:Lcom/samsung/android/allshare/ERROR;
.field public static PERMISSION_NOT_ALLOWED:Lcom/samsung/android/allshare/ERROR;
.field public static SUCCESS:Lcom/samsung/android/allshare/ERROR;

.method static constructor <clinit>()V
    .locals 1
    new-instance v0, Lcom/samsung/android/allshare/ERROR;
    invoke-direct {v0}, Lcom/samsung/android/allshare/ERROR;-><init>()V
    sput-object v0, Lcom/samsung/android/allshare/ERROR;->SUCCESS:Lcom/samsung/android/allshare/ERROR;
    new-instance v0, Lcom/samsung/android/allshare/ERROR;
    invoke-direct {v0}, Lcom/samsung/android/allshare/ERROR;-><init>()V
    sput-object v0, Lcom/samsung/android/allshare/ERROR;->CONTENT_NOT_AVAILABLE:Lcom/samsung/android/allshare/ERROR;
    new-instance v0, Lcom/samsung/android/allshare/ERROR;
    invoke-direct {v0}, Lcom/samsung/android/allshare/ERROR;-><init>()V
    sput-object v0, Lcom/samsung/android/allshare/ERROR;->FAIL:Lcom/samsung/android/allshare/ERROR;
    new-instance v0, Lcom/samsung/android/allshare/ERROR;
    invoke-direct {v0}, Lcom/samsung/android/allshare/ERROR;-><init>()V
    sput-object v0, Lcom/samsung/android/allshare/ERROR;->PERMISSION_NOT_ALLOWED:Lcom/samsung/android/allshare/ERROR;
    return-void
.end method

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method
