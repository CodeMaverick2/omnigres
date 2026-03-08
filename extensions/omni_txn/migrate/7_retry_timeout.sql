drop procedure retry(stmts text, max_attempts int, repeatable_read boolean,
                     collect_backoff_values boolean, params record, linearize boolean);

create procedure retry(stmts text, max_attempts int default 10, repeatable_read boolean default false,
                       collect_backoff_values boolean default false,
                       params record default null::record, linearize boolean default false,
                       timeout interval default null)
    language c as
'MODULE_PATHNAME';

comment on procedure retry is $$
Retry serializable transaction on statements `stmts`, up to `max_attempts` number of times (10 by
default). `collect_backoff_values` controls if the backoff values used for sleeping will be recorded
for debugging/testing purposes (false in order to increase performance). `timeout` sets a wall-clock
limit on how long retrying continues; when exceeded, raises a serialization failure error. NULL (the
default) means no time limit.
$$;
