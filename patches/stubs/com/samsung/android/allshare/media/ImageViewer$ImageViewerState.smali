.class public Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
.super Ljava/lang/Object;

.field public static CONTENT_CHANGED:Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
.field public static SHOWING:Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
.field public static STOPPED:Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;

.method static constructor <clinit>()V
    .locals 1
    new-instance v0, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
    invoke-direct {v0}, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;-><init>()V
    sput-object v0, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;->CONTENT_CHANGED:Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
    new-instance v0, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
    invoke-direct {v0}, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;-><init>()V
    sput-object v0, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;->SHOWING:Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
    new-instance v0, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
    invoke-direct {v0}, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;-><init>()V
    sput-object v0, Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;->STOPPED:Lcom/samsung/android/allshare/media/ImageViewer$ImageViewerState;
    return-void
.end method

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method
