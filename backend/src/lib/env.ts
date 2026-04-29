const DEV_JWT_SECRET = 'dev-only-secret-do-not-use-in-production'
const DEV_DATABASE_URL = 'postgresql://postgres:postgres@localhost:5432/teaching_plan_system'

export function validateEnv(): void {
  const isProduction = process.env.NODE_ENV === 'production'

  // Validate JWT_SECRET
  const jwtSecret = process.env.JWT_SECRET
  if (!jwtSecret) {
    if (isProduction) {
      console.error('Missing required env: JWT_SECRET')
      process.exit(1)
    } else {
      console.warn('JWT_SECRET is not set. Using development secret (DO NOT USE IN PRODUCTION)')
    }
  } else if (jwtSecret.length < 32) {
    if (isProduction) {
      console.error('JWT_SECRET must be at least 32 characters long')
      process.exit(1)
    } else {
      console.warn('JWT_SECRET is less than 32 characters. This is insecure for production.')
    }
  }

  // Validate DATABASE_URL
  const databaseUrl = process.env.DATABASE_URL
  if (!databaseUrl) {
    if (isProduction) {
      console.error('Missing required env: DATABASE_URL')
      process.exit(1)
    } else {
      console.warn('DATABASE_URL is not set. Using development database connection')
    }
  }
}

export function getJwtSecret(): string {
  const jwtSecret = process.env.JWT_SECRET
  if (jwtSecret) {
    return jwtSecret
  }

  return DEV_JWT_SECRET
}

export function getDatabaseUrl(): string {
  const databaseUrl = process.env.DATABASE_URL
  if (databaseUrl) {
    return databaseUrl
  }

  return DEV_DATABASE_URL
}
