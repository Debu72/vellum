import { NextResponse } from 'next/server';

export async function POST(request: Request) {
  try {
    const { adminKey } = await request.json();
    const expected = process.env.ADMIN_SIGNUP_KEY;

    if (!adminKey || adminKey !== expected) {
      return NextResponse.json(
        { ok: false, error: 'Invalid admin key.' },
        { status: 403 }
      );
    }

    return NextResponse.json({ ok: true });
  } catch {
    return NextResponse.json(
      { ok: false, error: 'Invalid request.' },
      { status: 400 }
    );
  }
}
