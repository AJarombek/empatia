use std::time::{SystemTime, UNIX_EPOCH};
use juniper::{graphql_value, EmptyMutation, EmptySubscription, FieldResult, GraphQLObject, RootNode};
use crate::data::post::get_posts;
use crate::data::user::{get_user, get_users};
use crate::schemas::context::Context;
use chrono::{DateTime, Utc};
use base64::{Engine};
use base64::engine::general_purpose::STANDARD;

#[derive(GraphQLObject)]
#[graphql(description = "Ping")]
struct Ping {
    value: i32,
}

#[derive(GraphQLObject)]
struct PageInfo {
    has_next_page: bool,
    end_cursor: Option<String>,
}

#[derive(GraphQLObject)]
struct PostEdge {
    node: Post,
    cursor: String,
}

#[derive(GraphQLObject)]
struct PostConnection {
    edges: Vec<PostEdge>,
    page_info: PageInfo,
}

#[derive(GraphQLObject)]
#[graphql(description = "Post")]
struct Post {
    id: i32,
    title: String,
    content: Option<String>,
    uri: String,
    username: String,
    creation_date: String,
    modification_date: String,
    deleted: bool,
}

impl From<crate::data::post::Post> for Post {
    fn from(db_post: crate::data::post::Post) -> Self {
        Post {
            id: db_post.id,
            title: db_post.title,
            content: db_post.content,
            uri: db_post.uri,
            username: db_post.username,
            creation_date: db_post.creation_date,
            modification_date: db_post.modification_date,
            deleted: db_post.deleted,
        }
    }
}

impl From<&crate::data::post::Post> for Post {
    fn from(db_post: &crate::data::post::Post) -> Self {
        Post {
            id: db_post.id,
            title: db_post.title.clone(),
            content: db_post.content.clone(),
            uri: db_post.uri.clone(),
            username: db_post.username.clone(),
            creation_date: db_post.creation_date.clone(),
            modification_date: db_post.modification_date.clone(),
            deleted: db_post.deleted,
        }
    }
}


#[derive(GraphQLObject)]
#[graphql(description = "User")]
struct User {
    username: String,
    password: String,
    first_name: String,
    last_name: Option<String>,
    location: Option<String>,
    email: String,
    phone: Option<String>,
    avatar_uri: Option<String>,
}

impl From<crate::data::user::User> for User {
    fn from(db_user: crate::data::user::User) -> Self {
        User {
            username: db_user.username,
            password: db_user.password,
            first_name: db_user.first_name,
            last_name: db_user.last_name,
            location: db_user.location,
            email: db_user.email,
            phone: db_user.phone,
            avatar_uri: db_user.avatar_uri,
        }
    }
}

pub struct QueryRoot;

#[juniper::graphql_object(context = Context)]
impl QueryRoot {
    fn api_version() -> &'static str {
        "1.0"
    }

    fn ping() -> FieldResult<Ping> {
        Ok(Ping {
            // Unix timestamp
            value: match SystemTime::now().duration_since(UNIX_EPOCH) {
                Ok(n) => n.as_secs() as i32,
                Err(_) => 0,
            }
        })
    }

    async fn users(context: &Context) -> FieldResult<Vec<User>> {
        match get_users(&context.pool).await {
            Ok(db_users) => Ok(db_users.into_iter().map(User::from).collect()),
            Err(e) => {
                eprintln!("Error fetching users: {:?}", e);
                Err(juniper::FieldError::new(
                    "Failed to fetch users",
                    graphql_value!({ "internal_error": "Database error" })
                ))
            }
        }
    }

    async fn user(context: &Context, username: String) -> FieldResult<Option<User>> {
        match get_user(&context.pool, username).await {
            Ok(Some(db_user)) => Ok(Some(User::from(db_user))),
            Ok(None) => Ok(None),
            Err(e) => {
                eprintln!("Failed to get user: {:?}", e);
                Err(juniper::FieldError::new(
                    "Failed to fetch user",
                    graphql_value!({ "internal_error": "Database error" })
                ))
            },
        }
    }

    async fn posts(&self, context: &Context, username: Option<String>, first: Option<i32>, after: Option<String>) -> FieldResult<PostConnection> {
        let limit = first.unwrap_or(10).min(50) as i64;
        let after_cursor = after.and_then(|c| decode_cursor(&c));

        match get_posts(&context.pool, username.as_deref(), limit + 1, after_cursor).await {
            Ok(posts) => {
                let has_next_page = posts.len() > limit as usize;
                let posts = posts.into_iter().take(limit as usize).collect::<Vec<_>>();

                let edges: Vec<PostEdge> = posts.iter().map(|db_post| {
                    let post = Post::from(db_post);
                    let creation_date = post.creation_date.clone();
                    let id = post.id;
                    PostEdge {
                        node: post,
                        cursor: encode_cursor(creation_date.as_str(), id),
                    }
                }).collect();

                let end_cursor = edges.last().map(|edge| edge.cursor.clone());

                Ok(PostConnection {
                    edges,
                    page_info: PageInfo {
                        has_next_page,
                        end_cursor,
                    },
                })
            },
            Err(e) => {
                eprintln!("Error fetching posts: {:?}", e);
                Err(juniper::FieldError::new(
                    "Failed to fetch posts",
                    graphql_value!({ "internal_error": "Database error" })
                ))
            }
        }
    }
}

fn encode_cursor(date: &str, id: i32) -> String {
    let datetime_with_offset = DateTime::parse_from_rfc3339(date).unwrap();
    let datetime_utc: DateTime<Utc> = datetime_with_offset.with_timezone(&Utc);
    STANDARD.encode(format!("{}:{}", datetime_utc.timestamp_millis(), id))
}

fn decode_cursor(cursor: &str) -> Option<(DateTime<Utc>, i32)> {
    STANDARD.decode(cursor)
        .ok()
        .and_then(|v| String::from_utf8(v).ok())
        .and_then(|s| {
            let parts: Vec<&str> = s.split(':').collect();
            if parts.len() == 2 {
                let timestamp = parts[0].parse::<i64>().ok()?;
                let id = parts[1].parse::<i32>().ok()?;
                Some((DateTime::from_timestamp_millis(timestamp)?, id))
            } else {
                None
            }
        })
}

pub type Schema = RootNode<'static, QueryRoot, EmptyMutation<Context>, EmptySubscription<Context>>;

pub fn create_schema() -> Schema {
    Schema::new(QueryRoot {}, EmptyMutation::new(), EmptySubscription::new())
}
