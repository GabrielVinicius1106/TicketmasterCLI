import { number } from "@inquirer/prompts"
import { theme } from "./theme.js"

export async function read_int(message: string | void){

    const n = await number({
        message: message ? theme.input(message) : ''
    })

    if(!n) return 0

    return n
}
