package com.mahdi.galleryport;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.database.sqlite.SQLiteDatabase;
import android.net.Uri;
import android.provider.MediaStore;
import android.os.Bundle;
import android.os.ParcelFileDescriptor;
import android.util.Log;
import java.io.FileNotFoundException;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import java.util.ArrayList;
import java.util.List;

/**
 * Minimal content://secmedia provider for non-Samsung devices.
 * Samsung Gallery queries Samsung's MediaProvider (authority "secmedia")
 * with standard table paths and a raw_sql endpoint. On AOSP that provider
 * does not exist, so we register the authority ourselves:
 *  - standard paths forward to MediaStore (media/images/video/files)
 *  - raw_sql executes the SQL against an in-memory mirror of
 *    MediaStore.Files with Samsung's extra columns defaulted.
 */
public class SecMediaProvider extends ContentProvider {
    private static final String TAG = "SecMediaProvider";
    private SQLiteDatabase db;
    private long dbBuiltAt = 0;

    // MediaStore.Files columns we mirror (all exist on Android 11+)
    private static final String[] COLS = {
        "_id", "_data", "_size", "_display_name", "title", "mime_type",
        "date_added", "date_modified", "date_taken", "media_type",
        "bucket_id", "bucket_display_name", "width", "height", "duration",
        "orientation", "is_pending", "is_trashed", "relative_path",
        "volume_name", "latitude", "longitude", "artist", "album",
        "composer", "genre", "year", "track", "resolution", "description",
        "datetaken", "mini_thumb_magic", "parent", "storage_id",
        "primary_directory", "secondary_directory", "owner_package_name",
        "is_favorite", "is_drm", "generation_added", "generation_modified",
        "xmp", "document_id", "instance_id", "original_document_id",
        "transcode_status", "special_format"
    };
    // Samsung-only columns referenced by Gallery SQL; defaulted.
    private static final String[] SEC_COLS = {
        "group_type INTEGER DEFAULT 0", "group_id INTEGER DEFAULT 0",
        "burst_group_id INTEGER DEFAULT 0", "best_image INTEGER DEFAULT 0",
        "is_hide INTEGER DEFAULT 0", "is_cloud INTEGER DEFAULT 0",
        "cloud_original_size INTEGER DEFAULT 0", "cloud_thumb_path TEXT",
        "sec_media_id INTEGER DEFAULT 0", "sef_file_type INTEGER DEFAULT 0",
        "revitalized_type INTEGER DEFAULT 0", "revitalized_path TEXT",
        "recent_primary INTEGER DEFAULT 0", "ai_cache TEXT",
        "datetime INTEGER DEFAULT 0", "date_touched INTEGER DEFAULT 0",
        "thumb_path TEXT", "cover_path TEXT", "location TEXT",
        "people_id INTEGER DEFAULT 0", "face_id INTEGER DEFAULT 0",
        "story_id INTEGER DEFAULT 0", "highlight_id INTEGER DEFAULT 0",
        "is_screenshot INTEGER DEFAULT 0", "is_recording INTEGER DEFAULT 0",
        "motion_photo INTEGER DEFAULT 0", "hdr INTEGER DEFAULT 0",
        "live_photo INTEGER DEFAULT 0", "super_slow_motion INTEGER DEFAULT 0",
        "slow_motion INTEGER DEFAULT 0", "video_codec TEXT",
        "audio_codec TEXT", "bitrate INTEGER DEFAULT 0",
        "frame_rate INTEGER DEFAULT 0", "capture_fps INTEGER DEFAULT 0",
        "camera_id INTEGER DEFAULT 0", "iso INTEGER DEFAULT 0",
        "exposure_time TEXT", "f_number TEXT", "focal_length TEXT",
        "white_balance INTEGER DEFAULT 0", "flash INTEGER DEFAULT 0",
        "make TEXT", "model TEXT", "software TEXT", "rating INTEGER DEFAULT 0",
        "favorite INTEGER DEFAULT 0", "trash_time INTEGER DEFAULT 0",
        "deleted_time INTEGER DEFAULT 0", "sync_status INTEGER DEFAULT 0",
        "cloud_id TEXT", "server_id TEXT", "hash TEXT", "checksum TEXT",
        "uuid TEXT", "local_id INTEGER DEFAULT 0", "remote_id TEXT",
        "width_org INTEGER DEFAULT 0", "height_org INTEGER DEFAULT 0",
        "orientation_org INTEGER DEFAULT 0", "size_org INTEGER DEFAULT 0",
        "date_created INTEGER DEFAULT 0", "date_downloaded INTEGER DEFAULT 0",
        "download_path TEXT", "source_path TEXT", "source_package TEXT",
        "edit_data TEXT", "filter_data TEXT", "crop_data TEXT",
        "object_id INTEGER DEFAULT 0", "category_id INTEGER DEFAULT 0",
        "scene_id INTEGER DEFAULT 0", "quality_score REAL DEFAULT 0",
        "blur_score REAL DEFAULT 0", "face_count INTEGER DEFAULT 0",
        "pet_count INTEGER DEFAULT 0", "food_score REAL DEFAULT 0",
        "document_score REAL DEFAULT 0", "screenshot_score REAL DEFAULT 0"
    };

