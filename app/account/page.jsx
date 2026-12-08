// app/account/page.jsx
'use client';

import Link from 'next/link';
import SiteHeader from '@/components/SiteHeader';
import Guard from '@/components/Guard';
import { useAuth } from '@/lib/auth';
import { fmtDate, fmtTime, initials } from '@/lib/format';

export default function AccountPage() {
  const { user, attempts, attemptsLoading } = useAuth();

  const scored = attempts.map((a) =>
    a.total ? Math.round((a.correct / a.total) * 100) : 0
  );
  const avg = scored.length
    ? Math.round(scored.reduce((x, y) => x + y, 0) / scored.length)
    : 0;
  const best = scored.length ? Math.max(...scored) : 0;
  const totalTime = attempts.reduce((x, a) => x + (a.durationUsed || 0), 0);

  return (
    <Guard>
      <SiteHeader />
      <main className="page">
        <Link href="/exams" className="back-link">
          ← All examinations
        </Link>

        <header className="profile-head">
          <div className="profile-avatar">{initials(user?.name)}</div>
          <div className="profile-meta">
            <p className="eyebrow">Account &amp; History</p>
            <h1 className="display-2">{user?.name}</h1>
            <p className="muted mono">
              {user?.email} · <span className="pill pill-role">{user?.role}</span>
            </p>
          </div>
          {user?.role === 'admin' && (
            <div className="profile-actions">
              <Link href="/admin" className="btn btn-primary btn-xs">
                Admin console →
              </Link>
            </div>
          )}
        </header>

        <div className="stat-grid">
          <div className="stat stat-cobalt">
            <p className="k">Papers attempted</p>
            <p className="v">{attempts.length}</p>
          </div>
          <div className="stat stat-ok">
            <p className="k">Average score</p>
            <p className="v">{avg}%</p>
          </div>
          <div className="stat stat-amber">
            <p className="k">Best score</p>
            <p className="v">{best}%</p>
          </div>
          <div className="stat stat-accent">
            <p className="k">Time on record</p>
            <p className="v mono-v">{fmtTime(totalTime)}</p>
          </div>
        </div>

        <section className="block">
          <div className="block-head">
            <p className="eyebrow">Attempt history</p>
            <Link href="/exams" className="btn btn-ghost btn-xs">
              Sit a new paper →
            </Link>
          </div>

          {attemptsLoading ? (
            <p className="empty">Loading your attempt history…</p>
          ) : attempts.length === 0 ? (
            <p className="empty">
              No attempts yet. Your record starts with the first paper.
            </p>
          ) : (
            <div className="table-wrap">
              <table className="table">
              <thead>
                <tr>
                  <th>Date</th>
                  <th>Paper</th>
                  <th>Score</th>
                  <th>Time</th>
                  <th />
                </tr>
              </thead>
              <tbody>
                {attempts.map((a) => {
                  const pct = a.total ? Math.round((a.correct / a.total) * 100) : 0;
                  return (
                    <tr key={a.id}>
                      <td className="mono muted">{fmtDate(a.submittedAt)}</td>
                      <td>
                        <span className="row-title">{a.paperTitle}</span>
                        <span className="row-sub mono">
                          {a.examName} · {a.year}
                        </span>
                      </td>
                      <td>
                        <div className="score-cell">
                          <div className="bar bar-sm">
                            <span className="ok" style={{ width: `${pct}%` }} />
                          </div>
                          <span className="mono">{pct}%</span>
                        </div>
                      </td>
                      <td className="mono muted">{fmtTime(a.durationUsed || 0)}</td>
                      <td className="ta-right">
                        <Link href={`/results/${a.id}`} className="paper-go">
                          Review →
                        </Link>
                      </td>
                    </tr>
                  );
                })}
              </tbody>
              </table>
            </div>
          )}
        </section>
      </main>
    </Guard>
  );
}
