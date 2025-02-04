use sqlx::{query_as, FromRow};
use crate::database::DatabasePool;

#[derive(FromRow)]
pub struct User {
    pub username: String,
    pub password: String,
    pub first_name: String,
    pub last_name: String,
    pub email: String,
    pub phone: String,
    pub avatar_uri: String,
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