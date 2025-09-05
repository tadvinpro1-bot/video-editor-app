import { Request, Response } from 'express';
import * as S from './auth.service';

export async function postSignup(req: Request, res: Response) {
  try {
    const { name, email, password } = req.body;
    if (!name || !email || !password) return res.status(400).json({ error: 'Missing fields' });
    const result = await S.signup(name, email, password);
    res.json(result);
  } catch (e: any) {
    res.status(400).json({ error: e.message });
  }
}

export async function postLogin(req: Request, res: Response) {
  try {
    const { email, password } = req.body;
    if (!email || !password) return res.status(400).json({ error: 'Missing fields' });
    const result = await S.login(email, password);
    res.json(result);
  } catch (e: any) {
    res.status(400).json({ error: e.message });
  }
}
