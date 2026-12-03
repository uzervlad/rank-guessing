-- Add migration script here
create table requests_new (
  id integer primary key autoincrement not null,
  player_id integer not null,
  session_id integer not null,
  beatmap_id integer,
  client_state text not null,
  online_state text not null,
  user_state text not null,
  ready integer default false not null,
  submitted_at integer not null,
  watched_at integer,
  guessed_rank integer,
  real_rank integer,
  comment text,
  vod_link text,
  additional_notes text,

  foreign key (beatmap_id) references beatmaps(id)
    on update no action
    on delete cascade,
  foreign key (session_id) references sessions(id)
    on update no action
    on delete cascade,

  unique(player_id, session_id)
);

insert into requests_new (
  id, player_id, session_id, beatmap_id, client_state, online_state,
  user_state, ready, submitted_at, watched_at, guessed_rank, real_rank,
  comment, vod_link, additional_notes
)
select
  id, player_id, session_id, beatmap_id, client_state, online_state,
  user_state, ready, submitted_at, watched_at, guessed_rank, real_rank,
  comment, vod_link, additional_notes
from requests;

drop table requests;
alter table requests_new rename to requests;