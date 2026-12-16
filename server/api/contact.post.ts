import { getPool } from '../utils/db'

interface ContactBody {
  name?: string
  email?: string
  phone?: string
  subject?: string
  message?: string
}

const EMAIL_RE = /^[^\s@]+@[^\s@]+\.[^\s@]+$/

export default defineEventHandler(async (event) => {
  const body = await readBody<ContactBody>(event)

  const errors: string[] = []
  const name = body?.name?.trim() ?? ''
  const email = body?.email?.trim() ?? ''
  const message = body?.message?.trim() ?? ''

  if (!name) errors.push('Name is required.')
  if (!EMAIL_RE.test(email)) errors.push('A valid email is required.')
  if (!message) errors.push('Message is required.')
  if (name.length > 100 || email.length > 150) errors.push('Name or email is too long.')

  if (errors.length) {
    throw createError({ statusCode: 400, statusMessage: 'Validation failed', data: { errors } })
  }

  const [result] = await getPool().execute(
    'INSERT INTO contact_messages (name, email, phone, subject, message) VALUES (?, ?, ?, ?, ?)',
    [name, email, body?.phone?.trim() || null, body?.subject?.trim() || null, message]
  )

  return { success: true, id: (result as any).insertId }
})
