use std::time::{SystemTime, UNIX_EPOCH};
use juniper::{graphql_value, EmptyMutation, EmptySubscription, FieldResult, GraphQLObject, RootNode};
use crate::data::post::get_posts;
use crate::data::user::{get_user, get_users};
use crate::schemas::context::Context;

#[derive(GraphQLObject)]
#[graphql(description = "Ping")]
struct Ping {
    value: i32,
}

#[derive(GraphQLObject)]
#[graphql(description = "Post")]
struct Post {
    id: i32,
    title: String,
    content: String,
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

    async fn posts(context: &Context) -> FieldResult<Vec<Post>> {
        match get_posts(&context.pool).await {
            Ok(db_posts) => Ok(db_posts.into_iter().map(Post::from).collect()),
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

pub type Schema = RootNode<'static, QueryRoot, EmptyMutation<Context>, EmptySubscription<Context>>;

pub fn create_schema() -> Schema {
    Schema::new(QueryRoot {}, EmptyMutation::new(), EmptySubscription::new())
}
