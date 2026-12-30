.class public Lcom/mahdi/galleryport/SecMediaProvider;
.super Landroid/content/ContentProvider;
.source "SecMediaProvider.java"


# static fields
.field private static final COLS:[Ljava/lang/String;

.field private static final NO_COL:Ljava/util/regex/Pattern;

.field private static final NO_TABLE:Ljava/util/regex/Pattern;

.field private static final SEC_COLS:[Ljava/lang/String;

.field private static final TABLES:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "SecMediaProvider"


# instance fields
.field private db:Landroid/database/sqlite/SQLiteDatabase;

.field private dbBuiltAt:J


# direct methods
.method static constructor <clinit>()V
    .registers 25

    .line 35
    const/16 v0, 0x2f

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "_id"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "_data"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "_size"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const-string v2, "_display_name"

    const/4 v6, 0x3

    aput-object v2, v1, v6

    const-string v2, "title"

    const/4 v7, 0x4

    aput-object v2, v1, v7

    const-string v2, "mime_type"

    const/4 v8, 0x5

    aput-object v2, v1, v8

    const-string v2, "date_added"

    const/4 v9, 0x6

    aput-object v2, v1, v9

    const-string v2, "date_modified"

    const/4 v10, 0x7

    aput-object v2, v1, v10

    const-string v2, "date_taken"

    const/16 v11, 0x8

    aput-object v2, v1, v11

    const-string v2, "media_type"

    const/16 v12, 0x9

    aput-object v2, v1, v12

    const-string v2, "bucket_id"

    const/16 v13, 0xa

    aput-object v2, v1, v13

    const-string v2, "bucket_display_name"

    const/16 v14, 0xb

    aput-object v2, v1, v14

    const-string v2, "width"

    const/16 v15, 0xc

    aput-object v2, v1, v15

    const-string v2, "height"

    const/16 v16, 0xd

    aput-object v2, v1, v16

    const-string v2, "duration"

    const/16 v0, 0xe

    aput-object v2, v1, v0

    const-string v2, "orientation"

    const/16 v18, 0xf

    aput-object v2, v1, v18

    const-string v2, "is_pending"

    const/16 v19, 0x10

    aput-object v2, v1, v19

    const-string v2, "is_trashed"

    const/16 v20, 0x11

    aput-object v2, v1, v20

    const-string v2, "relative_path"

    const/16 v21, 0x12

    aput-object v2, v1, v21

    const-string v2, "volume_name"

    const/16 v22, 0x13

    aput-object v2, v1, v22

    const-string v2, "latitude"

    const/16 v23, 0x14

    aput-object v2, v1, v23

    const/16 v2, 0x15

    const-string v24, "longitude"

    aput-object v24, v1, v2

    const/16 v2, 0x16

    const-string v24, "artist"

    aput-object v24, v1, v2

    const/16 v2, 0x17

    const-string v24, "album"

    aput-object v24, v1, v2

    const/16 v2, 0x18

    const-string v24, "composer"

    aput-object v24, v1, v2

    const/16 v2, 0x19

    const-string v24, "genre"

    aput-object v24, v1, v2

    const/16 v2, 0x1a

    const-string v24, "year"

    aput-object v24, v1, v2

    const/16 v2, 0x1b

    const-string v24, "track"

    aput-object v24, v1, v2

    const/16 v2, 0x1c

    const-string v24, "resolution"

    aput-object v24, v1, v2

    const/16 v2, 0x1d

    const-string v24, "description"

    aput-object v24, v1, v2

    const/16 v2, 0x1e

    const-string v24, "datetaken"

    aput-object v24, v1, v2

    const/16 v2, 0x1f

    const-string v24, "mini_thumb_magic"

    aput-object v24, v1, v2

    const/16 v2, 0x20

    const-string v24, "parent"

    aput-object v24, v1, v2

    const/16 v2, 0x21

    const-string v24, "storage_id"

    aput-object v24, v1, v2

    const/16 v2, 0x22

    const-string v24, "primary_directory"

    aput-object v24, v1, v2

    const/16 v2, 0x23

    const-string v24, "secondary_directory"

    aput-object v24, v1, v2

    const/16 v2, 0x24

    const-string v24, "owner_package_name"

    aput-object v24, v1, v2

    const/16 v2, 0x25

    const-string v24, "is_favorite"

    aput-object v24, v1, v2

    const/16 v2, 0x26

    const-string v24, "is_drm"

    aput-object v24, v1, v2

    const/16 v2, 0x27

    const-string v24, "generation_added"

    aput-object v24, v1, v2

    const/16 v2, 0x28

    const-string v24, "generation_modified"

    aput-object v24, v1, v2

    const/16 v2, 0x29

    const-string v24, "xmp"

    aput-object v24, v1, v2

    const/16 v2, 0x2a

    const-string v24, "document_id"

    aput-object v24, v1, v2

    const/16 v2, 0x2b

    const-string v24, "instance_id"

    aput-object v24, v1, v2

    const/16 v2, 0x2c

    const-string v24, "original_document_id"

    aput-object v24, v1, v2

    const/16 v2, 0x2d

    const-string v24, "transcode_status"

    aput-object v24, v1, v2

    const/16 v2, 0x2e

    const-string v24, "special_format"

    aput-object v24, v1, v2

    sput-object v1, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    .line 49
    const/16 v1, 0x4f

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "group_type INTEGER DEFAULT 0"

    aput-object v2, v1, v3

    const-string v2, "group_id INTEGER DEFAULT 0"

    aput-object v2, v1, v4

    const-string v2, "burst_group_id INTEGER DEFAULT 0"

    aput-object v2, v1, v5

    const-string v2, "best_image INTEGER DEFAULT 0"

    aput-object v2, v1, v6

    const-string v2, "is_hide INTEGER DEFAULT 0"

    aput-object v2, v1, v7

    const-string v2, "is_cloud INTEGER DEFAULT 0"

    aput-object v2, v1, v8

    const-string v2, "cloud_original_size INTEGER DEFAULT 0"

    aput-object v2, v1, v9

    const-string v2, "cloud_thumb_path TEXT"

    aput-object v2, v1, v10

    const-string v2, "sec_media_id INTEGER DEFAULT 0"

    aput-object v2, v1, v11

    const-string v2, "sef_file_type INTEGER DEFAULT 0"

    aput-object v2, v1, v12

    const-string v2, "revitalized_type INTEGER DEFAULT 0"

    aput-object v2, v1, v13

    const-string v2, "revitalized_path TEXT"

    aput-object v2, v1, v14

    const-string v2, "recent_primary INTEGER DEFAULT 0"

    aput-object v2, v1, v15

    const-string v2, "ai_cache TEXT"

    aput-object v2, v1, v16

    const-string v2, "datetime INTEGER DEFAULT 0"

    aput-object v2, v1, v0

    const-string v2, "date_touched INTEGER DEFAULT 0"

    aput-object v2, v1, v18

    const-string v2, "thumb_path TEXT"

    aput-object v2, v1, v19

    const-string v2, "cover_path TEXT"

    aput-object v2, v1, v20

    const-string v2, "location TEXT"

    aput-object v2, v1, v21

    const-string v2, "people_id INTEGER DEFAULT 0"

    aput-object v2, v1, v22

    const-string v2, "face_id INTEGER DEFAULT 0"

    aput-object v2, v1, v23

    const/16 v2, 0x15

    const-string v18, "story_id INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    const/16 v2, 0x16

    const-string v18, "highlight_id INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    const/16 v2, 0x17

    const-string v18, "is_screenshot INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    const/16 v2, 0x18

    const-string v18, "is_recording INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    const/16 v2, 0x19

    const-string v18, "motion_photo INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    const/16 v2, 0x1a

    const-string v18, "hdr INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    const/16 v2, 0x1b

    const-string v18, "live_photo INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    const/16 v2, 0x1c

    const-string v18, "super_slow_motion INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    const/16 v2, 0x1d

    const-string v18, "slow_motion INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    const/16 v2, 0x1e

    const-string v18, "video_codec TEXT"

    aput-object v18, v1, v2

    const/16 v2, 0x1f

    const-string v18, "audio_codec TEXT"

    aput-object v18, v1, v2

    const/16 v2, 0x20

    const-string v18, "bitrate INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    const/16 v2, 0x21

    const-string v18, "frame_rate INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    const/16 v2, 0x22

    const-string v18, "capture_fps INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    const/16 v2, 0x23

    const-string v18, "camera_id INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    const/16 v2, 0x24

    const-string v18, "iso INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    const/16 v2, 0x25

    const-string v18, "exposure_time TEXT"

    aput-object v18, v1, v2

    const/16 v2, 0x26

    const-string v18, "f_number TEXT"

    aput-object v18, v1, v2

    const/16 v2, 0x27

    const-string v18, "focal_length TEXT"

    aput-object v18, v1, v2

    const/16 v2, 0x28

    const-string v18, "white_balance INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    const/16 v2, 0x29

    const-string v18, "flash INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    const/16 v2, 0x2a

    const-string v18, "make TEXT"

    aput-object v18, v1, v2

    const/16 v2, 0x2b

    const-string v18, "model TEXT"

    aput-object v18, v1, v2

    const/16 v2, 0x2c

    const-string v18, "software TEXT"

    aput-object v18, v1, v2

    const/16 v2, 0x2d

    const-string v18, "rating INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    const/16 v2, 0x2e

    const-string v18, "favorite INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    const-string v2, "trash_time INTEGER DEFAULT 0"

    const/16 v17, 0x2f

    aput-object v2, v1, v17

    const/16 v2, 0x30

    const-string v17, "deleted_time INTEGER DEFAULT 0"

    aput-object v17, v1, v2

    const/16 v2, 0x31

    const-string v17, "sync_status INTEGER DEFAULT 0"

    aput-object v17, v1, v2

    const/16 v2, 0x32

    const-string v17, "cloud_id TEXT"

    aput-object v17, v1, v2

    const/16 v2, 0x33

    const-string v17, "server_id TEXT"

    aput-object v17, v1, v2

    const/16 v2, 0x34

    const-string v17, "hash TEXT"

    aput-object v17, v1, v2

    const/16 v2, 0x35

    const-string v17, "checksum TEXT"

    aput-object v17, v1, v2

    const/16 v2, 0x36

    const-string v17, "uuid TEXT"

    aput-object v17, v1, v2

    const/16 v2, 0x37

    const-string v17, "local_id INTEGER DEFAULT 0"

    aput-object v17, v1, v2

    const/16 v2, 0x38

    const-string v17, "remote_id TEXT"

    aput-object v17, v1, v2

    const/16 v2, 0x39

    const-string v17, "width_org INTEGER DEFAULT 0"

    aput-object v17, v1, v2

    const/16 v2, 0x3a

    const-string v17, "height_org INTEGER DEFAULT 0"

    aput-object v17, v1, v2

    const/16 v2, 0x3b

    const-string v17, "orientation_org INTEGER DEFAULT 0"

    aput-object v17, v1, v2

    const/16 v2, 0x3c

    const-string v17, "size_org INTEGER DEFAULT 0"

    aput-object v17, v1, v2

    const/16 v2, 0x3d

    const-string v17, "date_created INTEGER DEFAULT 0"

    aput-object v17, v1, v2

    const/16 v2, 0x3e

    const-string v17, "date_downloaded INTEGER DEFAULT 0"

    aput-object v17, v1, v2

    const/16 v2, 0x3f

    const-string v17, "download_path TEXT"

    aput-object v17, v1, v2

    const/16 v2, 0x40

    const-string v17, "source_path TEXT"

    aput-object v17, v1, v2

    const/16 v2, 0x41

    const-string v17, "source_package TEXT"

    aput-object v17, v1, v2

    const/16 v2, 0x42

    const-string v17, "edit_data TEXT"

    aput-object v17, v1, v2

    const/16 v2, 0x43

    const-string v17, "filter_data TEXT"

    aput-object v17, v1, v2

    const/16 v2, 0x44

    const-string v17, "crop_data TEXT"

    aput-object v17, v1, v2

    const/16 v2, 0x45

    const-string v17, "object_id INTEGER DEFAULT 0"

    aput-object v17, v1, v2

    const/16 v2, 0x46

    const-string v17, "category_id INTEGER DEFAULT 0"

    aput-object v17, v1, v2

    const/16 v2, 0x47

    const-string v17, "scene_id INTEGER DEFAULT 0"

    aput-object v17, v1, v2

    const/16 v2, 0x48

    const-string v17, "quality_score REAL DEFAULT 0"

    aput-object v17, v1, v2

    const/16 v2, 0x49

    const-string v17, "blur_score REAL DEFAULT 0"

    aput-object v17, v1, v2

    const/16 v2, 0x4a

    const-string v17, "face_count INTEGER DEFAULT 0"

    aput-object v17, v1, v2

    const/16 v2, 0x4b

    const-string v17, "pet_count INTEGER DEFAULT 0"

    aput-object v17, v1, v2

    const/16 v2, 0x4c

    const-string v17, "food_score REAL DEFAULT 0"

    aput-object v17, v1, v2

    const/16 v2, 0x4d

    const-string v17, "document_score REAL DEFAULT 0"

    aput-object v17, v1, v2

    const/16 v2, 0x4e

    const-string v17, "screenshot_score REAL DEFAULT 0"

    aput-object v17, v1, v2

    sput-object v1, Lcom/mahdi/galleryport/SecMediaProvider;->SEC_COLS:[Ljava/lang/String;

    .line 304
    const-string v1, "no such column: ([A-Za-z0-9_$.]+)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sput-object v1, Lcom/mahdi/galleryport/SecMediaProvider;->NO_COL:Ljava/util/regex/Pattern;

    .line 305
    const-string v1, "no such table: ([A-Za-z0-9_$]+)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sput-object v1, Lcom/mahdi/galleryport/SecMediaProvider;->NO_TABLE:Ljava/util/regex/Pattern;

    .line 306
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "files"

    aput-object v1, v0, v3

    const-string v1, "group_contents"

    aput-object v1, v0, v4

    const-string v1, "cloud"

    aput-object v1, v0, v5

    const-string v1, "highlight"

    aput-object v1, v0, v6

    const-string v1, "story_map"

    aput-object v1, v0, v7

    const-string v1, "hide_album"

    aput-object v1, v0, v8

    const-string v1, "location"

    aput-object v1, v0, v9

    const-string v1, "analyze_info"

    aput-object v1, v0, v10

    const-string v1, "album"

    aput-object v1, v0, v11

    const-string v1, "mxalbum"

    aput-object v1, v0, v12

    const-string v1, "people"

    aput-object v1, v0, v13

    const-string v1, "relationship"

    aput-object v1, v0, v14

    const-string v1, "trash"

    aput-object v1, v0, v15

    const-string v1, "log"

    aput-object v1, v0, v16

    sput-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->TABLES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 29
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 32
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J

    return-void
.end method

.method private static join(Ljava/util/List;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 258
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 259
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_9

    .line 260
    :cond_1f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 261
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private mapPath(Ljava/lang/String;)Landroid/net/Uri;
    .registers 5

    .line 367
    const-string v0, "/images/media"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 368
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 369
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "content://media/external/images/media"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 371
    :cond_28
    const-string v0, "/video/media"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_50

    .line 372
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 373
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "content://media/external/video/media"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 375
    :cond_50
    const-string v0, "/files"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "content://media/external/file"

    if-eqz v1, :cond_78

    .line 376
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 377
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 379
    :cond_78
    const-string v0, "/media"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9e

    .line 380
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 381
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 383
    :cond_9e
    const/4 p1, 0x0

    return-object p1
.end method

.method private declared-synchronized mirror()Landroid/database/sqlite/SQLiteDatabase;
    .registers 29

    move-object/from16 v1, p0

    monitor-enter p0

    .line 90
    :try_start_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 91
    iget-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_19

    iget-wide v4, v1, Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x3a98

    cmp-long v0, v4, v6

    if-gez v0, :cond_19

    iget-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_3e2

    monitor-exit p0

    return-object v0

    .line 93
    :cond_19
    const/4 v4, 0x0

    :try_start_1a
    invoke-static {v4}, Landroid/database/sqlite/SQLiteDatabase;->create(Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "CREATE TABLE files ("

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 95
    sget-object v5, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v6, v5

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_2c
    if-ge v8, v6, :cond_3c

    aget-object v9, v5, v8

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " TEXT,"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v8, v8, 0x1

    goto :goto_2c

    .line 96
    :cond_3c
    sget-object v5, Lcom/mahdi/galleryport/SecMediaProvider;->SEC_COLS:[Ljava/lang/String;

    array-length v6, v5

    const/4 v8, 0x0

    :goto_40
    if-ge v8, v6, :cond_50

    aget-object v9, v5, v8

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ","

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v8, v8, 0x1

    goto :goto_40

    .line 100
    :cond_50
    const-string v5, "__id INTEGER DEFAULT 0, __absID INTEGER DEFAULT 0, __year INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 101
    const-string v5, "__dateTaken INTEGER DEFAULT 0, __dateModified INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    const-string v5, "__Title TEXT, __absPath TEXT, __volumeName TEXT,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    const-string v5, "__bucketID INTEGER DEFAULT 0, __Type INTEGER DEFAULT 0, __deleteType INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 104
    const-string v5, "__width INTEGER DEFAULT 0, __height INTEGER DEFAULT 0, __orientation INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    const-string v5, "__mediaType INTEGER DEFAULT 0, __storageType INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    const-string v5, "__ishide INTEGER DEFAULT 0, __sefFileType INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    const-string v5, "__isDrm INTEGER DEFAULT 0, __analyze_info TEXT,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    const-string v5, "__media_cache TEXT, __albumType INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    const-string v5, "__cloudServerId TEXT, __cloudTP TEXT, __cloudOriginalSize INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    const-string v5, "__cloudId TEXT, __cloudCachedPath TEXT, __cloudBackupState INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    const-string v5, "__cloudRevision INTEGER DEFAULT 0, __cloudServerPath TEXT,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    const-string v5, "__cloudOriginalBinaryHash TEXT, __cloudOriginalBinarySize INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    const-string v5, "__bestImage INTEGER DEFAULT 0, __burstGroupID INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    const-string v5, "__GroupMediaID INTEGER DEFAULT 0, __GroupMediaBest INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    const-string v5, "__albumID INTEGER DEFAULT 0, __albumName TEXT, __albumLevel INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    const-string v5, "__albumDeleted INTEGER DEFAULT 0, __albumShowInfo INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    const-string v5, "__parentAlbumId INTEGER DEFAULT 0, __ownerPackage TEXT, __relativePath TEXT,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    const-string v5, "__dateAdded INTEGER DEFAULT 0, __deleteTime INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    const-string v5, "__isFavourite INTEGER DEFAULT 0, __isHdr10Video INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    const-string v5, "__motionPhotoViewMode INTEGER DEFAULT 0, __fileDuration INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    const-string v5, "__latitude REAL, __longitude REAL, __Address TEXT, __countryCode TEXT,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 122
    const-string v5, "__size INTEGER DEFAULT 0, __mimeType TEXT, __hash TEXT, __secMediaId INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 123
    const-string v5, "__sefFileSubType INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    const-string v5, "__volumeValid INTEGER DEFAULT 1, __originPath TEXT, __originTitle TEXT,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    const-string v5, "__filterData TEXT, __dynamicViewInfo TEXT)"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    iget-object v5, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 128
    const/16 v5, 0xd

    new-array v6, v5, [Ljava/lang/String;

    const-string v0, "CREATE TABLE group_contents (sec_media_id INTEGER, group_type INTEGER, group_id INTEGER, best_image INTEGER, bucket_id INTEGER)"

    aput-object v0, v6, v7

    const-string v0, "CREATE TABLE cloud (sec_media_id INTEGER, _id INTEGER, cloud_id TEXT)"

    const/4 v8, 0x1

    aput-object v0, v6, v8

    const-string v0, "CREATE TABLE highlight (sec_media_id INTEGER, _id INTEGER)"

    const/4 v9, 0x2

    aput-object v0, v6, v9

    const-string v0, "CREATE TABLE story_map (sec_media_id INTEGER, story_id INTEGER)"

    const/4 v9, 0x3

    aput-object v0, v6, v9

    const-string v0, "CREATE TABLE hide_album (bucket_id INTEGER, is_hide INTEGER)"

    const/4 v9, 0x4

    aput-object v0, v6, v9

    const-string v0, "CREATE TABLE location (sec_media_id INTEGER, addr TEXT, latitude REAL, longitude REAL)"

    const/4 v9, 0x5

    aput-object v0, v6, v9

    const-string v0, "CREATE TABLE analyze_info (sec_media_id INTEGER, info TEXT)"

    const/4 v9, 0x6

    aput-object v0, v6, v9

    const-string v0, "CREATE TABLE album (_id INTEGER PRIMARY KEY, __bucketID INTEGER, __absPath TEXT, __Title TEXT, folder_id INTEGER, folder_name TEXT, default_cover_path TEXT, cover_path TEXT, cover_rect TEXT, album_order INTEGER DEFAULT 0, album_count INTEGER DEFAULT 0, __ishide INTEGER DEFAULT 0, __sefFileType INTEGER DEFAULT 0, __isDrm INTEGER DEFAULT 0, __dateModified INTEGER DEFAULT 0, __albumLevel INTEGER DEFAULT 0, __albumType INTEGER DEFAULT 0, __volumeName TEXT, album_sync_status INTEGER DEFAULT 0, essential_album_order INTEGER DEFAULT 0, __albumShowInfo INTEGER DEFAULT 0, __albumDeleted INTEGER DEFAULT 0, __coverSyncRecordId TEXT, __coverSyncData TEXT, __coverSyncDirty INTEGER DEFAULT 0, __restoreTimestamp INTEGER DEFAULT 0)"

    const/4 v9, 0x7

    aput-object v0, v6, v9

    const-string v0, "CREATE TABLE mxalbum (_id INTEGER PRIMARY KEY, __bucketID INTEGER, __absPath TEXT, __Title TEXT, folder_id INTEGER, folder_name TEXT, default_cover_path TEXT, cover_path TEXT, cover_rect TEXT, album_order INTEGER DEFAULT 0, album_count INTEGER DEFAULT 0, __ishide INTEGER DEFAULT 0, __sefFileType INTEGER DEFAULT 0, __isDrm INTEGER DEFAULT 0, __dateModified INTEGER DEFAULT 0, __albumLevel INTEGER DEFAULT 0, __albumType INTEGER DEFAULT 0, __volumeName TEXT, album_sync_status INTEGER DEFAULT 0, essential_album_order INTEGER DEFAULT 0, __albumShowInfo INTEGER DEFAULT 0, __albumDeleted INTEGER DEFAULT 0, __coverSyncRecordId TEXT, __coverSyncData TEXT, __coverSyncDirty INTEGER DEFAULT 0, __restoreTimestamp INTEGER DEFAULT 0)"

    const/16 v9, 0x8

    aput-object v0, v6, v9

    const-string v0, "CREATE TABLE people (sec_media_id INTEGER, people_id INTEGER, name TEXT)"

    const/16 v9, 0x9

    aput-object v0, v6, v9

    const-string v0, "CREATE TABLE relationship (sec_media_id INTEGER, people_id INTEGER, relationship INTEGER)"

    const/16 v9, 0xa

    aput-object v0, v6, v9

    const-string v0, "CREATE TABLE trash (_id INTEGER, __width INTEGER, __height INTEGER)"

    const/16 v9, 0xb

    aput-object v0, v6, v9

    const-string v0, "CREATE TABLE log (_id INTEGER PRIMARY KEY, __category INTEGER, __timestamp TEXT, hash TEXT, volume TEXT, __log TEXT)"

    const/16 v9, 0xc

    aput-object v0, v6, v9

    .line 143
    const/4 v9, 0x0

    :goto_125
    if-ge v9, v5, :cond_133

    aget-object v0, v6, v9
    :try_end_129
    .catchall {:try_start_1a .. :try_end_129} :catchall_3e2

    :try_start_129
    iget-object v10, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v10, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_12e
    .catch Ljava/lang/Exception; {:try_start_129 .. :try_end_12e} :catch_12f
    .catchall {:try_start_129 .. :try_end_12e} :catchall_3e2

    goto :goto_130

    :catch_12f
    move-exception v0

    :goto_130
    add-int/lit8 v9, v9, 0x1

    goto :goto_125

    .line 145
    :cond_133
    :try_start_133
    const-string v0, "external"

    invoke-static {v0}, Landroid/provider/MediaStore$Files;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v10
    :try_end_139
    .catchall {:try_start_133 .. :try_end_139} :catchall_3e2

    .line 146
    nop

    .line 148
    :try_start_13a
    invoke-virtual/range {p0 .. p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    const-string v12, "media_type IN (1,3)"

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v11, 0x0

    invoke-virtual/range {v9 .. v14}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_14b
    .catch Ljava/lang/Exception; {:try_start_13a .. :try_end_14b} :catch_14d
    .catchall {:try_start_13a .. :try_end_14b} :catchall_3e2

    .line 152
    move-object v5, v0

    goto :goto_156

    .line 150
    :catch_14d
    move-exception v0

    .line 151
    :try_start_14e
    const-string v5, "SecMediaProvider"

    const-string v6, "mirror query failed"

    invoke-static {v5, v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v5, v4

    .line 153
    :goto_156
    if-eqz v5, :cond_3d8

    .line 154
    iget-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_15d
    .catchall {:try_start_14e .. :try_end_15d} :catchall_3e2

    .line 156
    :try_start_15d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 157
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 158
    sget-object v9, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v10, v9

    const/4 v11, 0x0

    :goto_16b
    if-ge v11, v10, :cond_175

    aget-object v12, v9, v11

    invoke-interface {v6, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    goto :goto_16b

    .line 159
    :cond_175
    const-string v9, "__id"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v9, "__absID"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v9, "__year"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 160
    const-string v9, "__dateTaken"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v9, "__dateModified"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 161
    const-string v9, "__Title"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v9, "__absPath"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 162
    const-string v9, "__volumeName"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v9, "__bucketID"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 163
    const-string v9, "__Type"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v9, "__width"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v9, "__height"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 164
    const-string v9, "__orientation"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v9, "__mediaType"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 165
    const/4 v9, 0x0

    :goto_1bc
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_1ca

    const-string v10, "?,"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v9, 0x1

    goto :goto_1bc

    .line 166
    :cond_1ca
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    sub-int/2addr v9, v8

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 167
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "INSERT INTO files ("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {v6}, Lcom/mahdi/galleryport/SecMediaProvider;->join(Ljava/util/List;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ") VALUES ("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, ")"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 168
    const-string v0, "_id"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    .line 169
    const-string v0, "date_taken"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    .line 170
    const-string v0, "date_modified"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    .line 171
    const-string v0, "_display_name"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v12

    .line 172
    const-string v0, "_data"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v13

    .line 173
    const-string v0, "bucket_id"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v14

    .line 174
    const-string v0, "media_type"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v15

    .line 175
    const-string v0, "width"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    .line 176
    const-string v0, "height"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    .line 177
    const-string v0, "orientation"

    move-wide/from16 v16, v2

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 178
    :goto_237
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_353

    .line 179
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/Object;

    .line 180
    const/4 v3, 0x0

    :goto_244
    move-object/from16 v18, v6

    sget-object v6, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v6, v6

    if-ge v3, v6, :cond_269

    .line 181
    sget-object v6, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    aget-object v6, v6, v3

    invoke-interface {v5, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    .line 182
    if-ltz v6, :cond_261

    invoke-interface {v5, v6}, Landroid/database/Cursor;->isNull(I)Z

    move-result v19

    if-eqz v19, :cond_25c

    goto :goto_261

    :cond_25c
    invoke-interface {v5, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    goto :goto_262

    :cond_261
    :goto_261
    const/4 v6, 0x0

    :goto_262
    aput-object v6, v0, v3

    .line 180
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v6, v18

    goto :goto_244

    .line 184
    :cond_269
    const-wide/16 v19, 0x0

    if-ltz v9, :cond_272

    invoke-interface {v5, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v21

    goto :goto_274

    :cond_272
    move-wide/from16 v21, v19

    .line 185
    :goto_274
    if-ltz v10, :cond_281

    invoke-interface {v5, v10}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-nez v3, :cond_281

    invoke-interface {v5, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v23

    goto :goto_283

    :cond_281
    move-wide/from16 v23, v19

    .line 186
    :goto_283
    if-ltz v11, :cond_290

    invoke-interface {v5, v11}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-nez v3, :cond_290

    invoke-interface {v5, v11}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v25

    goto :goto_292

    :cond_290
    move-wide/from16 v25, v19

    .line 187
    :goto_292
    sget-object v3, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v3, v3

    .line 188
    add-int/lit8 v6, v3, 0x1

    invoke-static/range {v21 .. v22}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v27

    aput-object v27, v0, v3

    .line 189
    add-int/lit8 v3, v6, 0x1

    invoke-static/range {v21 .. v22}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v21

    aput-object v21, v0, v6

    .line 190
    add-int/lit8 v6, v3, 0x1

    cmp-long v21, v23, v19

    if-lez v21, :cond_2b0

    invoke-static/range {v23 .. v24}, Lcom/mahdi/galleryport/SecMediaProvider;->yearOf(J)I

    move-result v21

    goto :goto_2b2

    :cond_2b0
    const/16 v21, 0x0

    :goto_2b2
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    aput-object v21, v0, v3

    .line 191
    add-int/lit8 v3, v6, 0x1

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v21

    aput-object v21, v0, v6

    .line 192
    add-int/lit8 v6, v3, 0x1

    invoke-static/range {v25 .. v26}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v21

    aput-object v21, v0, v3

    .line 193
    add-int/lit8 v3, v6, 0x1

    if-ltz v12, :cond_2d1

    invoke-interface {v5, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v21

    goto :goto_2d3

    :cond_2d1
    const/16 v21, 0x0

    :goto_2d3
    aput-object v21, v0, v6

    .line 194
    add-int/lit8 v6, v3, 0x1

    if-ltz v13, :cond_2de

    invoke-interface {v5, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v21

    goto :goto_2e0

    :cond_2de
    const/16 v21, 0x0

    :goto_2e0
    aput-object v21, v0, v3

    .line 195
    add-int/lit8 v3, v6, 0x1

    const-string v21, "external_primary"

    aput-object v21, v0, v6

    .line 196
    add-int/lit8 v6, v3, 0x1

    if-ltz v14, :cond_2f0

    invoke-interface {v5, v14}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v19

    :cond_2f0
    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v19

    aput-object v19, v0, v3

    .line 197
    add-int/lit8 v3, v6, 0x1

    if-ltz v15, :cond_2ff

    invoke-interface {v5, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    goto :goto_301

    :cond_2ff
    const/16 v19, 0x0

    :goto_301
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    aput-object v19, v0, v6

    .line 198
    add-int/lit8 v6, v3, 0x1

    if-ltz v4, :cond_310

    invoke-interface {v5, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    goto :goto_312

    :cond_310
    const/16 v19, 0x0

    :goto_312
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    aput-object v19, v0, v3

    .line 199
    add-int/lit8 v3, v6, 0x1

    if-ltz v7, :cond_321

    invoke-interface {v5, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    goto :goto_323

    :cond_321
    const/16 v19, 0x0

    :goto_323
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    aput-object v19, v0, v6

    .line 200
    add-int/lit8 v6, v3, 0x1

    if-ltz v2, :cond_332

    invoke-interface {v5, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    goto :goto_334

    :cond_332
    const/16 v19, 0x0

    :goto_334
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    aput-object v19, v0, v3

    .line 201
    if-ltz v15, :cond_341

    invoke-interface {v5, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    goto :goto_342

    :cond_341
    const/4 v3, 0x0

    :goto_342
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v6
    :try_end_348
    .catchall {:try_start_15d .. :try_end_348} :catchall_3ce

    .line 202
    :try_start_348
    iget-object v3, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v3, v8, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_34d
    .catch Ljava/lang/Exception; {:try_start_348 .. :try_end_34d} :catch_34e
    .catchall {:try_start_348 .. :try_end_34d} :catchall_3ce

    goto :goto_34f

    :catch_34e
    move-exception v0

    .line 203
    :goto_34f
    move-object/from16 v6, v18

    goto/16 :goto_237

    .line 209
    :cond_353
    :try_start_353
    iget-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string v2, "UPDATE files SET __deleteType=0, __storageType=0, __relativePath=relative_path, __dateAdded=COALESCE(CAST(date_added AS INTEGER),0), __size=COALESCE(CAST(_size AS INTEGER),0), __mimeType=mime_type, __latitude=CAST(latitude AS REAL), __longitude=CAST(longitude AS REAL), __isFavourite=COALESCE(CAST(is_favorite AS INTEGER),0), __ownerPackage=owner_package_name, __originPath=_data, __originTitle=_display_name, __albumID=COALESCE(CAST(bucket_id AS INTEGER),0), __albumName=bucket_display_name, __fileDuration=COALESCE(CAST(duration AS INTEGER),0)"

    invoke-virtual {v0, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_35a
    .catch Ljava/lang/Exception; {:try_start_353 .. :try_end_35a} :catch_35b
    .catchall {:try_start_353 .. :try_end_35a} :catchall_3ce

    .line 222
    :goto_35a
    goto :goto_364

    :catch_35b
    move-exception v0

    :try_start_35c
    const-string v2, "SecMediaProvider"

    const-string v3, "fill __ cols failed"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_35a

    .line 226
    :goto_364
    const-string v2, "(__bucketID, __absPath, __Title, folder_id, folder_name, default_cover_path, cover_path, album_order, album_count, __ishide, __dateModified, __albumLevel, __albumType, __volumeName)"

    .line 230
    const-string v3, "SELECT CAST(bucket_id AS INTEGER), \'/storage/emulated/0/\' || TRIM(COALESCE(relative_path,\'\'),\'/\'), bucket_display_name, NULL, NULL, MAX(_data), MAX(_data), 0, COUNT(*), 0, MAX(COALESCE(CAST(date_modified AS INTEGER),0)), 0, 1, \'external_primary\' FROM files WHERE bucket_id IS NOT NULL GROUP BY bucket_id, bucket_display_name"
    :try_end_368
    .catchall {:try_start_35c .. :try_end_368} :catchall_3ce

    .line 237
    :try_start_368
    iget-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "INSERT INTO mxalbum "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_38a
    .catch Ljava/lang/Exception; {:try_start_368 .. :try_end_38a} :catch_38b
    .catchall {:try_start_368 .. :try_end_38a} :catchall_3ce

    goto :goto_393

    .line 238
    :catch_38b
    move-exception v0

    :try_start_38c
    const-string v4, "SecMediaProvider"

    const-string v6, "mxalbum populate failed"

    invoke-static {v4, v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_393
    .catchall {:try_start_38c .. :try_end_393} :catchall_3ce

    :goto_393
    nop

    .line 239
    :try_start_394
    iget-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "INSERT INTO album "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_3b6
    .catch Ljava/lang/Exception; {:try_start_394 .. :try_end_3b6} :catch_3b7
    .catchall {:try_start_394 .. :try_end_3b6} :catchall_3ce

    goto :goto_3bf

    .line 240
    :catch_3b7
    move-exception v0

    :try_start_3b8
    const-string v2, "SecMediaProvider"

    const-string v3, "album populate failed"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_3bf
    nop

    .line 241
    iget-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_3c5
    .catchall {:try_start_3b8 .. :try_end_3c5} :catchall_3ce

    .line 243
    :try_start_3c5
    iget-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 244
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    .line 245
    goto :goto_3da

    .line 243
    :catchall_3ce
    move-exception v0

    iget-object v2, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 244
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    .line 245
    throw v0

    .line 153
    :cond_3d8
    move-wide/from16 v16, v2

    .line 247
    :goto_3da
    move-wide/from16 v2, v16

    iput-wide v2, v1, Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J

    .line 248
    iget-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_3e0
    .catchall {:try_start_3c5 .. :try_end_3e0} :catchall_3e2

    monitor-exit p0

    return-object v0

    .line 89
    :catchall_3e2
    move-exception v0

    monitor-exit p0

    goto :goto_3e6

    :goto_3e5
    throw v0

    :goto_3e6
    goto :goto_3e5
.end method

.method private declared-synchronized rawSql(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    .registers 16

    monitor-enter p0

    .line 314
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_3
    const/16 v2, 0x28

    const/4 v3, 0x1

    if-ge v1, v2, :cond_f1

    .line 315
    nop

    .line 317
    const/4 v2, 0x0

    :try_start_a
    invoke-direct {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->mirror()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v4

    invoke-virtual {v4, p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 318
    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    .line 319
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    .line 320
    const/4 v4, -0x1

    invoke-interface {v2, v4}, Landroid/database/Cursor;->moveToPosition(I)Z
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_1c} :catch_1e
    .catchall {:try_start_a .. :try_end_1c} :catchall_fe

    .line 321
    monitor-exit p0

    return-object v2

    .line 322
    :catch_1e
    move-exception v4

    .line 323
    if-eqz v2, :cond_26

    :try_start_21
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_24} :catch_25
    .catchall {:try_start_21 .. :try_end_24} :catchall_fe

    goto :goto_26

    :catch_25
    move-exception v2

    .line 324
    :cond_26
    :goto_26
    :try_start_26
    invoke-virtual {v4}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 325
    sget-object v4, Lcom/mahdi/galleryport/SecMediaProvider;->NO_COL:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 326
    sget-object v5, Lcom/mahdi/galleryport/SecMediaProvider;->NO_TABLE:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 327
    nop

    .line 328
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_8d

    .line 329
    invoke-virtual {v4, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    .line 330
    const/16 v5, 0x2e

    invoke-virtual {v4, v5}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v5

    .line 331
    if-ltz v5, :cond_53

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 332
    :cond_53
    sget-object v5, Lcom/mahdi/galleryport/SecMediaProvider;->TABLES:[Ljava/lang/String;

    array-length v6, v5

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_58
    if-ge v7, v6, :cond_8c

    aget-object v9, v5, v7
    :try_end_5c
    .catchall {:try_start_26 .. :try_end_5c} :catchall_fe

    .line 333
    :try_start_5c
    invoke-direct {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->mirror()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "ALTER TABLE "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, " ADD COLUMN "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, " TEXT"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_86
    .catch Ljava/lang/Exception; {:try_start_5c .. :try_end_86} :catch_88
    .catchall {:try_start_5c .. :try_end_86} :catchall_fe

    .line 334
    const/4 v8, 0x1

    goto :goto_89

    :catch_88
    move-exception v9

    .line 332
    :goto_89
    add-int/lit8 v7, v7, 0x1

    goto :goto_58

    .line 336
    :cond_8c
    goto :goto_bc

    :cond_8d
    :try_start_8d
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_bb

    .line 337
    invoke-virtual {v5, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4
    :try_end_97
    .catchall {:try_start_8d .. :try_end_97} :catchall_fe

    .line 339
    :try_start_97
    invoke-direct {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->mirror()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "CREATE TABLE IF NOT EXISTS "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " (_id INTEGER, sec_media_id INTEGER, __id INTEGER, __absID INTEGER)"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_b7
    .catch Ljava/lang/Exception; {:try_start_97 .. :try_end_b7} :catch_ba
    .catchall {:try_start_97 .. :try_end_b7} :catchall_fe

    .line 341
    nop

    .line 342
    const/4 v8, 0x1

    goto :goto_bc

    :catch_ba
    move-exception v4

    .line 344
    :cond_bb
    const/4 v8, 0x0

    :goto_bc
    if-nez v8, :cond_ed

    .line 345
    :try_start_be
    const-string p2, "SecMediaProvider"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "raw_sql failed: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " sql="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 346
    new-instance p1, Landroid/database/MatrixCursor;

    new-array p2, v3, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, p2, v0

    invoke-direct {p1, p2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V
    :try_end_eb
    .catchall {:try_start_be .. :try_end_eb} :catchall_fe

    monitor-exit p0

    return-object p1

    .line 314
    :cond_ed
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_3

    .line 350
    :cond_f1
    :try_start_f1
    new-instance p1, Landroid/database/MatrixCursor;

    new-array p2, v3, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, p2, v0

    invoke-direct {p1, p2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V
    :try_end_fc
    .catchall {:try_start_f1 .. :try_end_fc} :catchall_fe

    monitor-exit p0

    return-object p1

    .line 313
    :catchall_fe
    move-exception p1

    monitor-exit p0

    goto :goto_102

    :goto_101
    throw p1

    :goto_102
    goto :goto_101
.end method

.method private static safeCursor([Ljava/lang/String;)Landroid/database/Cursor;
    .registers 8

    .line 290
    const-string v0, "_id"

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p0, :cond_4a

    array-length v3, p0

    if-nez v3, :cond_a

    goto :goto_4a

    .line 294
    :cond_a
    :try_start_a
    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    .line 295
    array-length v4, p0

    const/4 v5, 0x0

    :goto_11
    if-ge v5, v4, :cond_1d

    aget-object v6, p0, v5

    if-eqz v6, :cond_1a

    invoke-virtual {v3, v6}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_1a
    add-int/lit8 v5, v5, 0x1

    goto :goto_11

    .line 296
    :cond_1d
    invoke-virtual {v3}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_2d

    new-instance p0, Landroid/database/MatrixCursor;

    new-array v3, v2, [Ljava/lang/String;

    aput-object v0, v3, v1

    invoke-direct {p0, v3}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    return-object p0

    .line 297
    :cond_2d
    new-instance p0, Landroid/database/MatrixCursor;

    invoke-virtual {v3}, Ljava/util/LinkedHashSet;->size()I

    move-result v4

    new-array v4, v4, [Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/util/LinkedHashSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    invoke-direct {p0, v3}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_3e} :catch_3f

    return-object p0

    .line 298
    :catch_3f
    move-exception p0

    .line 299
    new-instance p0, Landroid/database/MatrixCursor;

    new-array v2, v2, [Ljava/lang/String;

    aput-object v0, v2, v1

    invoke-direct {p0, v2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    return-object p0

    .line 291
    :cond_4a
    :goto_4a
    new-instance p0, Landroid/database/MatrixCursor;

    new-array v2, v2, [Ljava/lang/String;

    aput-object v0, v2, v1

    invoke-direct {p0, v2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    return-object p0
.end method

.method private static yearOf(J)I
    .registers 3

    .line 252
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 253
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 254
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    return p0
.end method


# virtual methods
.method public call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 4

    .line 356
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    return-object p1
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 6

    .line 398
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    const-string p1, ""

    goto :goto_d

    :cond_9
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    :goto_d
    invoke-direct {p0, p1}, Lcom/mahdi/galleryport/SecMediaProvider;->mapPath(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 399
    const/4 v0, 0x0

    if-nez p1, :cond_15

    return v0

    .line 400
    :cond_15
    :try_start_15
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1, p2, p3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_21} :catch_22

    return p1

    .line 401
    :catch_22
    move-exception p1

    const-string p2, "SecMediaProvider"

    const-string p3, "delete failed"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .registers 2

    .line 386
    const-string p1, "vnd.android.cursor.dir/secmedia"

    return-object p1
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .registers 5

    .line 390
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    const-string p1, ""

    goto :goto_d

    :cond_9
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    :goto_d
    invoke-direct {p0, p1}, Lcom/mahdi/galleryport/SecMediaProvider;->mapPath(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 391
    const/4 v0, 0x0

    if-nez p1, :cond_15

    return-object v0

    .line 392
    :cond_15
    :try_start_15
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p1
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_21} :catch_22

    return-object p1

    .line 393
    :catch_22
    move-exception p1

    const-string p2, "SecMediaProvider"

    const-string v1, "insert failed"

    invoke-static {p2, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method public onCreate()Z
    .registers 2

    .line 87
    const/4 v0, 0x1

    return v0
.end method

.method public openFile(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 361
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    const-string v0, ""

    goto :goto_d

    :cond_9
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    :goto_d
    invoke-direct {p0, v0}, Lcom/mahdi/galleryport/SecMediaProvider;->mapPath(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 362
    if-eqz v0, :cond_20

    .line 363
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, v0, p2}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    return-object p1

    .line 362
    :cond_20
    new-instance p2, Ljava/io/FileNotFoundException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 12

    .line 267
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    const-string v0, ""

    goto :goto_d

    :cond_9
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 269
    :goto_d
    :try_start_d
    const-string v1, "/raw_sql"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_36

    .line 270
    nop

    .line 271
    if-eqz p3, :cond_28

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result p5

    if-eqz p5, :cond_23

    goto :goto_28

    .line 272
    :cond_23
    invoke-direct {p0, p3, p4}, Lcom/mahdi/galleryport/SecMediaProvider;->rawSql(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1

    .line 271
    :cond_28
    :goto_28
    new-instance p4, Landroid/database/MatrixCursor;

    const/4 p5, 0x1

    new-array p5, p5, [Ljava/lang/String;

    const-string v0, "_id"

    const/4 v1, 0x0

    aput-object v0, p5, v1

    invoke-direct {p4, p5}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    return-object p4

    .line 274
    :cond_36
    invoke-direct {p0, v0}, Lcom/mahdi/galleryport/SecMediaProvider;->mapPath(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 275
    if-eqz v1, :cond_4d

    .line 276
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_4c
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_4c} :catch_53

    return-object p1

    .line 283
    :cond_4d
    nop

    .line 286
    invoke-static {p2}, Lcom/mahdi/galleryport/SecMediaProvider;->safeCursor([Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1

    .line 279
    :catch_53
    move-exception p4

    .line 280
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "query failed "

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p5, " sel="

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "SecMediaProvider"

    invoke-static {p3, p1, p4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 282
    invoke-static {p2}, Lcom/mahdi/galleryport/SecMediaProvider;->safeCursor([Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 7

    .line 406
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    const-string p1, ""

    goto :goto_d

    :cond_9
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    :goto_d
    invoke-direct {p0, p1}, Lcom/mahdi/galleryport/SecMediaProvider;->mapPath(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 407
    const/4 v0, 0x0

    if-nez p1, :cond_15

    return v0

    .line 408
    :cond_15
    :try_start_15
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1, p2, p3, p4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_21} :catch_22

    return p1

    .line 409
    :catch_22
    move-exception p1

    const-string p2, "SecMediaProvider"

    const-string p3, "update failed"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method