    @Override public boolean onCreate() { return true; }

    private synchronized SQLiteDatabase mirror() {
        long now = System.currentTimeMillis();
        if (db != null && now - dbBuiltAt < 15000) return db;
        // do not close old db: cursors handed to the app may still be open
        db = SQLiteDatabase.create(null);
        StringBuilder create = new StringBuilder("CREATE TABLE files (");
        for (String c : COLS) create.append(c).append(" TEXT,");
        for (String c : SEC_COLS) create.append(c).append(",");
        // computed Samsung columns (each name exactly once: a duplicate
        // column makes CREATE TABLE throw, which silently killed every
        // raw_sql query in the 2026-12-30 build)
        create.append("__id INTEGER DEFAULT 0, __absID INTEGER DEFAULT 0, __year INTEGER DEFAULT 0,");
        create.append("__dateTaken INTEGER DEFAULT 0, __dateModified INTEGER DEFAULT 0,");
        create.append("__Title TEXT, __absPath TEXT, __volumeName TEXT,");
        create.append("__bucketID INTEGER DEFAULT 0, __Type INTEGER DEFAULT 0, __deleteType INTEGER DEFAULT 0,");
        create.append("__width INTEGER DEFAULT 0, __height INTEGER DEFAULT 0, __orientation INTEGER DEFAULT 0,");
        create.append("__mediaType INTEGER DEFAULT 0, __storageType INTEGER DEFAULT 0,");
        create.append("__ishide INTEGER DEFAULT 0, __sefFileType INTEGER DEFAULT 0,");
        create.append("__isDrm INTEGER DEFAULT 0, __analyze_info TEXT,");
        create.append("__media_cache TEXT, __albumType INTEGER DEFAULT 0,");
        create.append("__cloudServerId TEXT, __cloudTP TEXT, __cloudOriginalSize INTEGER DEFAULT 0,");
        create.append("__cloudId TEXT, __cloudCachedPath TEXT, __cloudBackupState INTEGER DEFAULT 0,");
        create.append("__cloudRevision INTEGER DEFAULT 0, __cloudServerPath TEXT,");
        create.append("__cloudOriginalBinaryHash TEXT, __cloudOriginalBinarySize INTEGER DEFAULT 0,");
        create.append("__bestImage INTEGER DEFAULT 0, __burstGroupID INTEGER DEFAULT 0,");
        create.append("__GroupMediaID INTEGER DEFAULT 0, __GroupMediaBest INTEGER DEFAULT 0,");
        create.append("__albumID INTEGER DEFAULT 0, __albumName TEXT, __albumLevel INTEGER DEFAULT 0,");
        create.append("__albumDeleted INTEGER DEFAULT 0, __albumShowInfo INTEGER DEFAULT 0,");
        create.append("__parentAlbumId INTEGER DEFAULT 0, __ownerPackage TEXT, __relativePath TEXT,");
        create.append("__dateAdded INTEGER DEFAULT 0, __deleteTime INTEGER DEFAULT 0,");
        create.append("__isFavourite INTEGER DEFAULT 0, __isHdr10Video INTEGER DEFAULT 0,");
        create.append("__motionPhotoViewMode INTEGER DEFAULT 0, __fileDuration INTEGER DEFAULT 0,");
        create.append("__latitude REAL, __longitude REAL, __Address TEXT, __countryCode TEXT,");
        create.append("__size INTEGER DEFAULT 0, __mimeType TEXT, __hash TEXT, __secMediaId INTEGER DEFAULT 0,");
        create.append("__sefFileSubType INTEGER DEFAULT 0,");
        create.append("__volumeValid INTEGER DEFAULT 1, __originPath TEXT, __originTitle TEXT,");
        create.append("__filterData TEXT, __dynamicViewInfo TEXT)");
        db.execSQL(create.toString());
        // auxiliary empty tables referenced by Gallery SQL
        String[] aux = {
            "CREATE TABLE group_contents (sec_media_id INTEGER, group_type INTEGER, group_id INTEGER, best_image INTEGER, bucket_id INTEGER)",
            "CREATE TABLE cloud (sec_media_id INTEGER, _id INTEGER, cloud_id TEXT)",
            "CREATE TABLE highlight (sec_media_id INTEGER, _id INTEGER)",
            "CREATE TABLE story_map (sec_media_id INTEGER, story_id INTEGER)",
            "CREATE TABLE hide_album (bucket_id INTEGER, is_hide INTEGER)",
            "CREATE TABLE location (sec_media_id INTEGER, addr TEXT, latitude REAL, longitude REAL)",
            "CREATE TABLE analyze_info (sec_media_id INTEGER, info TEXT)",
            "CREATE TABLE album (_id INTEGER PRIMARY KEY, __bucketID INTEGER, __absPath TEXT, __Title TEXT, folder_id INTEGER, folder_name TEXT, default_cover_path TEXT, cover_path TEXT, cover_rect TEXT, album_order INTEGER DEFAULT 0, album_count INTEGER DEFAULT 0, __ishide INTEGER DEFAULT 0, __sefFileType INTEGER DEFAULT 0, __isDrm INTEGER DEFAULT 0, __dateModified INTEGER DEFAULT 0, __albumLevel INTEGER DEFAULT 0, __albumType INTEGER DEFAULT 0, __volumeName TEXT, album_sync_status INTEGER DEFAULT 0, essential_album_order INTEGER DEFAULT 0, __albumShowInfo INTEGER DEFAULT 0, __albumDeleted INTEGER DEFAULT 0, __coverSyncRecordId TEXT, __coverSyncData TEXT, __coverSyncDirty INTEGER DEFAULT 0, __restoreTimestamp INTEGER DEFAULT 0)",
            "CREATE TABLE mxalbum (_id INTEGER PRIMARY KEY, __bucketID INTEGER, __absPath TEXT, __Title TEXT, folder_id INTEGER, folder_name TEXT, default_cover_path TEXT, cover_path TEXT, cover_rect TEXT, album_order INTEGER DEFAULT 0, album_count INTEGER DEFAULT 0, __ishide INTEGER DEFAULT 0, __sefFileType INTEGER DEFAULT 0, __isDrm INTEGER DEFAULT 0, __dateModified INTEGER DEFAULT 0, __albumLevel INTEGER DEFAULT 0, __albumType INTEGER DEFAULT 0, __volumeName TEXT, album_sync_status INTEGER DEFAULT 0, essential_album_order INTEGER DEFAULT 0, __albumShowInfo INTEGER DEFAULT 0, __albumDeleted INTEGER DEFAULT 0, __coverSyncRecordId TEXT, __coverSyncData TEXT, __coverSyncDirty INTEGER DEFAULT 0, __restoreTimestamp INTEGER DEFAULT 0)",
            "CREATE TABLE people (sec_media_id INTEGER, people_id INTEGER, name TEXT)",
            "CREATE TABLE relationship (sec_media_id INTEGER, people_id INTEGER, relationship INTEGER)",
            "CREATE TABLE trash (_id INTEGER, __width INTEGER, __height INTEGER)",
            "CREATE TABLE log (_id INTEGER PRIMARY KEY, __category INTEGER, __timestamp TEXT, hash TEXT, volume TEXT, __log TEXT)"
        };
        for (String sql : aux) { try { db.execSQL(sql); } catch (Exception ignored) {} }

        Uri uri = MediaStore.Files.getContentUri("external");
        Cursor c = null;
        try {
            c = getContext().getContentResolver().query(uri, null,
                    "media_type IN (1,3)", null, null);
        } catch (Exception e) {
            Log.e(TAG, "mirror query failed", e);
        }
        if (c != null) {
            db.beginTransaction();
            try {
                StringBuilder ph = new StringBuilder();
                List<String> names = new ArrayList<>();
                for (String col : COLS) names.add(col);
                names.add("__id"); names.add("__absID"); names.add("__year");
                names.add("__dateTaken"); names.add("__dateModified");
                names.add("__Title"); names.add("__absPath");
                names.add("__volumeName"); names.add("__bucketID");
                names.add("__Type"); names.add("__width"); names.add("__height");
                names.add("__orientation"); names.add("__mediaType");
                for (int i = 0; i < names.size(); i++) ph.append("?,");
                ph.setLength(ph.length() - 1);
                String insert = "INSERT INTO files (" + join(names) + ") VALUES (" + ph + ")";
                int idxId = c.getColumnIndex("_id");
                int idxTaken = c.getColumnIndex("date_taken");
                int idxModified = c.getColumnIndex("date_modified");
                int idxName = c.getColumnIndex("_display_name");
                int idxData = c.getColumnIndex("_data");
                int idxBucket = c.getColumnIndex("bucket_id");
                int idxType = c.getColumnIndex("media_type");
                int idxW = c.getColumnIndex("width");
                int idxH = c.getColumnIndex("height");
                int idxO = c.getColumnIndex("orientation");
                while (c.moveToNext()) {
                    Object[] args = new Object[names.size()];
                    for (int i = 0; i < COLS.length; i++) {
                        int ci = c.getColumnIndex(COLS[i]);
                        args[i] = (ci < 0 || c.isNull(ci)) ? null : c.getString(ci);
                    }
                    long id = idxId >= 0 ? c.getLong(idxId) : 0;
                    long taken = idxTaken >= 0 && !c.isNull(idxTaken) ? c.getLong(idxTaken) : 0;
                    long modified = idxModified >= 0 && !c.isNull(idxModified) ? c.getLong(idxModified) : 0;
                    int p = COLS.length;
                    args[p++] = id;                       // __id
                    args[p++] = id;                       // __absID
                    args[p++] = taken > 0 ? yearOf(taken) : 0; // __year
                    args[p++] = taken;                    // __dateTaken
                    args[p++] = modified;                 // __dateModified
                    args[p++] = idxName >= 0 ? c.getString(idxName) : null; // __Title
                    args[p++] = idxData >= 0 ? c.getString(idxData) : null; // __absPath
                    args[p++] = "external_primary";       // __volumeName
                    args[p++] = idxBucket >= 0 ? c.getLong(idxBucket) : 0;  // __bucketID
                    args[p++] = idxType >= 0 ? c.getInt(idxType) : 0;       // __Type
                    args[p++] = idxW >= 0 ? c.getInt(idxW) : 0;
                    args[p++] = idxH >= 0 ? c.getInt(idxH) : 0;
                    args[p++] = idxO >= 0 ? c.getInt(idxO) : 0;
                    args[p++] = idxType >= 0 ? c.getInt(idxType) : 0;       // __mediaType
                    try { db.execSQL(insert, args); } catch (Exception ignored) {}
                }
                // Fill Samsung __ columns from the MediaStore values we
                // already mirrored. Without this they stay NULL and
                // filters like "__deleteType != 2" drop every row
                // (NULL != 2 is NULL, not true).
                try {
                    db.execSQL("UPDATE files SET __deleteType=0, __storageType=0,"
                        + " __relativePath=relative_path,"
                        + " __dateAdded=COALESCE(CAST(date_added AS INTEGER),0),"
                        + " __size=COALESCE(CAST(_size AS INTEGER),0),"
                        + " __mimeType=mime_type,"
                        + " __latitude=CAST(latitude AS REAL),"
                        + " __longitude=CAST(longitude AS REAL),"
                        + " __isFavourite=COALESCE(CAST(is_favorite AS INTEGER),0),"
                        + " __ownerPackage=owner_package_name,"
                        + " __originPath=_data, __originTitle=_display_name,"
                        + " __albumID=COALESCE(CAST(bucket_id AS INTEGER),0),"
                        + " __albumName=bucket_display_name,"
                        + " __fileDuration=COALESCE(CAST(duration AS INTEGER),0)");
                } catch (Exception e) { Log.e(TAG, "fill __ cols failed", e); }
                // Populate album tables grouped by MediaStore bucket so
                // "from mxalbum as F where F.__albumType in (1,2)" returns
                // one row per folder instead of an empty album list.
                String albumCols = "(__bucketID, __absPath, __Title, folder_id,"
                    + " folder_name, default_cover_path, cover_path, album_order,"
                    + " album_count, __ishide, __dateModified, __albumLevel,"
                    + " __albumType, __volumeName)";
                String albumSelect = "SELECT CAST(bucket_id AS INTEGER),"
                    + " '/storage/emulated/0/' || TRIM(COALESCE(relative_path,''),'/'),"
                    + " bucket_display_name, NULL, NULL, MAX(_data), MAX(_data),"
                    + " 0, COUNT(*), 0, MAX(COALESCE(CAST(date_modified AS INTEGER),0)),"
                    + " 0, 1, 'external_primary'"
                    + " FROM files WHERE bucket_id IS NOT NULL"
                    + " GROUP BY bucket_id, bucket_display_name";
                try { db.execSQL("INSERT INTO mxalbum " + albumCols + " " + albumSelect); }
                catch (Exception e) { Log.e(TAG, "mxalbum populate failed", e); }
                try { db.execSQL("INSERT INTO album " + albumCols + " " + albumSelect); }
                catch (Exception e) { Log.e(TAG, "album populate failed", e); }
                db.setTransactionSuccessful();
            } finally {
                db.endTransaction();
                c.close();
            }
        }
        dbBuiltAt = now;
        return db;
    }

