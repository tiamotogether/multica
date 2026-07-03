DO $$
BEGIN
    IF to_regclass('public.agent_runtime') IS NULL THEN
        RAISE EXCEPTION 'agent_runtime table is missing; cannot repair runtime conflict index';
    END IF;

    IF NOT EXISTS (
        SELECT 1
        FROM pg_index i
        JOIN pg_class t ON t.oid = i.indrelid
        JOIN pg_namespace n ON n.oid = t.relnamespace
        WHERE n.nspname = 'public'
          AND t.relname = 'agent_runtime'
          AND i.indisunique
          AND i.indpred IS NULL
          AND i.indnkeyatts = 3
          AND pg_get_indexdef(i.indexrelid, 1, true) = 'workspace_id'
          AND pg_get_indexdef(i.indexrelid, 2, true) = 'daemon_id'
          AND pg_get_indexdef(i.indexrelid, 3, true) = 'provider'
    ) THEN
        CREATE UNIQUE INDEX agent_runtime_workspace_daemon_provider_uidx
            ON agent_runtime (workspace_id, daemon_id, provider);
    END IF;
END $$;
