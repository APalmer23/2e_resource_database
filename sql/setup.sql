drop table if exists saved_resources cascade;
drop table if exists resource_tags cascade;
drop table if exists resource_views cascade;
drop table if exists feedback cascade;
drop table if exists resources cascade;
drop table if exists tags cascade;
drop table if exists categories cascade;
drop table if exists users cascade;

create table users (
	id integer generated always as identity primary key,
	name varchar(100) not null,
	email varchar(255) not null unique check ( email ~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'),
	user_role varchar(8) not null check (lower(user_role) in ('student','parent','educator','admin')),
	district varchar(64),
	date_joined timestamp not null default now());
create table categories (
        id integer generated always as identity primary key,
        name varchar(100) not null unique);
create table tags (
        id integer generated always as identity primary key,
        name varchar(50) not null unique);
create table resources (
	id integer generated always as identity primary key,
	title varchar(60) not null,
	description text not null,
	link varchar(512) not null check (link ~* '^https?:\x2f\x2f[a-z0-9-]+(\.[a-z0-9-]+)+([/<].*)?$'),
	category_id integer not null references categories(id),
	submitted_by integer not null references users(id),
	district varchar(64),
	status varchar(8) not null default 'pending' check (status in ('pending','approved', 'rejected')),
	date_added timestamp not null default now(),
	views integer not null default 0);
create table feedback (
	id integer generated always as identity primary key,
	user_id integer not null references users(id),
	resource_id integer not null references resources(id),
	feedback text not null,
	date_submitted timestamp not null default now(),
	status boolean);
create table resource_views (
	id integer generated always as identity primary key,
	resource_id integer not null references resources(id),
	date_viewed timestamp not null default now(),
	user_role varchar(10) not null check (lower(user_role) in ('student','parent','educator','admin','anonymous')));
create table resource_tags (
	resource_id integer not null references resources(id),
	tag_id integer not null references tags(id),
	primary key (resource_id, tag_id));
create table saved_resources (
	save_id integer generated always as identity primary key,
	user_id integer not null references users(id),
	resource_id integer not null references resources(id),
	date_saved timestamp not null default now());
