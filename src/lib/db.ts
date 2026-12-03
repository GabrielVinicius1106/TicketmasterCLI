import postgres from "postgres";
import { env } from "../env/index.js";

const { DATABASE_URL } = env

const sql = postgres(DATABASE_URL, {
    idle_timeout: 20,
    max_lifetime: 30
})

export { sql }