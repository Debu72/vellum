// app/login/page.jsx
'use client';

import { useEffect, useState } from 'react';
import { useRouter } from 'next/navigation';
import { useAuth } from '@/lib/auth';
import { fetchArchiveStats } from '@/lib/data';
import { ThemeToggle } from '@/lib/theme';

export default function LoginPage() {
  const { user, ready, signIn, signUp } = useAuth();
  const router = useRouter();

  const [mode, setMode] = useState('signin'); // 'signin' | 'signup'
  const [role, setRole] = useState('student');
  const [name, setName] = useState('');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [adminKey, setAdminKey] = useState('');
  const [showPassword, setShowPassword] = useState(false);
  const [showAdminKey, setShowAdminKey] = useState(false);
  const [error, setError] = useState('');
  const [notice, setNotice] = useState('');
  const [submitting, setSubmitting] = useState(false);
  const [stats, setStats] = useState({
    examsCount: null,
    papersCount: null,
    questionsCount: null,
  });

  useEffect(() => {
    if (ready && user) router.replace('/exams');
  }, [ready, user, router]);

  useEffect(() => {
    let active = true;
    fetchArchiveStats().then((res) => {
      if (!active) return;
      setStats({
        examsCount: res.examsCount,
        papersCount: res.papersCount,
        questionsCount: res.questionsCount,
      });
    });
    return () => {
      active = false;
    };
  }, []);

  const submit = async (e) => {
    e.preventDefault();
    if (!email || !password) return;
    setError('');
    setNotice('');
    setSubmitting(true);

    try {
      if (mode === 'signup' && role === 'admin') {
        const check = await fetch('/api/verify-admin', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({ adminKey }),
        });
        if (!check.ok) {
          const data = await check.json().catch(() => ({}));
          setError(data.error || 'Invalid admin key.');
          return;
        }
      }

      const res =
        mode === 'signup'
          ? await signUp({ email, password, name, role })
          : await signIn({ email, password });

      if (res?.error) {
        setError(res.error);
      } else if (res?.needsConfirmation) {
        setNotice('Account created. Check your email to confirm before signing in.');
      } else {
        router.push('/exams');
      }
    } finally {
      setSubmitting(false);
    }
  };

  const fmtStat = (v) => (v === null ? '—' : v.toLocaleString());

  return (
    <div className="auth">
      <aside className="auth-left">
        <div className="auth-left-top">
          <div className="brand brand-invert">
            <img src="/logo.jpg" alt="Vellum" className="brand-logo" />
            Vellum
          </div>
        </div>

        <div className="auth-left-mid">
          <p className="eyebrow eyebrow-invert">Examination archive</p>
          <h1 className="display auth-display">
            Sit the paper.
            <br />
            Keep the record.
          </h1>
          <p className="auth-lede">
            A quiet place to practise the real thing — sectioned timers, an
            honest navigator, and a record of every attempt you have ever made.
          </p>

          <div className="auth-showcase" aria-hidden="true">
            <div className="auth-card auth-card-1">
              <div className="auth-card-head">
                <span className="auth-dot auth-dot-cobalt" />
                <span className="mono">Synced Timers</span>
                <span className="mono auth-card-tag">15:00 · 60:00</span>
              </div>
              <div className="auth-bars">
                <span className="auth-bar-track"><i className="auth-bar-fill fill-cobalt" /></span>
                <span className="auth-bar-track"><i className="auth-bar-fill fill-amber" /></span>
              </div>
            </div>

            <div className="auth-card auth-card-2">
              <div className="auth-card-head">
                <span className="auth-dot auth-dot-plum" />
                <span className="mono">MSQ &amp; Partial Scoring</span>
                <span className="mono auth-card-tag">+2.0</span>
              </div>
              <div className="auth-chips-row">
                <span className="auth-mini-opt on">A ✓</span>
                <span className="auth-mini-opt">B</span>
                <span className="auth-mini-opt on">C ✓</span>
                <span className="auth-mini-opt">D</span>
              </div>
            </div>

            <div className="auth-card auth-card-3">
              <div className="auth-card-head">
                <span className="auth-dot auth-dot-ok" />
                <span className="mono">Sectional Review</span>
                <span className="mono auth-card-tag">✓ 84%</span>
              </div>
              <div className="auth-spark">
                <span className="sp sp-1" />
                <span className="sp sp-2" />
                <span className="sp sp-3" />
                <span className="sp sp-4" />
              </div>
            </div>
          </div>
        </div>

        <div className="auth-left-bottom">
          <div className="auth-stat">
            <span className="auth-stat-v">{fmtStat(stats.questionsCount)}</span>
            <span className="auth-stat-k">Questions</span>
          </div>
          <div className="auth-stat">
            <span className="auth-stat-v">{fmtStat(stats.papersCount)}</span>
            <span className="auth-stat-k">Papers</span>
          </div>
          <div className="auth-stat">
            <span className="auth-stat-v">
              {stats.examsCount === null ? '—' : String(stats.examsCount).padStart(2, '0')}
            </span>
            <span className="auth-stat-k">Examinations</span>
          </div>
        </div>
      </aside>

      <main className="auth-right">
        <div className="auth-theme-wrap">
          <ThemeToggle />
        </div>
        <form className="auth-form" onSubmit={submit}>
          <div className="auth-mobile-welcome" aria-hidden="true">
            <img src="/logo.jpg" alt="" className="brand-logo brand-logo-sm" />
            <span className="mono">Timed mocks · MSQ · Sectional analytics</span>
          </div>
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
                placeholder="Your full name"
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
              suppressHydrationWarning
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              placeholder="name@example.com"
              autoComplete="email"
              required
            />
          </div>

          <div className="field">
            <label htmlFor="password">Password</label>
            <div className="password-wrap">
              <input
                id="password"
                className="input password-input"
                type={showPassword ? 'text' : 'password'}
                suppressHydrationWarning
                value={password}
                onChange={(e) => setPassword(e.target.value)}
                placeholder="••••••••"
                autoComplete={mode === 'signin' ? 'current-password' : 'new-password'}
                required
                minLength={6}
              />
              <button
                type="button"
                className="password-eye"
                onClick={() => setShowPassword((v) => !v)}
                aria-label={showPassword ? 'Hide password' : 'Show password'}
                title={showPassword ? 'Hide password' : 'Show password'}
              >
                {showPassword ? (
                  <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.9" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true">
                    <path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24" />
                    <line x1="1" y1="1" x2="23" y2="23" />
                  </svg>
                ) : (
                  <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.9" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true">
                    <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" />
                    <circle cx="12" cy="12" r="3" />
                  </svg>
                )}
              </button>
            </div>
          </div>

          {mode === 'signup' && role === 'admin' && (
            <div className="field">
              <label htmlFor="admin-key">Admin key</label>
              <div className="password-wrap">
                <input
                  id="admin-key"
                  className="input password-input"
                  type={showAdminKey ? 'text' : 'password'}
                  value={adminKey}
                  onChange={(e) => setAdminKey(e.target.value)}
                  placeholder="Enter admin key"
                  autoComplete="off"
                  required
                />
                <button
                  type="button"
                  className="password-eye"
                  onClick={() => setShowAdminKey((v) => !v)}
                  aria-label={showAdminKey ? 'Hide admin key' : 'Show admin key'}
                  title={showAdminKey ? 'Hide admin key' : 'Show admin key'}
                >
                  {showAdminKey ? (
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.9" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true">
                      <path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24" />
                      <line x1="1" y1="1" x2="23" y2="23" />
                    </svg>
                  ) : (
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.9" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true">
                      <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" />
                      <circle cx="12" cy="12" r="3" />
                    </svg>
                  )}
                </button>
              </div>
            </div>
          )}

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
                </button>
                <button
                  type="button"
                  className={`role-opt ${role === 'admin' ? 'on' : ''}`}
                  onClick={() => setRole('admin')}
                >
                  <span className="role-title">Administrator</span>
                </button>
              </div>
            </div>
          )}

          {error && (
            <p className="auth-hint auth-error" role="alert">
              {error}
            </p>
          )}
          {notice && (
            <p className="auth-hint auth-notice" role="status">
              {notice}
            </p>
          )}

          <button type="submit" className="btn btn-primary btn-block" disabled={submitting}>
            {submitting
              ? 'Please wait…'
              : `${mode === 'signin' ? 'Sign in' : 'Create account'} →`}
          </button>
        </form>
      </main>
    </div>
  );
}
