use actix_web::get;

#[get("/")]
pub async fn entrypoint() -> String {
    "Empatia API".to_string()
}