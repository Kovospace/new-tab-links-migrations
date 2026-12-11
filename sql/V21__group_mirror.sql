-- =============================================================================
-- V21 - groups shown on every workspace
--
-- The extension can now show a group on every workspace of a profile. It does
-- so with one copy of the group per workspace - each an ordinary link_group
-- row with its own id, its own position among that workspace's columns, and
-- its own links and subgroups - and keeps the copies' content alike itself.
-- What the account has to hold is which groups are copies of one another:
--
--   link_group.mirror_id  - shared by every copy of one mirrored group; NULL
--                           for a group that is not mirrored. Not a foreign
--                           key: it names a set of rows, not a row, and no
--                           row is that set's owner - deleting any copy
--                           leaves the others mirrored. It has to live on
--                           the row for the reason V19 gives: a pull
--                           replaces a profile wholesale from the snapshot,
--                           and a column the snapshot cannot carry does not
--                           survive the next sync.
--
-- Nullable with no default, which leaves every existing group unmirrored -
-- exactly how every account behaves before this migration. Absent on a pushed
-- upsert also reads as NULL; the extension sends it on every group upsert.
--
-- Purely additive.
-- =============================================================================


ALTER TABLE link_group
    ADD COLUMN mirror_id uuid;

COMMENT ON COLUMN link_group.mirror_id IS
    'Shared by the copies of a group shown on every workspace of its profile; NULL when the group is not mirrored.';
