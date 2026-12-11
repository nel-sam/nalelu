# WorkManager 2.7 (pulled in by play-services-ads) ships Room 2.2.5, whose keep
# rules keep RoomDatabase subclasses but not their constructors. R8 full mode
# then strips WorkDatabase_Impl's constructor and the app crashes at launch.
-keep class * extends androidx.room.RoomDatabase { <init>(); }
