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
    .locals 25

    .line 36
    const/16 v0, 0x2f

    new-array v1, v0, [Ljava/lang/String;

    .line 37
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

    .line 38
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

    .line 39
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

    .line 40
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

    .line 41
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

    .line 42
    const-string v2, "composer"

    const/16 v24, 0x18

    aput-object v2, v1, v24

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

    .line 43
    const-string v2, "datetaken"

    const/16 v24, 0x1e

    aput-object v2, v1, v24

    const/16 v2, 0x1f

    const-string v24, "mini_thumb_magic"

    aput-object v24, v1, v2

    const/16 v2, 0x20

    const-string v24, "parent"

    aput-object v24, v1, v2

    const/16 v2, 0x21

    const-string v24, "storage_id"

    aput-object v24, v1, v2

    .line 44
    const-string v2, "primary_directory"

    const/16 v24, 0x22

    aput-object v2, v1, v24

    const/16 v2, 0x23

    const-string v24, "secondary_directory"

    aput-object v24, v1, v2

    const/16 v2, 0x24

    const-string v24, "owner_package_name"

    aput-object v24, v1, v2

    .line 45
    const-string v2, "is_favorite"

    const/16 v24, 0x25

    aput-object v2, v1, v24

    const/16 v2, 0x26

    const-string v24, "is_drm"

    aput-object v24, v1, v2

    const/16 v2, 0x27

    const-string v24, "generation_added"

    aput-object v24, v1, v2

    const/16 v2, 0x28

    const-string v24, "generation_modified"

    aput-object v24, v1, v2

    .line 46
    const-string v2, "xmp"

    const/16 v24, 0x29

    aput-object v2, v1, v24

    const/16 v2, 0x2a

    const-string v24, "document_id"

    aput-object v24, v1, v2

    const/16 v2, 0x2b

    const-string v24, "instance_id"

    aput-object v24, v1, v2

    const/16 v2, 0x2c

    const-string v24, "original_document_id"

    aput-object v24, v1, v2

    .line 47
    const-string v2, "transcode_status"

    const/16 v24, 0x2d

    aput-object v2, v1, v24

    const/16 v2, 0x2e

    const-string v24, "special_format"

    aput-object v24, v1, v2

    .line 36
    sput-object v1, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    .line 50
    const/16 v1, 0x4f

    new-array v1, v1, [Ljava/lang/String;

    .line 51
    const-string v2, "group_type INTEGER DEFAULT 0"

    aput-object v2, v1, v3

    const-string v2, "group_id INTEGER DEFAULT 0"

    aput-object v2, v1, v4

    .line 52
    const-string v2, "burst_group_id INTEGER DEFAULT 0"

    aput-object v2, v1, v5

    const-string v2, "best_image INTEGER DEFAULT 0"

    aput-object v2, v1, v6

    .line 53
    const-string v2, "is_hide INTEGER DEFAULT 0"

    aput-object v2, v1, v7

    const-string v2, "is_cloud INTEGER DEFAULT 0"

    aput-object v2, v1, v8

    .line 54
    const-string v2, "cloud_original_size INTEGER DEFAULT 0"

    aput-object v2, v1, v9

    const-string v2, "cloud_thumb_path TEXT"

    aput-object v2, v1, v10

    .line 55
    const-string v2, "sec_media_id INTEGER DEFAULT 0"

    aput-object v2, v1, v11

    const-string v2, "sef_file_type INTEGER DEFAULT 0"

    aput-object v2, v1, v12

    .line 56
    const-string v2, "revitalized_type INTEGER DEFAULT 0"

    aput-object v2, v1, v13

    const-string v2, "revitalized_path TEXT"

    aput-object v2, v1, v14

    .line 57
    const-string v2, "recent_primary INTEGER DEFAULT 0"

    aput-object v2, v1, v15

    const-string v2, "ai_cache TEXT"

    aput-object v2, v1, v16

    .line 58
    const-string v2, "datetime INTEGER DEFAULT 0"

    aput-object v2, v1, v0

    const-string v2, "date_touched INTEGER DEFAULT 0"

    aput-object v2, v1, v18

    .line 59
    const-string v2, "thumb_path TEXT"

    aput-object v2, v1, v19

    const-string v2, "cover_path TEXT"

    aput-object v2, v1, v20

    const-string v2, "location TEXT"

    aput-object v2, v1, v21

    .line 60
    const-string v2, "people_id INTEGER DEFAULT 0"

    aput-object v2, v1, v22

    const-string v2, "face_id INTEGER DEFAULT 0"

    aput-object v2, v1, v23

    .line 61
    const-string v2, "story_id INTEGER DEFAULT 0"

    const/16 v18, 0x15

    aput-object v2, v1, v18

    const/16 v2, 0x16

    const-string v18, "highlight_id INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    .line 62
    const-string v2, "is_screenshot INTEGER DEFAULT 0"

    const/16 v18, 0x17

    aput-object v2, v1, v18

    const/16 v2, 0x18

    const-string v18, "is_recording INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    .line 63
    const-string v2, "motion_photo INTEGER DEFAULT 0"

    const/16 v18, 0x19

    aput-object v2, v1, v18

    const/16 v2, 0x1a

    const-string v18, "hdr INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    .line 64
    const-string v2, "live_photo INTEGER DEFAULT 0"

    const/16 v18, 0x1b

    aput-object v2, v1, v18

    const/16 v2, 0x1c

    const-string v18, "super_slow_motion INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    .line 65
    const-string v2, "slow_motion INTEGER DEFAULT 0"

    const/16 v18, 0x1d

    aput-object v2, v1, v18

    const/16 v2, 0x1e

    const-string v18, "video_codec TEXT"

    aput-object v18, v1, v2

    .line 66
    const-string v2, "audio_codec TEXT"

    const/16 v18, 0x1f

    aput-object v2, v1, v18

    const/16 v2, 0x20

    const-string v18, "bitrate INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    .line 67
    const-string v2, "frame_rate INTEGER DEFAULT 0"

    const/16 v18, 0x21

    aput-object v2, v1, v18

    const/16 v2, 0x22

    const-string v18, "capture_fps INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    .line 68
    const-string v2, "camera_id INTEGER DEFAULT 0"

    const/16 v18, 0x23

    aput-object v2, v1, v18

    const/16 v2, 0x24

    const-string v18, "iso INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    .line 69
    const-string v2, "exposure_time TEXT"

    const/16 v18, 0x25

    aput-object v2, v1, v18

    const/16 v2, 0x26

    const-string v18, "f_number TEXT"

    aput-object v18, v1, v2

    const/16 v2, 0x27

    const-string v18, "focal_length TEXT"

    aput-object v18, v1, v2

    .line 70
    const-string v2, "white_balance INTEGER DEFAULT 0"

    const/16 v18, 0x28

    aput-object v2, v1, v18

    const/16 v2, 0x29

    const-string v18, "flash INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    .line 71
    const-string v2, "make TEXT"

    const/16 v18, 0x2a

    aput-object v2, v1, v18

    const/16 v2, 0x2b

    const-string v18, "model TEXT"

    aput-object v18, v1, v2

    const/16 v2, 0x2c

    const-string v18, "software TEXT"

    aput-object v18, v1, v2

    const/16 v2, 0x2d

    const-string v18, "rating INTEGER DEFAULT 0"

    aput-object v18, v1, v2

    .line 72
    const-string v2, "favorite INTEGER DEFAULT 0"

    const/16 v18, 0x2e

    aput-object v2, v1, v18

    const-string v2, "trash_time INTEGER DEFAULT 0"

    const/16 v17, 0x2f

    aput-object v2, v1, v17

    .line 73
    const-string v2, "deleted_time INTEGER DEFAULT 0"

    const/16 v17, 0x30

    aput-object v2, v1, v17

    const/16 v2, 0x31

    const-string v17, "sync_status INTEGER DEFAULT 0"

    aput-object v17, v1, v2

    .line 74
    const-string v2, "cloud_id TEXT"

    const/16 v17, 0x32

    aput-object v2, v1, v17

    const/16 v2, 0x33

    const-string v17, "server_id TEXT"

    aput-object v17, v1, v2

    const/16 v2, 0x34

    const-string v17, "hash TEXT"

    aput-object v17, v1, v2

    const/16 v2, 0x35

    const-string v17, "checksum TEXT"

    aput-object v17, v1, v2

    .line 75
    const-string v2, "uuid TEXT"

    const/16 v17, 0x36

    aput-object v2, v1, v17

    const/16 v2, 0x37

    const-string v17, "local_id INTEGER DEFAULT 0"

    aput-object v17, v1, v2

    const/16 v2, 0x38

    const-string v17, "remote_id TEXT"

    aput-object v17, v1, v2

    .line 76
    const-string v2, "width_org INTEGER DEFAULT 0"

    const/16 v17, 0x39

    aput-object v2, v1, v17

    const/16 v2, 0x3a

    const-string v17, "height_org INTEGER DEFAULT 0"

    aput-object v17, v1, v2

    .line 77
    const-string v2, "orientation_org INTEGER DEFAULT 0"

    const/16 v17, 0x3b

    aput-object v2, v1, v17

    const/16 v2, 0x3c

    const-string v17, "size_org INTEGER DEFAULT 0"

    aput-object v17, v1, v2

    .line 78
    const-string v2, "date_created INTEGER DEFAULT 0"

    const/16 v17, 0x3d

    aput-object v2, v1, v17

    const/16 v2, 0x3e

    const-string v17, "date_downloaded INTEGER DEFAULT 0"

    aput-object v17, v1, v2

    .line 79
    const-string v2, "download_path TEXT"

    const/16 v17, 0x3f

    aput-object v2, v1, v17

    const/16 v2, 0x40

    const-string v17, "source_path TEXT"

    aput-object v17, v1, v2

    const/16 v2, 0x41

    const-string v17, "source_package TEXT"

    aput-object v17, v1, v2

    .line 80
    const-string v2, "edit_data TEXT"

    const/16 v17, 0x42

    aput-object v2, v1, v17

    const/16 v2, 0x43

    const-string v17, "filter_data TEXT"

    aput-object v17, v1, v2

    const/16 v2, 0x44

    const-string v17, "crop_data TEXT"

    aput-object v17, v1, v2

    .line 81
    const-string v2, "object_id INTEGER DEFAULT 0"

    const/16 v17, 0x45

    aput-object v2, v1, v17

    const/16 v2, 0x46

    const-string v17, "category_id INTEGER DEFAULT 0"

    aput-object v17, v1, v2

    .line 82
    const-string v2, "scene_id INTEGER DEFAULT 0"

    const/16 v17, 0x47

    aput-object v2, v1, v17

    const/16 v2, 0x48

    const-string v17, "quality_score REAL DEFAULT 0"

    aput-object v17, v1, v2

    .line 83
    const-string v2, "blur_score REAL DEFAULT 0"

    const/16 v17, 0x49

    aput-object v2, v1, v17

    const/16 v2, 0x4a

    const-string v17, "face_count INTEGER DEFAULT 0"

    aput-object v17, v1, v2

    .line 84
    const-string v2, "pet_count INTEGER DEFAULT 0"

    const/16 v17, 0x4b

    aput-object v2, v1, v17

    const/16 v2, 0x4c

    const-string v17, "food_score REAL DEFAULT 0"

    aput-object v17, v1, v2

    .line 85
    const-string v2, "document_score REAL DEFAULT 0"

    const/16 v17, 0x4d

    aput-object v2, v1, v17

    const/16 v2, 0x4e

    const-string v17, "screenshot_score REAL DEFAULT 0"

    aput-object v17, v1, v2

    .line 50
    sput-object v1, Lcom/mahdi/galleryport/SecMediaProvider;->SEC_COLS:[Ljava/lang/String;

    .line 254
    const-string v1, "no such column: ([A-Za-z0-9_$.]+)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sput-object v1, Lcom/mahdi/galleryport/SecMediaProvider;->NO_COL:Ljava/util/regex/Pattern;

    .line 255
    const-string v1, "no such table: ([A-Za-z0-9_$]+)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sput-object v1, Lcom/mahdi/galleryport/SecMediaProvider;->NO_TABLE:Ljava/util/regex/Pattern;

    .line 256
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "files"

    aput-object v1, v0, v3

    const-string v1, "group_contents"

    aput-object v1, v0, v4

    const-string v1, "cloud"

    aput-object v1, v0, v5

    const-string v1, "highlight"

    aput-object v1, v0, v6

    .line 257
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

    .line 258
    const-string v1, "relationship"

    aput-object v1, v0, v14

    const-string v1, "trash"

    aput-object v1, v0, v15

    const-string v1, "log"

    aput-object v1, v0, v16

    .line 256
    sput-object v0, Lcom/mahdi/galleryport/SecMediaProvider;->TABLES:[Ljava/lang/String;

    .line 258
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 30
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 33
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J

    .line 30
    return-void
.end method

.method private static join(Ljava/util/List;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 220
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 221
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 222
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 223
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 221
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0
.end method

.method private mapPath(Ljava/lang/String;)Landroid/net/Uri;
    .locals 3

    .line 317
    const-string v0, "/images/media"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 318
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 319
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "content://media/external/images/media"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 321
    :cond_0
    const-string v0, "/video/media"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 322
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 323
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "content://media/external/video/media"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 325
    :cond_1
    const-string v0, "/files"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "content://media/external/file"

    if-eqz v1, :cond_2

    .line 326
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 327
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 329
    :cond_2
    const-string v0, "/media"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 330
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 331
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 333
    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method private declared-synchronized mirror()Landroid/database/sqlite/SQLiteDatabase;
    .locals 28

    move-object/from16 v1, p0

    monitor-enter p0

    .line 91
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 92
    iget-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_0

    iget-wide v4, v1, Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x3a98

    cmp-long v0, v4, v6

    if-gez v0, :cond_0

    iget-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit p0

    return-object v0

    .line 94
    :cond_0
    const/4 v4, 0x0

    :try_start_1
    invoke-static {v4}, Landroid/database/sqlite/SQLiteDatabase;->create(Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "CREATE TABLE files ("

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 96
    sget-object v5, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v6, v5

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_0
    if-lt v8, v6, :cond_16

    .line 97
    sget-object v5, Lcom/mahdi/galleryport/SecMediaProvider;->SEC_COLS:[Ljava/lang/String;

    array-length v6, v5

    const/4 v8, 0x0

    :goto_1
    if-lt v8, v6, :cond_15

    .line 99
    const-string v5, "__id INTEGER, __absID INTEGER, __year INTEGER,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    const-string v5, "__dateTaken INTEGER, __dateModified INTEGER,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 101
    const-string v5, "__Title TEXT, __absPath TEXT, __volumeName TEXT,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    const-string v5, "__bucketID INTEGER, __Type INTEGER, __deleteType INTEGER,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    const-string v5, "__width INTEGER, __height INTEGER, __orientation INTEGER,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 104
    const-string v5, "__mediaType INTEGER, __storageType INTEGER,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    const-string v5, "__ishide INTEGER DEFAULT 0, __sefFileType INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    const-string v5, "__isDrm INTEGER DEFAULT 0, __analyze_info TEXT,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    const-string v5, "__media_cache TEXT, __albumType INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    const-string v5, "__cloudServerId TEXT, __cloudTP TEXT, __cloudOriginalSize INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    const-string v5, "__cloudId TEXT, __cloudCachedPath TEXT, __cloudBackupState INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    const-string v5, "__cloudRevision INTEGER DEFAULT 0, __cloudServerPath TEXT,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    const-string v5, "__cloudOriginalBinaryHash TEXT, __cloudOriginalBinarySize INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    const-string v5, "__bestImage INTEGER DEFAULT 0, __burstGroupID INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    const-string v5, "__GroupMediaID INTEGER DEFAULT 0, __GroupMediaBest INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    const-string v5, "__albumID INTEGER DEFAULT 0, __albumName TEXT, __albumLevel INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    const-string v5, "__albumDeleted INTEGER DEFAULT 0, __albumShowInfo INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    const-string v5, "__parentAlbumId INTEGER DEFAULT 0, __ownerPackage TEXT, __relativePath TEXT,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    const-string v5, "__dateAdded INTEGER DEFAULT 0, __deleteTime INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    const-string v5, "__isFavourite INTEGER DEFAULT 0, __isHdr10Video INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    const-string v5, "__motionPhotoViewMode INTEGER DEFAULT 0, __fileDuration INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    const-string v5, "__latitude REAL, __longitude REAL, __Address TEXT, __countryCode TEXT,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    const-string v5, "__size INTEGER DEFAULT 0, __mimeType TEXT, __hash TEXT, __secMediaId INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 122
    const-string v5, "__sefFileSubType INTEGER DEFAULT 0, __storageType INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 123
    const-string v5, "__volumeValid INTEGER DEFAULT 1, __originPath TEXT, __originTitle TEXT,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    const-string v5, "__filterData TEXT, __dynamicViewInfo TEXT, __analyze_info TEXT)"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    iget-object v5, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 127
    const/16 v5, 0xd

    new-array v6, v5, [Ljava/lang/String;

    .line 128
    const-string v0, "CREATE TABLE group_contents (sec_media_id INTEGER, group_type INTEGER, group_id INTEGER, best_image INTEGER, bucket_id INTEGER)"

    aput-object v0, v6, v7

    .line 129
    const-string v0, "CREATE TABLE cloud (sec_media_id INTEGER, _id INTEGER, cloud_id TEXT)"

    const/4 v8, 0x1

    aput-object v0, v6, v8

    .line 130
    const-string v0, "CREATE TABLE highlight (sec_media_id INTEGER, _id INTEGER)"

    const/4 v9, 0x2

    aput-object v0, v6, v9

    .line 131
    const-string v0, "CREATE TABLE story_map (sec_media_id INTEGER, story_id INTEGER)"

    const/4 v9, 0x3

    aput-object v0, v6, v9

    .line 132
    const-string v0, "CREATE TABLE hide_album (bucket_id INTEGER, is_hide INTEGER)"

    const/4 v9, 0x4

    aput-object v0, v6, v9

    .line 133
    const-string v0, "CREATE TABLE location (sec_media_id INTEGER, addr TEXT, latitude REAL, longitude REAL)"

    const/4 v9, 0x5

    aput-object v0, v6, v9

    .line 134
    const-string v0, "CREATE TABLE analyze_info (sec_media_id INTEGER, info TEXT)"

    const/4 v9, 0x6

    aput-object v0, v6, v9

    .line 135
    const-string v0, "CREATE TABLE album (_id INTEGER PRIMARY KEY, __bucketID INTEGER, __absPath TEXT, __Title TEXT, folder_id INTEGER, folder_name TEXT, default_cover_path TEXT, cover_path TEXT, cover_rect TEXT, album_order INTEGER, album_count INTEGER, __ishide INTEGER, __sefFileType INTEGER, __isDrm INTEGER, __dateModified INTEGER, __volumeName TEXT, album_sync_status INTEGER DEFAULT 0, __coverSyncRecordId TEXT, __coverSyncData TEXT, __coverSyncDirty INTEGER, __restoreTimestamp INTEGER DEFAULT 0)"

    const/4 v9, 0x7

    aput-object v0, v6, v9

    .line 136
    const-string v0, "CREATE TABLE mxalbum (_id INTEGER PRIMARY KEY, __bucketID INTEGER, __absPath TEXT, __Title TEXT, folder_id INTEGER, __albumType INTEGER, __dateModified INTEGER, __volumeName TEXT, album_count INTEGER, __ishide INTEGER)"

    const/16 v9, 0x8

    aput-object v0, v6, v9

    .line 137
    const-string v0, "CREATE TABLE people (sec_media_id INTEGER, people_id INTEGER, name TEXT)"

    const/16 v9, 0x9

    aput-object v0, v6, v9

    .line 138
    const-string v0, "CREATE TABLE relationship (sec_media_id INTEGER, people_id INTEGER, relationship INTEGER)"

    const/16 v9, 0xa

    aput-object v0, v6, v9

    .line 139
    const-string v0, "CREATE TABLE trash (_id INTEGER, __width INTEGER, __height INTEGER)"

    const/16 v9, 0xb

    aput-object v0, v6, v9

    .line 140
    const-string v0, "CREATE TABLE log (_id INTEGER PRIMARY KEY, __category INTEGER, __timestamp TEXT, hash TEXT, volume TEXT, __log TEXT)"

    const/16 v9, 0xc

    aput-object v0, v6, v9

    .line 127
    nop

    .line 142
    const/4 v9, 0x0

    :goto_2
    if-lt v9, v5, :cond_14

    .line 144
    const-string v0, "external"

    invoke-static {v0}, Landroid/provider/MediaStore$Files;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 145
    nop

    .line 147
    :try_start_2
    invoke-virtual/range {p0 .. p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    .line 148
    const-string v12, "media_type IN (1,3)"

    .line 147
    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-virtual/range {v9 .. v14}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 149
    move-object v5, v0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 150
    :try_start_3
    const-string v5, "SecMediaProvider"

    const-string v6, "mirror query failed"

    invoke-static {v5, v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v5, v4

    .line 152
    :goto_3
    if-eqz v5, :cond_13

    .line 153
    iget-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 155
    :try_start_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 156
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 157
    sget-object v9, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v10, v9

    const/4 v11, 0x0

    :goto_4
    if-lt v11, v10, :cond_12

    .line 158
    const-string v9, "__id"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v9, "__absID"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v9, "__year"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 159
    const-string v9, "__dateTaken"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v9, "__dateModified"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 160
    const-string v9, "__Title"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v9, "__absPath"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 161
    const-string v9, "__volumeName"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v9, "__bucketID"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 162
    const-string v9, "__Type"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v9, "__width"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v9, "__height"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 163
    const-string v9, "__orientation"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v9, "__mediaType"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 164
    const/4 v9, 0x0

    :goto_5
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v10

    if-lt v9, v10, :cond_11

    .line 165
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    sub-int/2addr v9, v8

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 166
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "INSERT INTO files ("

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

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

    .line 167
    const-string v0, "_id"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    .line 168
    const-string v0, "date_taken"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    .line 169
    const-string v0, "date_modified"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    .line 170
    const-string v0, "_display_name"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v12

    .line 171
    const-string v0, "_data"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v13

    .line 172
    const-string v0, "bucket_id"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v14

    .line 173
    const-string v0, "media_type"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v15

    .line 174
    const-string v0, "width"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    .line 175
    const-string v0, "height"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    .line 176
    const-string v0, "orientation"

    move-wide/from16 v16, v2

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 177
    nop

    :goto_6
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-nez v0, :cond_1

    .line 203
    iget-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 204
    nop

    .line 205
    :try_start_5
    iget-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 206
    invoke-interface {v5}, Landroid/database/Cursor;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto/16 :goto_16

    .line 178
    :cond_1
    :try_start_6
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/Object;

    .line 179
    const/4 v3, 0x0

    :goto_7
    move-object/from16 v18, v6

    sget-object v6, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v6, v6

    if-lt v3, v6, :cond_e

    .line 183
    const-wide/16 v19, 0x0

    if-ltz v9, :cond_2

    invoke-interface {v5, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v21

    goto :goto_8

    :cond_2
    move-wide/from16 v21, v19

    .line 184
    :goto_8
    if-ltz v10, :cond_3

    invoke-interface {v5, v10}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-nez v3, :cond_3

    invoke-interface {v5, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v23

    goto :goto_9

    :cond_3
    move-wide/from16 v23, v19

    .line 185
    :goto_9
    if-ltz v11, :cond_4

    invoke-interface {v5, v11}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-nez v3, :cond_4

    invoke-interface {v5, v11}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v25

    goto :goto_a

    :cond_4
    move-wide/from16 v25, v19

    .line 186
    :goto_a
    sget-object v3, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v3, v3

    .line 187
    add-int/lit8 v6, v3, 0x1

    invoke-static/range {v21 .. v22}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v27

    aput-object v27, v0, v3

    .line 188
    add-int/lit8 v3, v6, 0x1

    invoke-static/range {v21 .. v22}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v21

    aput-object v21, v0, v6

    .line 189
    add-int/lit8 v6, v3, 0x1

    cmp-long v21, v23, v19

    if-lez v21, :cond_5

    invoke-static/range {v23 .. v24}, Lcom/mahdi/galleryport/SecMediaProvider;->yearOf(J)I

    move-result v21

    goto :goto_b

    :cond_5
    const/16 v21, 0x0

    :goto_b
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    aput-object v21, v0, v3

    .line 190
    add-int/lit8 v3, v6, 0x1

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v21

    aput-object v21, v0, v6

    .line 191
    add-int/lit8 v6, v3, 0x1

    invoke-static/range {v25 .. v26}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v21

    aput-object v21, v0, v3

    .line 192
    add-int/lit8 v3, v6, 0x1

    if-ltz v12, :cond_6

    invoke-interface {v5, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v21

    goto :goto_c

    :cond_6
    const/16 v21, 0x0

    :goto_c
    aput-object v21, v0, v6

    .line 193
    add-int/lit8 v6, v3, 0x1

    if-ltz v13, :cond_7

    invoke-interface {v5, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v21

    goto :goto_d

    :cond_7
    const/16 v21, 0x0

    :goto_d
    aput-object v21, v0, v3

    .line 194
    add-int/lit8 v3, v6, 0x1

    const-string v21, "external_primary"

    aput-object v21, v0, v6

    .line 195
    add-int/lit8 v6, v3, 0x1

    if-ltz v14, :cond_8

    invoke-interface {v5, v14}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v19

    :cond_8
    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v19

    aput-object v19, v0, v3

    .line 196
    add-int/lit8 v3, v6, 0x1

    if-ltz v15, :cond_9

    invoke-interface {v5, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    goto :goto_e

    :cond_9
    const/16 v19, 0x0

    :goto_e
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    aput-object v19, v0, v6

    .line 197
    add-int/lit8 v6, v3, 0x1

    if-ltz v4, :cond_a

    invoke-interface {v5, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    goto :goto_f

    :cond_a
    const/16 v19, 0x0

    :goto_f
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    aput-object v19, v0, v3

    .line 198
    add-int/lit8 v3, v6, 0x1

    if-ltz v7, :cond_b

    invoke-interface {v5, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    goto :goto_10

    :cond_b
    const/16 v19, 0x0

    :goto_10
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    aput-object v19, v0, v6

    .line 199
    add-int/lit8 v6, v3, 0x1

    if-ltz v2, :cond_c

    invoke-interface {v5, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    goto :goto_11

    :cond_c
    const/16 v19, 0x0

    :goto_11
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    aput-object v19, v0, v3

    .line 200
    if-ltz v15, :cond_d

    invoke-interface {v5, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    goto :goto_12

    :cond_d
    const/4 v3, 0x0

    :goto_12
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v6
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 201
    :try_start_7
    iget-object v3, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v3, v8, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_13

    :catch_1
    move-exception v0

    :goto_13
    move-object/from16 v6, v18

    goto/16 :goto_6

    .line 180
    :cond_e
    :try_start_8
    sget-object v6, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    aget-object v6, v6, v3

    invoke-interface {v5, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    .line 181
    if-ltz v6, :cond_10

    invoke-interface {v5, v6}, Landroid/database/Cursor;->isNull(I)Z

    move-result v19

    if-eqz v19, :cond_f

    goto :goto_14

    :cond_f
    invoke-interface {v5, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    goto :goto_15

    :cond_10
    :goto_14
    const/4 v6, 0x0

    :goto_15
    aput-object v6, v0, v3

    .line 179
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v6, v18

    goto/16 :goto_7

    .line 164
    :cond_11
    move-wide/from16 v16, v2

    move-object/from16 v18, v6

    const-string v2, "?,"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v9, 0x1

    move-wide/from16 v2, v16

    move-object/from16 v6, v18

    const/4 v4, 0x0

    const/4 v7, 0x0

    goto/16 :goto_5

    .line 157
    :cond_12
    move-wide/from16 v16, v2

    move-object/from16 v18, v6

    aget-object v2, v9, v11

    move-object/from16 v3, v18

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    add-int/lit8 v11, v11, 0x1

    move-object v6, v3

    move-wide/from16 v2, v16

    const/4 v4, 0x0

    const/4 v7, 0x0

    goto/16 :goto_4

    .line 204
    :catchall_0
    move-exception v0

    .line 205
    :try_start_9
    iget-object v2, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 206
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    .line 207
    throw v0

    .line 152
    :cond_13
    move-wide/from16 v16, v2

    .line 209
    :goto_16
    move-wide/from16 v2, v16

    iput-wide v2, v1, Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J

    .line 210
    iget-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    monitor-exit p0

    return-object v0

    .line 142
    :cond_14
    :try_start_a
    aget-object v0, v6, v9
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    :try_start_b
    iget-object v4, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v4, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_2
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    goto :goto_17

    :catch_2
    move-exception v0

    :goto_17
    add-int/lit8 v9, v9, 0x1

    const/4 v4, 0x0

    const/4 v7, 0x0

    goto/16 :goto_2

    .line 97
    :cond_15
    :try_start_c
    aget-object v4, v5, v8

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ","

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v8, v8, 0x1

    const/4 v4, 0x0

    const/4 v7, 0x0

    goto/16 :goto_1

    .line 96
    :cond_16
    aget-object v4, v5, v8

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " TEXT,"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    add-int/lit8 v8, v8, 0x1

    const/4 v4, 0x0

    const/4 v7, 0x0

    goto/16 :goto_0

    .line 90
    :catchall_1
    move-exception v0

    monitor-exit p0

    goto :goto_19

    :goto_18
    throw v0

    :goto_19
    goto :goto_18
.end method

.method private declared-synchronized rawSql(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    .locals 13

    monitor-enter p0

    .line 264
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x28

    const/4 v3, 0x1

    if-lt v1, v2, :cond_0

    .line 300
    :try_start_0
    new-instance p1, Landroid/database/MatrixCursor;

    new-array p2, v3, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, p2, v0

    invoke-direct {p1, p2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 263
    :catchall_0
    move-exception p1

    goto/16 :goto_5

    .line 265
    :cond_0
    nop

    .line 267
    const/4 v2, 0x0

    :try_start_1
    invoke-direct {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->mirror()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v4

    invoke-virtual {v4, p1, p2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 268
    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    .line 269
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    .line 270
    const/4 v4, -0x1

    invoke-interface {v2, v4}, Landroid/database/Cursor;->moveToPosition(I)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 271
    monitor-exit p0

    return-object v2

    .line 272
    :catch_0
    move-exception v4

    .line 273
    if-eqz v2, :cond_1

    :try_start_2
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catch_1
    move-exception v2

    .line 274
    :cond_1
    :goto_1
    :try_start_3
    invoke-virtual {v4}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 275
    sget-object v4, Lcom/mahdi/galleryport/SecMediaProvider;->NO_COL:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 276
    sget-object v5, Lcom/mahdi/galleryport/SecMediaProvider;->NO_TABLE:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 277
    nop

    .line 278
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 279
    invoke-virtual {v4, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    .line 280
    const/16 v5, 0x2e

    invoke-virtual {v4, v5}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v5

    .line 281
    if-ltz v5, :cond_2

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 282
    :cond_2
    sget-object v5, Lcom/mahdi/galleryport/SecMediaProvider;->TABLES:[Ljava/lang/String;

    array-length v6, v5

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_2
    if-lt v7, v6, :cond_3

    .line 286
    goto :goto_4

    .line 282
    :cond_3
    aget-object v9, v5, v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 283
    :try_start_4
    invoke-direct {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->mirror()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "ALTER TABLE "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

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
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    const/4 v8, 0x1

    goto :goto_3

    .line 284
    :catch_2
    move-exception v9

    .line 282
    :goto_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 286
    :cond_4
    :try_start_5
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 287
    invoke-virtual {v5, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 289
    :try_start_6
    invoke-direct {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->mirror()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "CREATE TABLE IF NOT EXISTS "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 290
    const-string v6, " (_id INTEGER, sec_media_id INTEGER, __id INTEGER, __absID INTEGER)"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 289
    invoke-virtual {v5, v4}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 291
    nop

    .line 292
    const/4 v8, 0x1

    goto :goto_4

    :catch_3
    move-exception v4

    .line 294
    :cond_5
    const/4 v8, 0x0

    :goto_4
    if-nez v8, :cond_6

    .line 295
    :try_start_7
    const-string p2, "SecMediaProvider"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "raw_sql failed: "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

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

    .line 296
    new-instance p1, Landroid/database/MatrixCursor;

    new-array p2, v3, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, p2, v0

    invoke-direct {p1, p2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    monitor-exit p0

    return-object p1

    .line 264
    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 263
    :goto_5
    monitor-exit p0

    goto :goto_7

    :goto_6
    throw p1

    :goto_7
    goto :goto_6
.end method

.method private static yearOf(J)I
    .locals 1

    .line 214
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 215
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 216
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    return p0
.end method


# virtual methods
.method public call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 0

    .line 306
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    return-object p1
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 2

    .line 348
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-direct {p0, p1}, Lcom/mahdi/galleryport/SecMediaProvider;->mapPath(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 349
    const/4 v0, 0x0

    if-nez p1, :cond_1

    return v0

    .line 350
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1, p2, p3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    .line 351
    :catch_0
    move-exception p1

    const-string p2, "SecMediaProvider"

    const-string p3, "delete failed"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 0

    .line 336
    const-string p1, "vnd.android.cursor.dir/secmedia"

    return-object p1
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 2

    .line 340
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-direct {p0, p1}, Lcom/mahdi/galleryport/SecMediaProvider;->mapPath(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 341
    const/4 v0, 0x0

    if-nez p1, :cond_1

    return-object v0

    .line 342
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 343
    :catch_0
    move-exception p1

    const-string p2, "SecMediaProvider"

    const-string v1, "insert failed"

    invoke-static {p2, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method public onCreate()Z
    .locals 1

    .line 88
    const/4 v0, 0x1

    return v0
.end method

.method public openFile(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 311
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-direct {p0, v0}, Lcom/mahdi/galleryport/SecMediaProvider;->mapPath(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 312
    if-eqz v0, :cond_1

    .line 313
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, v0, p2}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    return-object p1

    .line 312
    :cond_1
    new-instance p2, Ljava/io/FileNotFoundException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 10

    .line 229
    const-string v0, "_id"

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 231
    :goto_0
    const/4 v2, 0x0

    const/4 v3, 0x1

    :try_start_0
    const-string v4, "/raw_sql"

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 232
    nop

    .line 233
    if-eqz p3, :cond_2

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result p5

    if-eqz p5, :cond_1

    goto :goto_1

    .line 234
    :cond_1
    invoke-direct {p0, p3, p4}, Lcom/mahdi/galleryport/SecMediaProvider;->rawSql(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1

    .line 233
    :cond_2
    :goto_1
    new-instance p4, Landroid/database/MatrixCursor;

    new-array p5, v3, [Ljava/lang/String;

    aput-object v0, p5, v2

    invoke-direct {p4, p5}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    return-object p4

    .line 236
    :cond_3
    invoke-direct {p0, v1}, Lcom/mahdi/galleryport/SecMediaProvider;->mapPath(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    .line 237
    if-eqz v5, :cond_4

    .line 238
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 239
    nop

    .line 238
    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    move-object v9, p5

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 249
    :cond_4
    new-instance p1, Landroid/database/MatrixCursor;

    if-eqz p2, :cond_5

    array-length p3, p2

    if-lez p3, :cond_5

    .line 250
    goto :goto_2

    :cond_5
    new-array p2, v3, [Ljava/lang/String;

    aput-object v0, p2, v2

    .line 249
    :goto_2
    invoke-direct {p1, p2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    return-object p1

    .line 241
    :catch_0
    move-exception p4

    .line 242
    new-instance p5, Ljava/lang/StringBuilder;

    const-string v1, "query failed "

    invoke-direct {p5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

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

    .line 244
    if-eqz p2, :cond_6

    array-length p1, p2

    if-lez p1, :cond_6

    .line 245
    goto :goto_3

    :cond_6
    new-array p2, v3, [Ljava/lang/String;

    aput-object v0, p2, v2

    .line 244
    :goto_3
    nop

    .line 246
    :try_start_1
    new-instance p1, Landroid/database/MatrixCursor;

    invoke-direct {p1, p2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-object p1

    .line 247
    :catch_1
    move-exception p1

    new-instance p1, Landroid/database/MatrixCursor;

    new-array p2, v3, [Ljava/lang/String;

    aput-object v0, p2, v2

    invoke-direct {p1, p2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    return-object p1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 2

    .line 356
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-direct {p0, p1}, Lcom/mahdi/galleryport/SecMediaProvider;->mapPath(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 357
    const/4 v0, 0x0

    if-nez p1, :cond_1

    return v0

    .line 358
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1, p2, p3, p4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    .line 359
    :catch_0
    move-exception p1

    const-string p2, "SecMediaProvider"

    const-string p3, "update failed"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method
