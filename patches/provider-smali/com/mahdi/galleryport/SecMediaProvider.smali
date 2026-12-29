.class public Lcom/mahdi/galleryport/SecMediaProvider;
.super Landroid/content/ContentProvider;
.source "SecMediaProvider.java"


# static fields
.field private static final COLS:[Ljava/lang/String;

.field private static final SEC_COLS:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "SecMediaProvider"


# instance fields
.field private db:Landroid/database/sqlite/SQLiteDatabase;

.field private dbBuiltAt:J


# direct methods
.method static constructor <clinit>()V
    .registers 25

    .line 31
    const/16 v0, 0x2f

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "_id"

    aput-object v3, v1, v2

    const/4 v3, 0x1

    const-string v4, "_data"

    aput-object v4, v1, v3

    const/4 v4, 0x2

    const-string v5, "_size"

    aput-object v5, v1, v4

    const/4 v5, 0x3

    const-string v6, "_display_name"

    aput-object v6, v1, v5

    const/4 v6, 0x4

    const-string v7, "title"

    aput-object v7, v1, v6

    const/4 v7, 0x5

    const-string v8, "mime_type"

    aput-object v8, v1, v7

    const/4 v8, 0x6

    const-string v9, "date_added"

    aput-object v9, v1, v8

    const/4 v9, 0x7

    const-string v10, "date_modified"

    aput-object v10, v1, v9

    const/16 v10, 0x8

    const-string v11, "date_taken"

    aput-object v11, v1, v10

    const/16 v11, 0x9

    const-string v12, "media_type"

    aput-object v12, v1, v11

    const/16 v12, 0xa

    const-string v13, "bucket_id"

    aput-object v13, v1, v12

    const/16 v13, 0xb

    const-string v14, "bucket_display_name"

    aput-object v14, v1, v13

    const/16 v14, 0xc

    const-string v15, "width"

    aput-object v15, v1, v14

    const/16 v15, 0xd

    const-string v16, "height"

    aput-object v16, v1, v15

    const/16 v16, 0xe

    const-string v17, "duration"

    aput-object v17, v1, v16

    const/16 v17, 0xf

    const-string v18, "orientation"

    aput-object v18, v1, v17

    const/16 v18, 0x10

    const-string v19, "is_pending"

    aput-object v19, v1, v18

    const/16 v19, 0x11

    const-string v20, "is_trashed"

    aput-object v20, v1, v19

    const/16 v20, 0x12

    const-string v21, "relative_path"

    aput-object v21, v1, v20

    const/16 v21, 0x13

    const-string v22, "volume_name"

    aput-object v22, v1, v21

    const/16 v22, 0x14

    const-string v23, "latitude"

    aput-object v23, v1, v22

    const-string v23, "longitude"

    const/16 v24, 0x15

    aput-object v23, v1, v24

    const-string v23, "artist"

    const/16 v24, 0x16

    aput-object v23, v1, v24

    const-string v23, "album"

    const/16 v24, 0x17

    aput-object v23, v1, v24

    const-string v23, "composer"

    const/16 v24, 0x18

    aput-object v23, v1, v24

    const-string v23, "genre"

    const/16 v24, 0x19

    aput-object v23, v1, v24

    const-string v23, "year"

    const/16 v24, 0x1a

    aput-object v23, v1, v24

    const-string v23, "track"

    const/16 v24, 0x1b

    aput-object v23, v1, v24

    const-string v23, "resolution"

    const/16 v24, 0x1c

    aput-object v23, v1, v24

    const-string v23, "description"

    const/16 v24, 0x1d

    aput-object v23, v1, v24

    const-string v23, "datetaken"

    const/16 v24, 0x1e

    aput-object v23, v1, v24

    const-string v23, "mini_thumb_magic"

    const/16 v24, 0x1f

    aput-object v23, v1, v24

    const-string v23, "parent"

    const/16 v24, 0x20

    aput-object v23, v1, v24

    const-string v23, "storage_id"

    const/16 v24, 0x21

    aput-object v23, v1, v24

    const-string v23, "primary_directory"

    const/16 v24, 0x22

    aput-object v23, v1, v24

    const-string v23, "secondary_directory"

    const/16 v24, 0x23

    aput-object v23, v1, v24

    const-string v23, "owner_package_name"

    const/16 v24, 0x24

    aput-object v23, v1, v24

    const-string v23, "is_favorite"

    const/16 v24, 0x25

    aput-object v23, v1, v24

    const-string v23, "is_drm"

    const/16 v24, 0x26

    aput-object v23, v1, v24

    const-string v23, "generation_added"

    const/16 v24, 0x27

    aput-object v23, v1, v24

    const-string v23, "generation_modified"

    const/16 v24, 0x28

    aput-object v23, v1, v24

    const-string v23, "xmp"

    const/16 v24, 0x29

    aput-object v23, v1, v24

    const-string v23, "document_id"

    const/16 v24, 0x2a

    aput-object v23, v1, v24

    const-string v23, "instance_id"

    const/16 v24, 0x2b

    aput-object v23, v1, v24

    const-string v23, "original_document_id"

    const/16 v24, 0x2c

    aput-object v23, v1, v24

    const-string v23, "transcode_status"

    const/16 v24, 0x2d

    aput-object v23, v1, v24

    const-string v23, "special_format"

    const/16 v24, 0x2e

    aput-object v23, v1, v24

    sput-object v1, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    .line 45
    const/16 v1, 0x4f

    new-array v1, v1, [Ljava/lang/String;

    const-string v23, "group_type INTEGER DEFAULT 0"

    aput-object v23, v1, v2

    const-string v2, "group_id INTEGER DEFAULT 0"

    aput-object v2, v1, v3

    const-string v2, "burst_group_id INTEGER DEFAULT 0"

    aput-object v2, v1, v4

    const-string v2, "best_image INTEGER DEFAULT 0"

    aput-object v2, v1, v5

    const-string v2, "is_hide INTEGER DEFAULT 0"

    aput-object v2, v1, v6

    const-string v2, "is_cloud INTEGER DEFAULT 0"

    aput-object v2, v1, v7

    const-string v2, "cloud_original_size INTEGER DEFAULT 0"

    aput-object v2, v1, v8

    const-string v2, "cloud_thumb_path TEXT"

    aput-object v2, v1, v9

    const-string v2, "sec_media_id INTEGER DEFAULT 0"

    aput-object v2, v1, v10

    const-string v2, "sef_file_type INTEGER DEFAULT 0"

    aput-object v2, v1, v11

    const-string v2, "revitalized_type INTEGER DEFAULT 0"

    aput-object v2, v1, v12

    const-string v2, "revitalized_path TEXT"

    aput-object v2, v1, v13

    const-string v2, "recent_primary INTEGER DEFAULT 0"

    aput-object v2, v1, v14

    const-string v2, "ai_cache TEXT"

    aput-object v2, v1, v15

    const-string v2, "datetime INTEGER DEFAULT 0"

    aput-object v2, v1, v16

    const-string v2, "date_touched INTEGER DEFAULT 0"

    aput-object v2, v1, v17

    const-string v2, "thumb_path TEXT"

    aput-object v2, v1, v18

    const-string v2, "cover_path TEXT"

    aput-object v2, v1, v19

    const-string v2, "location TEXT"

    aput-object v2, v1, v20

    const-string v2, "people_id INTEGER DEFAULT 0"

    aput-object v2, v1, v21

    const-string v2, "face_id INTEGER DEFAULT 0"

    aput-object v2, v1, v22

    const-string v2, "story_id INTEGER DEFAULT 0"

    const/16 v3, 0x15

    aput-object v2, v1, v3

    const-string v2, "highlight_id INTEGER DEFAULT 0"

    const/16 v3, 0x16

    aput-object v2, v1, v3

    const-string v2, "is_screenshot INTEGER DEFAULT 0"

    const/16 v3, 0x17

    aput-object v2, v1, v3

    const-string v2, "is_recording INTEGER DEFAULT 0"

    const/16 v3, 0x18

    aput-object v2, v1, v3

    const-string v2, "motion_photo INTEGER DEFAULT 0"

    const/16 v3, 0x19

    aput-object v2, v1, v3

    const-string v2, "hdr INTEGER DEFAULT 0"

    const/16 v3, 0x1a

    aput-object v2, v1, v3

    const-string v2, "live_photo INTEGER DEFAULT 0"

    const/16 v3, 0x1b

    aput-object v2, v1, v3

    const-string v2, "super_slow_motion INTEGER DEFAULT 0"

    const/16 v3, 0x1c

    aput-object v2, v1, v3

    const-string v2, "slow_motion INTEGER DEFAULT 0"

    const/16 v3, 0x1d

    aput-object v2, v1, v3

    const-string v2, "video_codec TEXT"

    const/16 v3, 0x1e

    aput-object v2, v1, v3

    const-string v2, "audio_codec TEXT"

    const/16 v3, 0x1f

    aput-object v2, v1, v3

    const-string v2, "bitrate INTEGER DEFAULT 0"

    const/16 v3, 0x20

    aput-object v2, v1, v3

    const-string v2, "frame_rate INTEGER DEFAULT 0"

    const/16 v3, 0x21

    aput-object v2, v1, v3

    const-string v2, "capture_fps INTEGER DEFAULT 0"

    const/16 v3, 0x22

    aput-object v2, v1, v3

    const-string v2, "camera_id INTEGER DEFAULT 0"

    const/16 v3, 0x23

    aput-object v2, v1, v3

    const-string v2, "iso INTEGER DEFAULT 0"

    const/16 v3, 0x24

    aput-object v2, v1, v3

    const-string v2, "exposure_time TEXT"

    const/16 v3, 0x25

    aput-object v2, v1, v3

    const-string v2, "f_number TEXT"

    const/16 v3, 0x26

    aput-object v2, v1, v3

    const-string v2, "focal_length TEXT"

    const/16 v3, 0x27

    aput-object v2, v1, v3

    const-string v2, "white_balance INTEGER DEFAULT 0"

    const/16 v3, 0x28

    aput-object v2, v1, v3

    const-string v2, "flash INTEGER DEFAULT 0"

    const/16 v3, 0x29

    aput-object v2, v1, v3

    const-string v2, "make TEXT"

    const/16 v3, 0x2a

    aput-object v2, v1, v3

    const-string v2, "model TEXT"

    const/16 v3, 0x2b

    aput-object v2, v1, v3

    const-string v2, "software TEXT"

    const/16 v3, 0x2c

    aput-object v2, v1, v3

    const-string v2, "rating INTEGER DEFAULT 0"

    const/16 v3, 0x2d

    aput-object v2, v1, v3

    const-string v2, "favorite INTEGER DEFAULT 0"

    const/16 v3, 0x2e

    aput-object v2, v1, v3

    const-string v2, "trash_time INTEGER DEFAULT 0"

    aput-object v2, v1, v0

    const-string v0, "deleted_time INTEGER DEFAULT 0"

    const/16 v2, 0x30

    aput-object v0, v1, v2

    const-string v0, "sync_status INTEGER DEFAULT 0"

    const/16 v2, 0x31

    aput-object v0, v1, v2

    const-string v0, "cloud_id TEXT"

    const/16 v2, 0x32

    aput-object v0, v1, v2

    const-string v0, "server_id TEXT"

    const/16 v2, 0x33

    aput-object v0, v1, v2

    const-string v0, "hash TEXT"

    const/16 v2, 0x34

    aput-object v0, v1, v2

    const-string v0, "checksum TEXT"

    const/16 v2, 0x35

    aput-object v0, v1, v2

    const-string v0, "uuid TEXT"

    const/16 v2, 0x36

    aput-object v0, v1, v2

    const-string v0, "local_id INTEGER DEFAULT 0"

    const/16 v2, 0x37

    aput-object v0, v1, v2

    const-string v0, "remote_id TEXT"

    const/16 v2, 0x38

    aput-object v0, v1, v2

    const-string v0, "width_org INTEGER DEFAULT 0"

    const/16 v2, 0x39

    aput-object v0, v1, v2

    const-string v0, "height_org INTEGER DEFAULT 0"

    const/16 v2, 0x3a

    aput-object v0, v1, v2

    const-string v0, "orientation_org INTEGER DEFAULT 0"

    const/16 v2, 0x3b

    aput-object v0, v1, v2

    const-string v0, "size_org INTEGER DEFAULT 0"

    const/16 v2, 0x3c

    aput-object v0, v1, v2

    const-string v0, "date_created INTEGER DEFAULT 0"

    const/16 v2, 0x3d

    aput-object v0, v1, v2

    const-string v0, "date_downloaded INTEGER DEFAULT 0"

    const/16 v2, 0x3e

    aput-object v0, v1, v2

    const-string v0, "download_path TEXT"

    const/16 v2, 0x3f

    aput-object v0, v1, v2

    const-string v0, "source_path TEXT"

    const/16 v2, 0x40

    aput-object v0, v1, v2

    const-string v0, "source_package TEXT"

    const/16 v2, 0x41

    aput-object v0, v1, v2

    const-string v0, "edit_data TEXT"

    const/16 v2, 0x42

    aput-object v0, v1, v2

    const-string v0, "filter_data TEXT"

    const/16 v2, 0x43

    aput-object v0, v1, v2

    const-string v0, "crop_data TEXT"

    const/16 v2, 0x44

    aput-object v0, v1, v2

    const-string v0, "object_id INTEGER DEFAULT 0"

    const/16 v2, 0x45

    aput-object v0, v1, v2

    const-string v0, "category_id INTEGER DEFAULT 0"

    const/16 v2, 0x46

    aput-object v0, v1, v2

    const-string v0, "scene_id INTEGER DEFAULT 0"

    const/16 v2, 0x47

    aput-object v0, v1, v2

    const-string v0, "quality_score REAL DEFAULT 0"

    const/16 v2, 0x48

    aput-object v0, v1, v2

    const-string v0, "blur_score REAL DEFAULT 0"

    const/16 v2, 0x49

    aput-object v0, v1, v2

    const-string v0, "face_count INTEGER DEFAULT 0"

    const/16 v2, 0x4a

    aput-object v0, v1, v2

    const-string v0, "pet_count INTEGER DEFAULT 0"

    const/16 v2, 0x4b

    aput-object v0, v1, v2

    const-string v0, "food_score REAL DEFAULT 0"

    const/16 v2, 0x4c

    aput-object v0, v1, v2

    const-string v0, "document_score REAL DEFAULT 0"

    const/16 v2, 0x4d

    aput-object v0, v1, v2

    const-string v0, "screenshot_score REAL DEFAULT 0"

    const/16 v2, 0x4e

    aput-object v0, v1, v2

    sput-object v1, Lcom/mahdi/galleryport/SecMediaProvider;->SEC_COLS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 25
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 28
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

    .line 197
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 198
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

    .line 199
    :cond_1f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 200
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private mapPath(Ljava/lang/String;)Landroid/net/Uri;
    .registers 5

    .line 231
    const-string v0, "/images/media"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 232
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 233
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

    .line 235
    :cond_28
    const-string v0, "/video/media"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_50

    .line 236
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 237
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

    .line 239
    :cond_50
    const-string v0, "/files"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "content://media/external/file"

    if-eqz v1, :cond_78

    .line 240
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 241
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

    .line 243
    :cond_78
    const-string v0, "/media"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9e

    .line 244
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 245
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

    .line 247
    :cond_9e
    const/4 p1, 0x0

    return-object p1
.end method

.method private declared-synchronized mirror()Landroid/database/sqlite/SQLiteDatabase;
    .registers 29

    move-object/from16 v1, p0

    monitor-enter p0

    .line 86
    :try_start_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 87
    iget-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_19

    iget-wide v4, v1, Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x3a98

    cmp-long v0, v4, v6

    if-gez v0, :cond_19

    iget-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_321

    monitor-exit p0

    return-object v0

    .line 88
    :cond_19
    :try_start_19
    iget-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_1b
    .catchall {:try_start_19 .. :try_end_1b} :catchall_321

    if-eqz v0, :cond_24

    :try_start_1d
    iget-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_22} :catch_23
    .catchall {:try_start_1d .. :try_end_22} :catchall_321

    goto :goto_24

    :catch_23
    move-exception v0

    .line 89
    :cond_24
    :goto_24
    const/4 v4, 0x0

    :try_start_25
    invoke-static {v4}, Landroid/database/sqlite/SQLiteDatabase;->create(Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "CREATE TABLE files ("

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 91
    sget-object v5, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v6, v5

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_37
    if-ge v8, v6, :cond_47

    aget-object v9, v5, v8

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " TEXT,"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v8, v8, 0x1

    goto :goto_37

    .line 92
    :cond_47
    sget-object v5, Lcom/mahdi/galleryport/SecMediaProvider;->SEC_COLS:[Ljava/lang/String;

    array-length v6, v5

    const/4 v8, 0x0

    :goto_4b
    if-ge v8, v6, :cond_5b

    aget-object v9, v5, v8

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ","

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v8, v8, 0x1

    goto :goto_4b

    .line 94
    :cond_5b
    const-string v5, "__id INTEGER, __absID INTEGER, __year INTEGER,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    const-string v5, "__dateTaken INTEGER, __dateModified INTEGER,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    const-string v5, "__Title TEXT, __absPath TEXT, __volumeName TEXT,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    const-string v5, "__bucketID INTEGER, __Type INTEGER, __deleteType INTEGER,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    const-string v5, "__width INTEGER, __height INTEGER, __orientation INTEGER,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    const-string v5, "__mediaType INTEGER, __storageType INTEGER,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    const-string v5, "__ishide INTEGER DEFAULT 0, __sefFileType INTEGER DEFAULT 0,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 101
    const-string v5, "__isDrm INTEGER DEFAULT 0, __analyze_info TEXT,"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    const-string v5, "__media_cache TEXT, __albumType INTEGER DEFAULT 0)"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    iget-object v5, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 105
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

    const-string v0, "CREATE TABLE album (_id INTEGER PRIMARY KEY, __bucketID INTEGER, __absPath TEXT, __Title TEXT, folder_id INTEGER, folder_name TEXT, default_cover_path TEXT, cover_path TEXT, cover_rect TEXT, album_order INTEGER, album_count INTEGER, __ishide INTEGER, __sefFileType INTEGER, __isDrm INTEGER, __dateModified INTEGER, __volumeName TEXT, album_sync_status INTEGER DEFAULT 0, __coverSyncRecordId TEXT, __coverSyncData TEXT, __coverSyncDirty INTEGER, __restoreTimestamp INTEGER DEFAULT 0)"

    const/4 v9, 0x7

    aput-object v0, v6, v9

    const-string v0, "CREATE TABLE mxalbum (_id INTEGER PRIMARY KEY, __bucketID INTEGER, __absPath TEXT, __Title TEXT, folder_id INTEGER, __albumType INTEGER, __dateModified INTEGER, __volumeName TEXT, album_count INTEGER, __ishide INTEGER)"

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

    .line 120
    const/4 v9, 0x0

    :goto_db
    if-ge v9, v5, :cond_e9

    aget-object v0, v6, v9
    :try_end_df
    .catchall {:try_start_25 .. :try_end_df} :catchall_321

    :try_start_df
    iget-object v10, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v10, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_e4
    .catch Ljava/lang/Exception; {:try_start_df .. :try_end_e4} :catch_e5
    .catchall {:try_start_df .. :try_end_e4} :catchall_321

    goto :goto_e6

    :catch_e5
    move-exception v0

    :goto_e6
    add-int/lit8 v9, v9, 0x1

    goto :goto_db

    .line 122
    :cond_e9
    :try_start_e9
    const-string v0, "external"

    invoke-static {v0}, Landroid/provider/MediaStore$Files;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v10
    :try_end_ef
    .catchall {:try_start_e9 .. :try_end_ef} :catchall_321

    .line 123
    nop

    .line 125
    :try_start_f0
    invoke-virtual/range {p0 .. p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    sget-object v11, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    const-string v12, "media_type IN (1,3)"

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-virtual/range {v9 .. v14}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_102
    .catch Ljava/lang/Exception; {:try_start_f0 .. :try_end_102} :catch_104
    .catchall {:try_start_f0 .. :try_end_102} :catchall_321

    .line 129
    move-object v5, v0

    goto :goto_10d

    .line 127
    :catch_104
    move-exception v0

    .line 128
    :try_start_105
    const-string v5, "SecMediaProvider"

    const-string v6, "mirror query failed"

    invoke-static {v5, v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v5, v4

    .line 130
    :goto_10d
    if-eqz v5, :cond_317

    .line 131
    iget-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_114
    .catchall {:try_start_105 .. :try_end_114} :catchall_321

    .line 133
    :try_start_114
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 134
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 135
    sget-object v9, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v10, v9

    const/4 v11, 0x0

    :goto_122
    if-ge v11, v10, :cond_12c

    aget-object v12, v9, v11

    invoke-interface {v6, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    goto :goto_122

    .line 136
    :cond_12c
    const-string v9, "__id"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v9, "__absID"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v9, "__year"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 137
    const-string v9, "__dateTaken"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v9, "__dateModified"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 138
    const-string v9, "__Title"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v9, "__absPath"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 139
    const-string v9, "__volumeName"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v9, "__bucketID"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 140
    const-string v9, "__Type"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v9, "__width"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v9, "__height"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 141
    const-string v9, "__orientation"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v9, "__mediaType"

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 142
    const/4 v9, 0x0

    :goto_173
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_181

    const-string v10, "?,"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v9, 0x1

    goto :goto_173

    .line 143
    :cond_181
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    sub-int/2addr v9, v8

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 144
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

    .line 145
    const-string v0, "_id"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    .line 146
    const-string v0, "date_taken"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    .line 147
    const-string v0, "date_modified"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    .line 148
    const-string v0, "_display_name"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v12

    .line 149
    const-string v0, "_data"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v13

    .line 150
    const-string v0, "bucket_id"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v14

    .line 151
    const-string v0, "media_type"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v15

    .line 152
    const-string v0, "width"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    .line 153
    const-string v0, "height"

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    .line 154
    const-string v0, "orientation"

    move-wide/from16 v16, v2

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 155
    :goto_1ee
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_2ff

    .line 156
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/Object;

    .line 157
    const/4 v3, 0x0

    :goto_1fb
    move-object/from16 v18, v6

    sget-object v6, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v6, v6

    if-ge v3, v6, :cond_215

    .line 158
    invoke-interface {v5, v3}, Landroid/database/Cursor;->isNull(I)Z

    move-result v6

    if-eqz v6, :cond_20a

    const/4 v6, 0x0

    goto :goto_20e

    :cond_20a
    invoke-interface {v5, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    :goto_20e
    aput-object v6, v0, v3

    .line 157
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v6, v18

    goto :goto_1fb

    .line 160
    :cond_215
    const-wide/16 v19, 0x0

    if-ltz v9, :cond_21e

    invoke-interface {v5, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v21

    goto :goto_220

    :cond_21e
    move-wide/from16 v21, v19

    .line 161
    :goto_220
    if-ltz v10, :cond_22d

    invoke-interface {v5, v10}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-nez v3, :cond_22d

    invoke-interface {v5, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v23

    goto :goto_22f

    :cond_22d
    move-wide/from16 v23, v19

    .line 162
    :goto_22f
    if-ltz v11, :cond_23c

    invoke-interface {v5, v11}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-nez v3, :cond_23c

    invoke-interface {v5, v11}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v25

    goto :goto_23e

    :cond_23c
    move-wide/from16 v25, v19

    .line 163
    :goto_23e
    sget-object v3, Lcom/mahdi/galleryport/SecMediaProvider;->COLS:[Ljava/lang/String;

    array-length v3, v3

    .line 164
    add-int/lit8 v6, v3, 0x1

    invoke-static/range {v21 .. v22}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v27

    aput-object v27, v0, v3

    .line 165
    add-int/lit8 v3, v6, 0x1

    invoke-static/range {v21 .. v22}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v21

    aput-object v21, v0, v6

    .line 166
    add-int/lit8 v6, v3, 0x1

    cmp-long v21, v23, v19

    if-lez v21, :cond_25c

    invoke-static/range {v23 .. v24}, Lcom/mahdi/galleryport/SecMediaProvider;->yearOf(J)I

    move-result v21

    goto :goto_25e

    :cond_25c
    const/16 v21, 0x0

    :goto_25e
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    aput-object v21, v0, v3

    .line 167
    add-int/lit8 v3, v6, 0x1

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v21

    aput-object v21, v0, v6

    .line 168
    add-int/lit8 v6, v3, 0x1

    invoke-static/range {v25 .. v26}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v21

    aput-object v21, v0, v3

    .line 169
    add-int/lit8 v3, v6, 0x1

    if-ltz v12, :cond_27d

    invoke-interface {v5, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v21

    goto :goto_27f

    :cond_27d
    const/16 v21, 0x0

    :goto_27f
    aput-object v21, v0, v6

    .line 170
    add-int/lit8 v6, v3, 0x1

    if-ltz v13, :cond_28a

    invoke-interface {v5, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v21

    goto :goto_28c

    :cond_28a
    const/16 v21, 0x0

    :goto_28c
    aput-object v21, v0, v3

    .line 171
    add-int/lit8 v3, v6, 0x1

    const-string v21, "external_primary"

    aput-object v21, v0, v6

    .line 172
    add-int/lit8 v6, v3, 0x1

    if-ltz v14, :cond_29c

    invoke-interface {v5, v14}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v19

    :cond_29c
    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v19

    aput-object v19, v0, v3

    .line 173
    add-int/lit8 v3, v6, 0x1

    if-ltz v15, :cond_2ab

    invoke-interface {v5, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    goto :goto_2ad

    :cond_2ab
    const/16 v19, 0x0

    :goto_2ad
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    aput-object v19, v0, v6

    .line 174
    add-int/lit8 v6, v3, 0x1

    if-ltz v4, :cond_2bc

    invoke-interface {v5, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    goto :goto_2be

    :cond_2bc
    const/16 v19, 0x0

    :goto_2be
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    aput-object v19, v0, v3

    .line 175
    add-int/lit8 v3, v6, 0x1

    if-ltz v7, :cond_2cd

    invoke-interface {v5, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    goto :goto_2cf

    :cond_2cd
    const/16 v19, 0x0

    :goto_2cf
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    aput-object v19, v0, v6

    .line 176
    add-int/lit8 v6, v3, 0x1

    if-ltz v2, :cond_2de

    invoke-interface {v5, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    goto :goto_2e0

    :cond_2de
    const/16 v19, 0x0

    :goto_2e0
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    aput-object v19, v0, v3

    .line 177
    if-ltz v15, :cond_2ed

    invoke-interface {v5, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    goto :goto_2ee

    :cond_2ed
    const/4 v3, 0x0

    :goto_2ee
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v6
    :try_end_2f4
    .catchall {:try_start_114 .. :try_end_2f4} :catchall_30d

    .line 178
    :try_start_2f4
    iget-object v3, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v3, v8, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_2f9
    .catch Ljava/lang/Exception; {:try_start_2f4 .. :try_end_2f9} :catch_2fa
    .catchall {:try_start_2f4 .. :try_end_2f9} :catchall_30d

    goto :goto_2fb

    :catch_2fa
    move-exception v0

    .line 179
    :goto_2fb
    move-object/from16 v6, v18

    goto/16 :goto_1ee

    .line 180
    :cond_2ff
    :try_start_2ff
    iget-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_304
    .catchall {:try_start_2ff .. :try_end_304} :catchall_30d

    .line 182
    :try_start_304
    iget-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 183
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    .line 184
    goto :goto_319

    .line 182
    :catchall_30d
    move-exception v0

    iget-object v2, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 183
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    .line 184
    throw v0

    .line 130
    :cond_317
    move-wide/from16 v16, v2

    .line 186
    :goto_319
    move-wide/from16 v2, v16

    iput-wide v2, v1, Lcom/mahdi/galleryport/SecMediaProvider;->dbBuiltAt:J

    .line 187
    iget-object v0, v1, Lcom/mahdi/galleryport/SecMediaProvider;->db:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_31f
    .catchall {:try_start_304 .. :try_end_31f} :catchall_321

    monitor-exit p0

    return-object v0

    .line 85
    :catchall_321
    move-exception v0

    monitor-exit p0

    goto :goto_325

    :goto_324
    throw v0

    :goto_325
    goto :goto_324
.end method

.method private static yearOf(J)I
    .registers 3

    .line 191
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 192
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 193
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    return p0
.end method


# virtual methods
.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 6

    .line 262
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

    .line 263
    const/4 v0, 0x0

    if-nez p1, :cond_15

    return v0

    .line 264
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

    .line 265
    :catch_22
    move-exception p1

    const-string p2, "SecMediaProvider"

    const-string p3, "delete failed"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .registers 2

    .line 250
    const-string p1, "vnd.android.cursor.dir/secmedia"

    return-object p1
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .registers 5

    .line 254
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

    .line 255
    const/4 v0, 0x0

    if-nez p1, :cond_15

    return-object v0

    .line 256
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

    .line 257
    :catch_22
    move-exception p1

    const-string p2, "SecMediaProvider"

    const-string v1, "insert failed"

    invoke-static {p2, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method public onCreate()Z
    .registers 2

    .line 83
    const/4 v0, 0x1

    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 16

    .line 206
    const-string v0, "_id"

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_b

    const-string v1, ""

    goto :goto_f

    :cond_b
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 208
    :goto_f
    const/4 v2, 0x0

    const/4 v3, 0x1

    :try_start_11
    const-string v4, "/raw_sql"

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3a

    .line 209
    nop

    .line 210
    if-eqz p3, :cond_30

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result p5

    if-eqz p5, :cond_27

    goto :goto_30

    .line 211
    :cond_27
    invoke-direct {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->mirror()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p5

    invoke-virtual {p5, p3, p4}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1

    .line 210
    :cond_30
    :goto_30
    new-instance p4, Landroid/database/MatrixCursor;

    new-array p5, v3, [Ljava/lang/String;

    aput-object v0, p5, v2

    invoke-direct {p4, p5}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    return-object p4

    .line 213
    :cond_3a
    invoke-direct {p0, v1}, Lcom/mahdi/galleryport/SecMediaProvider;->mapPath(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    .line 214
    if-eqz v5, :cond_51

    .line 215
    invoke-virtual {p0}, Lcom/mahdi/galleryport/SecMediaProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    move-object v9, p5

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_50
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_50} :catch_62

    return-object p1

    .line 225
    :cond_51
    nop

    .line 226
    new-instance p1, Landroid/database/MatrixCursor;

    if-eqz p2, :cond_5a

    array-length p3, p2

    if-lez p3, :cond_5a

    .line 227
    goto :goto_5e

    :cond_5a
    new-array p2, v3, [Ljava/lang/String;

    aput-object v0, p2, v2

    :goto_5e
    invoke-direct {p1, p2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 226
    return-object p1

    .line 218
    :catch_62
    move-exception p4

    .line 219
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "query failed "

    invoke-virtual {p5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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

    .line 221
    if-eqz p2, :cond_8b

    array-length p1, p2

    if-lez p1, :cond_8b

    .line 222
    goto :goto_8f

    :cond_8b
    new-array p2, v3, [Ljava/lang/String;

    aput-object v0, p2, v2

    .line 223
    :goto_8f
    :try_start_8f
    new-instance p1, Landroid/database/MatrixCursor;

    invoke-direct {p1, p2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V
    :try_end_94
    .catch Ljava/lang/Exception; {:try_start_8f .. :try_end_94} :catch_95

    return-object p1

    .line 224
    :catch_95
    move-exception p1

    new-instance p1, Landroid/database/MatrixCursor;

    new-array p2, v3, [Ljava/lang/String;

    aput-object v0, p2, v2

    invoke-direct {p1, p2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    return-object p1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 7

    .line 270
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

    .line 271
    const/4 v0, 0x0

    if-nez p1, :cond_15

    return v0

    .line 272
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

    .line 273
    :catch_22
    move-exception p1

    const-string p2, "SecMediaProvider"

    const-string p3, "update failed"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method
