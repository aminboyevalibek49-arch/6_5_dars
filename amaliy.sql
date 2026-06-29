CREATE TABLE "password_resets"(
    "email" VARCHAR(255) NOT NULL,
    "token" VARCHAR(255) NOT NULL,
    "created_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL
);
ALTER TABLE
    "password_resets" ADD PRIMARY KEY("email");
CREATE TABLE "settings"(
    "key" VARCHAR(255) NOT NULL,
    "value" TEXT NOT NULL
);
ALTER TABLE
    "settings" ADD PRIMARY KEY("key");
CREATE TABLE "albums"(
    "id" INTEGER NOT NULL,
    "artist_id" INTEGER NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "cover" VARCHAR(255) NOT NULL,
    "created_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "updated_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL
);
ALTER TABLE
    "albums" ADD PRIMARY KEY("id");
CREATE TABLE "users"(
    "id" INTEGER NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "password" VARCHAR(255) NOT NULL,
    "is_admin" SMALLINT NOT NULL,
    "preferences" TEXT NULL,
    "remember_token" VARCHAR(255) NULL,
    "created_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "updated_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL
);
ALTER TABLE
    "users" ADD PRIMARY KEY("id");
CREATE TABLE "interactions"(
    "id" INTEGER NOT NULL,
    "user_id" INTEGER NOT NULL,
    "song_id" VARCHAR(255) NOT NULL,
    "liked" SMALLINT NOT NULL,
    "play_count" INTEGER NOT NULL,
    "created_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "updated_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL
);
ALTER TABLE
    "interactions" ADD PRIMARY KEY("id");
CREATE TABLE "artists"(
    "id" INTEGER NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "image" VARCHAR(255) NULL,
    "created_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "updated_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL
);
ALTER TABLE
    "artists" ADD PRIMARY KEY("id");
CREATE TABLE "playlist"(
    "id" INTEGER NOT NULL,
    "user_id" INTEGER NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "rules" TEXT NULL,
    "created_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "updated_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL
);
ALTER TABLE
    "playlist" ADD PRIMARY KEY("id");
CREATE TABLE "songs"(
    "id" VARCHAR(255) NOT NULL,
    "album_id" INTEGER NOT NULL,
    "artist_id" INTEGER NULL,
    "title" VARCHAR(255) NOT NULL,
    "length" DOUBLE PRECISION NOT NULL,
    "track" INTEGER NULL,
    "disc" INTEGER NOT NULL,
    "lyrics" TEXT NOT NULL,
    "path" TEXT NOT NULL,
    "mtime" INTEGER NOT NULL,
    "created_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "updated_at" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL
);
ALTER TABLE
    "songs" ADD PRIMARY KEY("id");
CREATE TABLE "playlist_song"(
    "id" INTEGER NOT NULL,
    "playlist_id" INTEGER NOT NULL,
    "song_id" VARCHAR(255) NOT NULL
);
ALTER TABLE
    "playlist_song" ADD PRIMARY KEY("id");
ALTER TABLE
    "interactions" ADD CONSTRAINT "interactions_user_id_foreign" FOREIGN KEY("user_id") REFERENCES "users"("id");
ALTER TABLE
    "playlist" ADD CONSTRAINT "playlist_user_id_foreign" FOREIGN KEY("user_id") REFERENCES "users"("id");
ALTER TABLE
    "songs" ADD CONSTRAINT "songs_id_foreign" FOREIGN KEY("id") REFERENCES "playlist_song"("song_id");
ALTER TABLE
    "playlist_song" ADD CONSTRAINT "playlist_song_playlist_id_foreign" FOREIGN KEY("playlist_id") REFERENCES "playlist"("id");
ALTER TABLE
    "interactions" ADD CONSTRAINT "interactions_song_id_foreign" FOREIGN KEY("song_id") REFERENCES "songs"("id");
ALTER TABLE
    "songs" ADD CONSTRAINT "songs_album_id_foreign" FOREIGN KEY("album_id") REFERENCES "albums"("id");
ALTER TABLE
    "songs" ADD CONSTRAINT "songs_artist_id_foreign" FOREIGN KEY("artist_id") REFERENCES "artists"("name");