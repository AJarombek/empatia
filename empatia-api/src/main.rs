use actix_cors::Cors;
use actix_web::{get, middleware, route, web, App, HttpResponse, HttpServer, Responder};
use actix_web::web::Html;
use juniper::http::graphiql::graphiql_source;
use juniper::http::GraphQLRequest;
use crate::routes::entry::entrypoint;
use crate::schemas::schema::{create_schema, Schema};

mod schemas;
mod routes;

#[get("/graphiql")]
async fn graphiql() -> impl Responder {
    Html::new(graphiql_source("/graphql", None))
}

#[route("/graphql", method = "GET", method = "POST")]
async fn graphql(st: web::Data<Schema>, req: web::Json<GraphQLRequest>) -> impl Responder {
    let response = req.execute(&st, &()).await;
    HttpResponse::Ok().content_type("application/json").json(response)
}

#[tokio::main]
async fn main() -> std::io::Result<()> {
    // std::env::set_var("RUST_LOG", "debug");
    env_logger::init_from_env(env_logger::Env::new().default_filter_or("info"));

    let schema = std::sync::Arc::new(create_schema());
    let port = 8080;

    log::info!("starting HTTP server at http://localhost:{}", port);
    log::info!("GraphQL playground: http://localhost:{}/graphiql", port);

    HttpServer::new(move || App::new()
        .app_data(web::Data::from(schema.clone()))
        .service(graphql)
        .service(graphiql)
        .service(entrypoint)
        .wrap(Cors::permissive())
        .wrap(middleware::Logger::default())
    )
        .bind(("0.0.0.0", port))?
        .run()
        .await
}