    private static int yearOf(long ms) {
        java.util.Calendar cal = java.util.Calendar.getInstance();
        cal.setTimeInMillis(ms);
        return cal.get(java.util.Calendar.YEAR);
    }

    private static String join(List<String> xs) {
        StringBuilder sb = new StringBuilder();
        for (String x : xs) sb.append(x).append(",");
        sb.setLength(sb.length() - 1);
        return sb.toString();
    }

    @Override
    public Cursor query(Uri uri, String[] projection, String selection,
                        String[] selectionArgs, String sortOrder) {
        String path = uri.getPath() == null ? "" : uri.getPath();
        try {
            if (path.startsWith("/raw_sql")) {
                String sql = selection;
                if (sql == null || sql.trim().isEmpty()) return new MatrixCursor(new String[]{"_id"});
                return rawSql(sql, selectionArgs);
            }
            Uri target = mapPath(path);
            if (target != null) {
                return getContext().getContentResolver().query(
                        target, projection, selection, selectionArgs, sortOrder);
            }
        } catch (Exception e) {
            Log.e(TAG, "query failed " + uri + " sel=" + selection, e);
            // Return empty cursor with requested projection instead of crashing.
            return safeCursor(projection);
        }
        // Unknown path: empty cursor. Guarded + deduped, since
        // MatrixCursor throws on duplicate projection names.
        return safeCursor(projection);
    }

