import { getPool } from '../utils/db'

export default defineEventHandler(async () => {
  const [rows] = await getPool().query(
    'SELECT id, title, description, icon FROM services WHERE is_active = 1 ORDER BY sort_order, id'
  )
  return rows
})
