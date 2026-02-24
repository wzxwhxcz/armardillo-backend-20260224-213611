SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS=0;

DROP TABLE IF EXISTS `remote_notice`;
CREATE TABLE `remote_notice` (
  `cid` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `msg` text DEFAULT NULL,
  `title_color` int(11) DEFAULT NULL,
  `msg_color` int(11) DEFAULT NULL,
  `confirm_text` varchar(255) DEFAULT NULL,
  `confirm_text_color` int(11) DEFAULT NULL,
  `confirm_action` int(11) DEFAULT NULL,
  `confirm_body` text DEFAULT NULL,
  `cancel_text` varchar(255) DEFAULT NULL,
  `cancel_text_color` int(11) DEFAULT NULL,
  `extra_text` varchar(255) DEFAULT NULL,
  `extra_text_color` int(11) DEFAULT NULL,
  `extra_action` int(11) DEFAULT NULL,
  `extra_body` text DEFAULT NULL,
  `dialog_style` int(11) DEFAULT NULL,
  `background_url` varchar(512) DEFAULT NULL,
  `smart_pop` bit(1) DEFAULT NULL,
  `cancelable` bit(1) DEFAULT NULL,
  `soft_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`cid`),
  KEY `idx_remote_notice_soft_id` (`soft_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `single_card`;
CREATE TABLE `single_card` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `card` varchar(128) DEFAULT NULL,
  `value` tinyint(4) DEFAULT NULL,
  `type` tinyint(4) DEFAULT NULL,
  `mac` varchar(128) DEFAULT NULL,
  `token` varchar(128) DEFAULT NULL,
  `mark` varchar(255) DEFAULT NULL,
  `usr_time` datetime DEFAULT NULL,
  `usr_count` int(11) DEFAULT 0,
  `usable` bit(1) DEFAULT b'1',
  `soft_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_single_card_soft_id` (`soft_id`),
  KEY `idx_single_card_soft_card` (`soft_id`,`card`),
  KEY `idx_single_card_soft_token` (`soft_id`,`token`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `single_trial`;
CREATE TABLE `single_trial` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `soft_id` int(11) DEFAULT NULL,
  `count` int(11) DEFAULT NULL,
  `last_time` datetime DEFAULT NULL,
  `mac` varchar(128) DEFAULT NULL,
  `token` varchar(128) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_single_trial_soft_id` (`soft_id`),
  KEY `idx_single_trial_soft_mac` (`soft_id`,`mac`),
  KEY `idx_single_trial_soft_token` (`soft_id`,`token`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `single_verify`;
CREATE TABLE `single_verify` (
  `cid` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `msg` text DEFAULT NULL,
  `weburl` varchar(512) DEFAULT NULL,
  `background_url` varchar(512) DEFAULT NULL,
  `confirm_text` varchar(255) DEFAULT NULL,
  `cancel_text` varchar(255) DEFAULT NULL,
  `extra_text` varchar(255) DEFAULT NULL,
  `title_text_color` int(11) DEFAULT NULL,
  `msg_text_color` int(11) DEFAULT NULL,
  `confirm_text_color` int(11) DEFAULT NULL,
  `cancel_text_color` int(11) DEFAULT NULL,
  `extra_text_color` int(11) DEFAULT NULL,
  `extra_action` int(11) DEFAULT NULL,
  `try_count` int(11) DEFAULT NULL,
  `try_minutes` int(11) DEFAULT NULL,
  `dialog_style` int(11) DEFAULT NULL,
  `bind_mode` int(11) DEFAULT NULL,
  `soft_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`cid`),
  KEY `idx_single_verify_soft_id` (`soft_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `soft_admob`;
CREATE TABLE `soft_admob` (
  `cid` int(11) NOT NULL AUTO_INCREMENT,
  `handle` int(11) DEFAULT NULL,
  `banner_ids` text DEFAULT NULL,
  `interstitial_ids` text DEFAULT NULL,
  `rewarded_ids` text DEFAULT NULL,
  `open_ids` text DEFAULT NULL,
  `rules` text DEFAULT NULL,
  `soft_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`cid`),
  KEY `idx_soft_admob_soft_id` (`soft_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `soft_custom`;
CREATE TABLE `soft_custom` (
  `cid` int(11) NOT NULL AUTO_INCREMENT,
  `custom_loader_mode` int(11) DEFAULT NULL,
  `custom_loader_path` varchar(512) DEFAULT NULL,
  `custom_invoke_mode` int(11) DEFAULT NULL,
  `custom_invoke_rule` text DEFAULT NULL,
  `soft_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`cid`),
  KEY `idx_soft_custom_soft_id` (`soft_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `soft_update`;
CREATE TABLE `soft_update` (
  `cid` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `msg` text DEFAULT NULL,
  `title_color` int(11) DEFAULT NULL,
  `msg_color` int(11) DEFAULT NULL,
  `confirm_text` varchar(255) DEFAULT NULL,
  `confirm_text_color` int(11) DEFAULT NULL,
  `confirm_action` int(11) DEFAULT NULL,
  `cancel_text` varchar(255) DEFAULT NULL,
  `cancel_text_color` int(11) DEFAULT NULL,
  `extra_text` varchar(255) DEFAULT NULL,
  `extra_text_color` int(11) DEFAULT NULL,
  `extra_action` int(11) DEFAULT NULL,
  `extra_body` text DEFAULT NULL,
  `dialog_style` int(11) DEFAULT NULL,
  `background_url` varchar(512) DEFAULT NULL,
  `cancelable` bit(1) DEFAULT NULL,
  `update_url` varchar(512) DEFAULT NULL,
  `update_ver` int(11) DEFAULT NULL,
  `soft_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`cid`),
  KEY `idx_soft_update_soft_id` (`soft_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `sys_card`;
CREATE TABLE `sys_card` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `card` varchar(128) DEFAULT NULL,
  `count` int(11) DEFAULT NULL,
  `type` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `usr_time` datetime DEFAULT NULL,
  `usable` bit(1) DEFAULT b'1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_sys_card_card` (`card`),
  KEY `idx_sys_card_user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `time` datetime DEFAULT NULL,
  `msg` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_sys_notice_time` (`time`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(64) DEFAULT NULL,
  `password` varchar(128) DEFAULT NULL,
  `email` varchar(128) DEFAULT NULL,
  `token` varchar(128) DEFAULT NULL,
  `openid` varchar(128) DEFAULT NULL,
  `login_count` int(11) DEFAULT 0,
  `expire_time` datetime DEFAULT NULL,
  `reg_time` datetime DEFAULT NULL,
  `value` int(11) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_sys_user_openid` (`openid`),
  KEY `idx_sys_user_token` (`token`),
  KEY `idx_sys_user_username` (`username`),
  KEY `idx_sys_user_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `sys_ver`;
CREATE TABLE `sys_ver` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `version` int(11) DEFAULT NULL,
  `version_name` varchar(64) DEFAULT NULL,
  `version_mode` bit(1) DEFAULT b'0',
  `time` datetime DEFAULT NULL,
  `version_msg` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_sys_ver_version` (`version`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

DROP TABLE IF EXISTS `user_soft`;
CREATE TABLE `user_soft` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `appkey` varchar(128) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `package_name` varchar(255) DEFAULT NULL,
  `version` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `handle` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_soft_appkey` (`appkey`),
  KEY `idx_user_soft_user_id` (`user_id`),
  KEY `idx_user_soft_user_package` (`user_id`,`package_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

SET FOREIGN_KEY_CHECKS=1;
