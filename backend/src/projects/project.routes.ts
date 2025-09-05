import { Router } from 'express';
import { requireAuth, AuthedRequest } from '../middleware/auth';
import { prisma } from '../server';

const r = Router();

r.get('/', requireAuth, async (req: AuthedRequest, res) => {
  const projects = await prisma.project.findMany({ where: { ownerId: req.userId }, orderBy: { createdAt: 'desc' } });
  res.json({ projects });
});

r.post('/', requireAuth, async (req: AuthedRequest, res) => {
  const { title } = req.body;
  if (!title) return res.status(400).json({ error: 'Missing title' });
  const project = await prisma.project.create({ data: { title, ownerId: req.userId! } });
  res.json({ project });
});

export default r;
