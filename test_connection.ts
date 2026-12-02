import { sql } from "./src/db.js";

const res = await sql`SELECT * FROM artistas;`

console.log(res);