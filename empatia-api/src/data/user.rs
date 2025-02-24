use sqlx::{query_as, FromRow};
use crate::database::DatabasePool;

#[derive(FromRow)]
pub struct User {
    pub username: String,
    pub password: String,
    pub first_name: String,
    pub last_name: Option<String>,
    pub location: Option<String>,
    pub email: String,
    pub phone: Option<String>,
    pub avatar_uri: Option<String>,
}

pub async fn get_users(pool: &DatabasePool) -> Result<Vec<User>, sqlx::Error> {
    match pool {
        DatabasePool::Postgres(pg_pool) => {
            query_as("SELECT * FROM user ORDER BY username DESC")
                .fetch_all(pg_pool)
                .await
        }
        DatabasePool::Sqlite(sqlite_pool) => {
            query_as("SELECT * FROM user ORDER BY username DESC")
                .fetch_all(sqlite_pool)
                .await
        }
    }
}

pub async fn get_user(pool: &DatabasePool, username: String) -> Result<Option<User>, sqlx::Error> {
    match pool {
        DatabasePool::Postgres(pg_pool) => {
            query_as::<_,User>(
                "SELECT username, password, first_name, last_name, location, email, phone, avatar_uri FROM user WHERE username = $1 LIMIT 1"
            )
            .bind(username)
            .fetch_optional(pg_pool)
            .await
        }
        DatabasePool::Sqlite(sqlite_pool) => {
            sqlx::query_as!(
                User,
                "SELECT username, password, first_name, last_name, location, email, phone, avatar_uri FROM user WHERE username = ? LIMIT 1",
                username
            )
            .fetch_optional(sqlite_pool)
            .await
        }
    }
}