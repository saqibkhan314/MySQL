create database school_db; -- it creates a new database with name school_db where all other tables like student, teachers, staff, subject etc can be stored

create database dummy;

show databases;
/* Now we have created the database but now we have 
to select the particular database so that under create table under that
for that we have ----->>>>> use databaseName
*/

use school_db;

/* To confirm which database is being selcted we can use ====>> select database()
select --> to select something 
database() --> means current db selected
*/

select database();

/* to delete the database we can use ==>>> drop database database_name */

drop database dummy;
