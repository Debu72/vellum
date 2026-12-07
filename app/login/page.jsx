// app/login/page.jsx
'use client';

import { useEffect, useState } from 'react';
import { useRouter } from 'next/navigation';
import { useAuth } from '@/lib/auth';

export default function LoginPage() {
  const { user, ready, signIn } = useAuth();
  const router = useRouter();

  const [mode, setMode] = useState('signin'); // 'signin' | 'signup'
  const [role, setRole] = useState('student');
  const [name, setName] = useState('');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');

  useEffect(() => {
    if (ready && user) router.replace('/exams');
  }, [ready, user, router]);

  const submit = (e) => {
    e.preventDefault();
    if (!email) return;
    signIn({ email, name, role: mode === 'signup' ? role : undefined });
    router.push('/exams');
  };

  return (
    <div className="auth">
      <aside className="auth-left">
        <div className="auth-left-top">
          <div className="brand brand-invert">
            <span className="brand-mark" />
            Vellum
          </div>
        </div>

        <div className="auth-left-mid">
          <p className="eyebrow eyebrow-invert">Examination archive · 2022—2024</p>
          <h1 className="display auth-display">
            Sit the paper.
            <br />
            Keep the record.
          </h1>
          <p className="auth-lede">
            A quiet place to practise the real thing — sectioned timers, an
            honest navigator, and a record of every attempt you have ever made.
          </p>
        </div>

        <div className="auth-left-bottom">
          <div className="auth-stat">
            <span className="auth-stat-v">1,240</span>
            <span className="auth-stat-k">Questions</span>
          </div>
          <div className="auth-stat">
            <span className="auth-stat-v">38</span>
            <span className="auth-stat-k">Papers</span>
          </div>
          <div className="auth-stat">
            <span className="auth-stat-v">04</span>
            <span className="auth-stat-k">Examinations</span>
          </div>
        </div>
      </aside>

      <main className="auth-right">
        <form className="auth-form" onSubmit={submit}>
          <div className="auth-form-head">
            <p className="eyebrow">{mode === 'signin' ? 'Welcome back' : 'Get started'}</p>
            <h2 className="display-3">
              {mode === 'signin' ? 'Sign in' : 'Create an account'}
            </h2>
          </div>

          <div className="seg seg-full">
            <button
              type="button"
              className={mode === 'signin' ? 'on' : ''}
              onClick={() => setMode('signin')}
            >
              Sign in
            </button>
            <button
              type="button"
              className={mode === 'signup' ? 'on' : ''}
              onClick={() => setMode('signup')}
            >
              Sign up
            </button>
          </div>

          {mode === 'signup' && (
            <div className="field">
              <label htmlFor="name">Full name</label>
              <input
                id="name"
                className="input"
                value={name}
                onChange={(e) => setName(e.target.value)}
                placeholder="Aarav Mehta"
                autoComplete="name"
              />
            </div>
          )}

          <div className="field">
            <label htmlFor="email">Email</label>
            <input
              id="email"
              className="input"
              type="email"
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              placeholder="you@vellum.app"
              autoComplete="email"
              required
            />
          </div>

          <div className="field">
            <label htmlFor="password">Password</label>
            <input
              id="password"
              className="input"
              type="password"
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              placeholder="••••••••"
              autoComplete={mode === 'signin' ? 'current-password' : 'new-password'}
            />
          </div>

          {mode === 'signup' && (
            <div className="field">
              <label>Account type</label>
              <div className="role-grid">
                <button
                  type="button"
                  className={`role-opt ${role === 'student' ? 'on' : ''}`}
                  onClick={() => setRole('student')}
                >
                  <span className="role-title">Student</span>
                  <span className="role-sub">Attempt papers, track progress</span>
                </button>
                <button
                  type="button"
                  className={`role-opt ${role === 'admin' ? 'on' : ''}`}
                  onClick={() => setRole('admin')}
                >
                  <span className="role-title">Administrator</span>
                  <span className="role-sub">Author papers, set timers</span>
                </button>
              </div>
            </div>
          )}

          <button type="submit" className="btn btn-primary btn-block">
            {mode === 'signin' ? 'Sign in' : 'Create account'} →
          </button>

          <p className="auth-hint">
            Demo: any email works. Use an address containing <code>admin</code>{' '}
            to sign in as an administrator.
          </p>
        </form>
      </main>
    </div>
  );
}