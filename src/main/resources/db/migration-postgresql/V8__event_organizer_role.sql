-- The PostgreSQL copy of db/migration/V8__event_organizer_role.sql.
-- The EVENT_ORGANIZER role (bg.tusofia.unicloud.portal.user.domain.Role). users.role is limited
-- by chk_users_role, so the constraint is replaced with one that allows the new role.
-- The new permissions (EVENT_CREATE_MODIFY, EVENT_CREATE_MODIFY_ANY, CANTEEN_MENU_CREATE_MODIFY,
-- LOST_ITEM_CREATE_MODIFY_ANY, bits 11 to 14) need no schema change: no existing role gets them
-- by default, so the masks already stored stay as they are.
ALTER TABLE users DROP CONSTRAINT chk_users_role;
ALTER TABLE users
    ADD CONSTRAINT chk_users_role CHECK (role IN ('STUDENT', 'TEACHER', 'DEAN', 'INSPECTOR', 'ADMIN', 'EVENT_ORGANIZER'));