    private static Cursor safeCursor(String[] projection) {
        if (projection == null || projection.length == 0) {
            return new MatrixCursor(new String[]{"_id"});
        }
        try {
            java.util.LinkedHashSet<String> seen = new java.util.LinkedHashSet<>();
            for (String col : projection) if (col != null) seen.add(col);
            if (seen.isEmpty()) return new MatrixCursor(new String[]{"_id"});
            return new MatrixCursor(seen.toArray(new String[seen.size()]));
        } catch (Exception ignored) {
            return new MatrixCursor(new String[]{"_id"});
        }
    }


    private static final Pattern NO_COL = Pattern.compile("no such column: ([A-Za-z0-9_$.]+)");
    private static final Pattern NO_TABLE = Pattern.compile("no such table: ([A-Za-z0-9_$]+)");
    private static final String[] TABLES = {"files","group_contents","cloud","highlight",
        "story_map","hide_album","location","analyze_info","album","mxalbum","people",
        "relationship","trash","log"};

    /** Execute raw SQL, forcing cursor fill inside the provider so schema
     *  errors surface here (not in the app) and self-heal missing
     *  columns/tables by adding them and retrying. */
    private synchronized Cursor rawSql(String sql, String[] args) {
        for (int attempt = 0; attempt < 40; attempt++) {
            Cursor c = null;
            try {
                c = mirror().rawQuery(sql, args);
                c.getCount();          // force prepare/fill now
                c.moveToFirst();
                c.moveToPosition(-1);
                return c;
            } catch (Exception e) {
                if (c != null) { try { c.close(); } catch (Exception ignored) {} }
                String msg = String.valueOf(e.getMessage());
                Matcher mc = NO_COL.matcher(msg);
                Matcher mt = NO_TABLE.matcher(msg);
                boolean healed = false;
                if (mc.find()) {
                    String col = mc.group(1);
                    int dot = col.lastIndexOf('.');
                    if (dot >= 0) col = col.substring(dot + 1);
                    for (String t : TABLES) {
                        try { mirror().execSQL("ALTER TABLE " + t + " ADD COLUMN " + col + " TEXT"); healed = true; }
                        catch (Exception ignored) {}
                    }
                } else if (mt.find()) {
                    String t = mt.group(1);
                    try {
                        mirror().execSQL("CREATE TABLE IF NOT EXISTS " + t +
                            " (_id INTEGER, sec_media_id INTEGER, __id INTEGER, __absID INTEGER)");
                        healed = true;
                    } catch (Exception ignored) {}
                }
                if (!healed) {
                    Log.e(TAG, "raw_sql failed: " + msg + " sql=" + sql);
                    return new MatrixCursor(new String[]{"_id"});
                }
            }
        }
        return new MatrixCursor(new String[]{"_id"});
    }

