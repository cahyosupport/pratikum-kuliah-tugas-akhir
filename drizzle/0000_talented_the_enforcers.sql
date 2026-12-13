CREATE TABLE `tasks` (
	`id` text PRIMARY KEY NOT NULL,
	`title` text NOT NULL,
	`course` text NOT NULL,
	`description` text,
	`status` text DEFAULT 'todo' NOT NULL,
	`due_at` integer,
	`created_at` integer DEFAULT (unixepoch() * 1000) NOT NULL
);
