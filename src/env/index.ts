import {} from "dotenv/config"
import { z } from "zod"

const envBodySchema = z.object({
    DATABASE_URL: z.string()
})

const _env = envBodySchema.safeParse(process.env)

if(!_env.success) throw new Error("Invalid Environment Variables.")

const env = _env.data

export { env }