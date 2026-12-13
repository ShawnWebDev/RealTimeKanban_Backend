
# simplifying schema, some things not needed... some needed cascade

ALTER TABLE `board`
    DROP COLUMN `version`,
    DROP COLUMN `created_at`,
    DROP COLUMN `updated_at`;

ALTER TABLE `column`
    DROP COLUMN `version`,
    DROP FOREIGN KEY `column_board_FK`;

ALTER TABLE `column`
    ADD CONSTRAINT `column_board_FK`
        FOREIGN KEY (`board_id`) REFERENCES `board`(`id`) ON DELETE CASCADE;

ALTER TABLE `card`
    DROP FOREIGN KEY IF EXISTS `card_member_FK`;

ALTER TABLE `card`
    RENAME COLUMN `assigned_member` TO `assigned_member_id`;

ALTER TABLE `card`
    ADD CONSTRAINT `card_member_FK`
        FOREIGN KEY (`assigned_member_id`) REFERENCES `member`(`id`) ON DELETE SET NULL;
