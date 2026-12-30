import { handle } from '@hono/node-server/vercel'
import app from '../../build/api-app.js'

export default handle(app)
