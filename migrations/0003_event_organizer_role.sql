-- The EVENT_ORGANIZER role (src/access.rs). It belongs to no faculty.
-- The new permissions (EVENT_CREATE_MODIFY, EVENT_CREATE_MODIFY_ANY, CANTEEN_MENU_CREATE_MODIFY,
-- LOST_ITEM_CREATE_MODIFY_ANY, bits 11 to 14) need no schema change: no existing role gets them
-- by default, so the masks already stored stay as they are.
ALTER TABLE users DROP CONSTRAINT users_role_check;
ALTER TABLE users ADD CONSTRAINT users_role_check
    CHECK (role IN ('STUDENT', 'TEACHER', 'DEAN', 'INSPECTOR', 'ADMIN', 'EVENT_ORGANIZER'));
