use std::time::{SystemTime, UNIX_EPOCH};
use juniper::{EmptyMutation, EmptySubscription, FieldResult, GraphQLObject, RootNode};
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

#[derive(GraphQLObject)]
#[graphql(description = "User")]
struct User {
    username: String,
    password: String,
    first_name: String,
    last_name: String,
    email: String,
    phone: String,
    avatar_uri: String,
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
}

pub type Schema = RootNode<'static, QueryRoot, EmptyMutation<Context>, EmptySubscription<Context>>;

pub fn create_schema() -> Schema {
    Schema::new(QueryRoot {}, EmptyMutation::new(), EmptySubscription::new())
}
