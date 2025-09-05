import express from 'express';
import cors from 'cors';
import { ENV } from './env';
import { PrismaClient } from '@prisma/client';
import authRoutes from './auth/auth.routes';
import userRoutes from './users/user.routes';
import projectRoutes from './projects/project.routes';

export const prisma = new PrismaClient();
const app = express();

app.use(cors());
app.use(express.json());

app.get('/health', (_req, res) => res.json({ ok: true }));

app.use('/auth', authRoutes);
app.use(userRoutes);
app.use('/projects', projectRoutes);

app.use((err: any, _req: any, res: any, _next: any) => {
  console.error(err);
  res.status(500).json({ error: 'Internal Server Error' });
});

app.listen(ENV.PORT, () => {
  console.log(`API listening on http://localhost:${ENV.PORT}`);
});
