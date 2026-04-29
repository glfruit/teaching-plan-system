import { expect, test } from 'bun:test';
import { Elysia } from 'elysia';
import { authRoutes } from '../src/routes/auth';
import { describeWithDatabase } from '../src/test-utils/withDatabase';
import { prisma } from '../src/lib/prisma';

describeWithDatabase('Auth Registration Security', () => {
  // Clean up before each test to ensure isolation
  test('role=ADMIN is forced to TEACHER', async () => {
    await prisma.user.deleteMany({
      where: { username: 'sec-test-admin' }
    });
    const app = new Elysia().use(authRoutes);
    const response = await app.handle(new Request('http://localhost/auth/register', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        username: 'sec-test-admin',
        email: 'sec-test-admin@example.com',
        password: 'password123',
        role: 'ADMIN'
      })
    }));
    expect(response.status).toBe(200);
    const json = await response.json() as { success: boolean; data: { user: { role: string } } };
    expect(json.success).toBe(true);
    expect(json.data.user.role).toBe('TEACHER');
  });

  test('no role defaults to TEACHER', async () => {
    await prisma.user.deleteMany({
      where: { username: 'sec-test-none' }
    });
    const app = new Elysia().use(authRoutes);
    const response = await app.handle(new Request('http://localhost/auth/register', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        username: 'sec-test-none',
        email: 'sec-test-none@example.com',
        password: 'password123'
      })
    }));
    expect(response.status).toBe(200);
    const json = await response.json() as { success: boolean; data: { user: { role: string } } };
    expect(json.success).toBe(true);
    expect(json.data.user.role).toBe('TEACHER');
  });

  test('role=TEACHER remains TEACHER', async () => {
    await prisma.user.deleteMany({
      where: { username: 'sec-test-teacher' }
    });
    const app = new Elysia().use(authRoutes);
    const response = await app.handle(new Request('http://localhost/auth/register', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        username: 'sec-test-teacher',
        email: 'sec-test-teacher@example.com',
        password: 'password123',
        role: 'TEACHER'
      })
    }));
    expect(response.status).toBe(200);
    const json = await response.json() as { success: boolean; data: { user: { role: string } } };
    expect(json.success).toBe(true);
    expect(json.data.user.role).toBe('TEACHER');
  });
});
