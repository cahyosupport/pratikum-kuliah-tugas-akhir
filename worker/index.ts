import { Hono } from 'hono'

type Env = { Bindings: Cloudflare.Env }

const app = new Hono<Env>().basePath('/api')

app.get('/health', (c) => {
  return c.json({ ok: true })
})

export default app
