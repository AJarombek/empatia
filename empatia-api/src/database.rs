use std::env;
use dotenv::from_filename;
use sqlx::{Pool, Postgres, Sqlite};
use sqlx::postgres::PgPoolOptions;
use sqlx::sqlite::SqlitePoolOptions;

#[derive(Clone)]
pub enum DatabasePool {
    Postgres(Pool<Postgres>),
    Sqlite(Pool<Sqlite>),
}

pub async fn initialize_database() -> DatabasePool {
    let env = env::var("EMPATIA_ENV").unwrap_or_else(|_| "local".to_string());
    let env_file = match env.as_str() {
        "production" => ".env.production",
        _ => ".env",
    };
    from_filename(env_file).ok();

    let database_url = env::var("DATABASE_URL").expect("DATABASE_URL must be set");
    let database_type = env::var("DATABASE_TYPE").unwrap_or_else(|_| "sqlite".to_string());

    match database_type.as_str() {
        "postgres" => {
            let pool = PgPoolOptions::new()
                .max_connections(5)
                .connect(&database_url)
                .await
                .expect("Failed to connect to PostgreSQL");
            DatabasePool::Postgres(pool)
        }
        "sqlite" => {
            let pool = SqlitePoolOptions::new()
                .max_connections(5)
                .connect(&database_url)
                .await
                .expect("Failed to connect to SQLite");
            DatabasePool::Sqlite(pool)
        }
        _ => panic!("Unsupported database type: {}", database_type),
    }
}
