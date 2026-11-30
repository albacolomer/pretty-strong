-- An index on every foreign key that had none (Supabase's performance
-- advisor, "unindexed foreign keys"). When the row a key points to changes
-- or goes (a routine, an exercise, an event, an account), Postgres looks up
-- every row pointing at it; without an index that reads the whole table.
-- Small today, but it grows with every workout and every friend. Only adds
-- indexes: the app, old or new, works the same.

create index schedule_additions_routine_id_idx on public.schedule_additions (routine_id);
create index schedule_overrides_routine_id_idx on public.schedule_overrides (routine_id);
create index schedule_sport_drops_weekly_sport_id_idx on public.schedule_sport_drops (weekly_sport_id);
create index scheduled_pushes_user_id_idx on public.scheduled_pushes (user_id);
create index session_exercises_routine_exercise_id_idx on public.session_exercises (routine_exercise_id);
create index session_exercises_swapped_from_id_idx on public.session_exercises (swapped_from_id);
create index user_exercise_settings_exercise_id_idx on public.user_exercise_settings (exercise_id);
create index workout_sessions_planned_addition_id_idx on public.workout_sessions (planned_addition_id);
create index workout_sessions_planned_event_id_idx on public.workout_sessions (planned_event_id);
create index workout_sessions_planned_routine_id_idx on public.workout_sessions (planned_routine_id);
create index workout_sessions_planned_sport_id_idx on public.workout_sessions (planned_sport_id);
create index workout_sessions_routine_id_idx on public.workout_sessions (routine_id);