    @Override
    public Bundle call(String method, String arg, Bundle extras) {
        // Samsung provider call() methods: answer empty instead of null/NPE.
        return new Bundle();
    }

    @Override
    public ParcelFileDescriptor openFile(Uri uri, String mode) throws FileNotFoundException {
        Uri target = mapPath(uri.getPath() == null ? "" : uri.getPath());
        if (target == null) throw new FileNotFoundException(String.valueOf(uri));
        return getContext().getContentResolver().openFileDescriptor(target, mode);
    }

    private Uri mapPath(String path) {
        if (path.startsWith("/images/media")) {
            String rest = path.substring("/images/media".length());
            return Uri.parse("content://media/external/images/media" + rest);
        }
        if (path.startsWith("/video/media")) {
            String rest = path.substring("/video/media".length());
            return Uri.parse("content://media/external/video/media" + rest);
        }
        if (path.startsWith("/files")) {
            String rest = path.substring("/files".length());
            return Uri.parse("content://media/external/file" + rest);
        }
        if (path.startsWith("/media")) {
            String rest = path.substring("/media".length());
            return Uri.parse("content://media/external/file" + rest);
        }
        return null;
    }

    @Override public String getType(Uri uri) { return "vnd.android.cursor.dir/secmedia"; }

    @Override
    public Uri insert(Uri uri, ContentValues values) {
        Uri target = mapPath(uri.getPath() == null ? "" : uri.getPath());
        if (target == null) return null;
        try { return getContext().getContentResolver().insert(target, values); }
        catch (Exception e) { Log.e(TAG, "insert failed", e); return null; }
    }

    @Override
    public int delete(Uri uri, String selection, String[] selectionArgs) {
        Uri target = mapPath(uri.getPath() == null ? "" : uri.getPath());
        if (target == null) return 0;
        try { return getContext().getContentResolver().delete(target, selection, selectionArgs); }
        catch (Exception e) { Log.e(TAG, "delete failed", e); return 0; }
    }

    @Override
    public int update(Uri uri, ContentValues values, String selection, String[] selectionArgs) {
        Uri target = mapPath(uri.getPath() == null ? "" : uri.getPath());
        if (target == null) return 0;
        try { return getContext().getContentResolver().update(target, values, selection, selectionArgs); }
        catch (Exception e) { Log.e(TAG, "update failed", e); return 0; }
    }
}
