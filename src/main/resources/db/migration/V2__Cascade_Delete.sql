CREATE DATABASE IF NOT EXISTS `Kanban`
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_general_ci;

USE Kanban;


CREATE TABLE IF NOT EXISTS `workspace` (
    `id` uuid NOT NULL,
    `owner_id` uuid NOT NULL,
    `title` varchar(255) NOT NULL,
    `description` text NOT NULL,
    PRIMARY KEY (`id`),
    KEY `workspace_member_FK` (`owner_id`),
    CONSTRAINT `workspace_member_FK` FOREIGN KEY (`owner_id`) REFERENCES `member` (`id`) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS `member` (
    `id` uuid NOT NULL,
    `username` varchar(100) NOT NULL,
    `password` varchar(100) NOT NULL,
    PRIMARY KEY (`id`),
    UNIQUE KEY `username_UNIQUE` (`username`)
);

CREATE TABLE IF NOT EXISTS `workspace_members` (
    `member_id` uuid NOT NULL,
    `workspace_id` uuid NOT NULL,
    UNIQUE KEY `workspace_members_unique` (`member_id`,`workspace_id`),
    KEY `workspace_members_workspace_FK` (`workspace_id`),
    CONSTRAINT `workspace_members_member_FK` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`) ON DELETE CASCADE,
    CONSTRAINT `workspace_members_workspace_FK` FOREIGN KEY (`workspace_id`) REFERENCES `workspace` (`id`) ON DELETE CASCADE
);

CREATE TABLE `board` (
    `id` uuid NOT NULL,
    `workspace_id` uuid NOT NULL,
    `title` varchar(255) NOT NULL,
    `description` text NOT NULL,
    `version` int(11) NOT NULL,
    `created_at` datetime NOT NULL DEFAULT current_timestamp(),
    `updated_at` datetime DEFAULT NULL,
    PRIMARY KEY (`id`),
    KEY `board_workspace_FK` (`workspace_id`),
    CONSTRAINT `board_workspace_FK` FOREIGN KEY (`workspace_id`) REFERENCES `workspace` (`id`) ON DELETE CASCADE
);

CREATE TABLE `column` (
    `id` bigint(20) NOT NULL AUTO_INCREMENT,
    `board_id` uuid NOT NULL,
    `title` varchar(255) NOT NULL,
    `version` int(11) NOT NULL,
    PRIMARY KEY (`id`),
    KEY `column_board_FK` (`board_id`),
    CONSTRAINT `column_board_FK` FOREIGN KEY (`board_id`) REFERENCES `board` (`id`) ON DELETE CASCADE
);

CREATE TABLE `card` (
    `id` bigint(20) NOT NULL AUTO_INCREMENT,
    `column_id` bigint(20) NOT NULL,
    `title` varchar(100) NOT NULL,
    `description` text NOT NULL,
    `priority` enum('LOW','MEDIUM','HIGH') NOT NULL,
    `position` decimal(10,0) NOT NULL,
    `version` int(11) NOT NULL,
    `created_at` datetime NOT NULL DEFAULT current_timestamp(),
    `updated_at` datetime DEFAULT NULL,
    `assigned_member` uuid DEFAULT NULL,
    PRIMARY KEY (`id`),
    KEY `card_column_FK` (`column_id`),
    KEY `card_member_FK` (`assigned_member`),
    CONSTRAINT `card_column_FK` FOREIGN KEY (`column_id`) REFERENCES `column` (`id`) ON DELETE CASCADE,
    CONSTRAINT `card_member_FK` FOREIGN KEY (`assigned_member`) REFERENCES `member` (`id`) ON DELETE SET NULL
);

CREATE TABLE `comment` (
    `id` bigint(20) NOT NULL AUTO_INCREMENT,
    `member_id` uuid DEFAULT NULL,
    `card_id` bigint(20) NOT NULL,
    `comment` text NOT NULL,
    `created_at` datetime NOT NULL DEFAULT current_timestamp(),
    `updated_at` datetime DEFAULT NULL,
    PRIMARY KEY (`id`),
    KEY `comment_card_FK` (`card_id`),
    KEY `comment_member_FK` (`member_id`),
    CONSTRAINT `comment_card_FK` FOREIGN KEY (`card_id`) REFERENCES `card` (`id`) ON DELETE CASCADE,
    CONSTRAINT `comment_member_FK` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`) ON DELETE SET NULL
);