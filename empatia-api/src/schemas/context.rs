use crate::database::DatabasePool;

pub struct Context {
    pub pool: DatabasePool,
}

impl juniper::Context for Context {}
