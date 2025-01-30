use sqlx::{query_as, FromRow};
use crate::database::DatabasePool;

#[derive(FromRow)]
pub struct Post {
    pub id: i32,
    pub title: String,
    pub content: String,
    pub uri: String,
    pub username: String,
    pub creation_date: String,
    pub modification_date: String,
    pub deleted: bool,
}

pub async fn get_posts(pool: &DatabasePool) -> Result<Vec<Post>, sqlx::Error> {
    match pool {
        DatabasePool::Postgres(pg_pool) => {
            query_as("SELECT * FROM posts ORDER BY creation_date DESC")
                .fetch_all(pg_pool)
                .await
        }
        DatabasePool::Sqlite(sqlite_pool) => {
            query_as("SELECT * FROM posts ORDER BY creation_date DESC")
                .fetch_all(sqlite_pool)
                .await
        }
    }
}
