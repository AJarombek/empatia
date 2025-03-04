use chrono::{DateTime, Utc};
use sqlx::{query_as, FromRow};
use crate::database::DatabasePool;

#[derive(FromRow)]
pub struct Post {
    pub id: i32,
    pub title: String,
    pub content: Option<String>,
    pub uri: String,
    pub username: String,
    pub creation_date: String,
    pub modification_date: String,
    pub deleted: bool,
}

pub async fn get_posts(
    pool: &DatabasePool,
    username: Option<&str>,
    limit: i64,
    after: Option<(DateTime<Utc>, i32)>,
) -> Result<Vec<Post>, sqlx::Error> {
    let (query, params) = build_query(username, limit, after);

    match pool {
        DatabasePool::Postgres(pg_pool) => {
            let mut query_builder = query_as::<_, Post>(&query);
            for param in params {
                query_builder = query_builder.bind(param);
            }
            query_builder.fetch_all(pg_pool).await
        }
        DatabasePool::Sqlite(sqlite_pool) => {
            let mut query_builder = query_as::<_, Post>(&query);
            for param in params {
                query_builder = query_builder.bind(param);
            }
            query_builder.fetch_all(sqlite_pool).await
        }
    }
}

fn build_query(
    username: Option<&str>,
    limit: i64,
    after: Option<(DateTime<Utc>, i32)>,
) -> (String, Vec<String>) {
    let mut query = String::from(
        "SELECT *
         FROM post
         WHERE 1=1 "
    );
    let mut params = Vec::new();

    if let Some(username) = username {
        query += "AND username = ? ";
        params.push(username.to_string());
    }

    if let Some((date, id)) = after {
        query += "AND (creation_date, id) < (?, ?) ";
        params.push(date.to_rfc3339());
        params.push(id.to_string());
    }

    query += "ORDER BY creation_date DESC, id DESC LIMIT ?";
    params.push(limit.to_string());

    (query, params)
}
