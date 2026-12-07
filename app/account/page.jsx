// app/account/page.jsx
'use client';

import Link from 'next/link';
import SiteHeader from '@/components/SiteHeader';
import Guard from '@/components/Guard';
import { useAuth } from '@/lib/auth';
import { fmtDate, fmtTime, initials } from '@/lib/format';

export default function AccountPage() {
  const { user, attempts } = useAuth();

  const scored = attempts.map((a) => Math.round((a.correct / a.total) * 100));
  const avg = scored.length ? Math.round(scored.reduce((x, y) => x + y, 0) / scored.length) : 0;
  const best = scored.length ? Math.max(...scored) : 0;
  const totalTime = attempts.reduce((x, a) => x + (a.durationUsed || 0), 0);

  return (
    <Guard>
      <SiteHeader />
      <main className="page">
        <header className="profile-head">
          <div className="profile-avatar">{initials(user?.name)}</div>
          <div>
            <p className="eyebrow">Account</p>
            <h1 className="display-2">{user?.name}</h1>
            <p className="muted mono">
              {user?.email} · <span className="pill">{user?.role}</span>
            </p>
          </div>
        </header>

        <div className="stat-grid">
          <div className="stat"><p className="k">Papers attempted</p><p className="v">{attempts.length}</p></div>
          <div className="stat"><p className="k">Average score</p><p className="v">{avg}%</p></div>
          <div className="stat"><p className="k">Best score</p><p className="v">{best}%</p></div>
          <div className="stat"><p className="k">Time on record</p><p className="v mono-v">{fmtTime(totalTime)}</p></div>
        </div>

        <section className="block">
          <div className="block-head">
            <p className="eyebrow">Attempt history</p>
            <Link href="/exams" className="btn btn-ghost btn-xs">Sit a new paper →</Link>
          </div>

          {attempts.length === 0 ? (
            <p className="empty">No attempts yet. Your record starts with the first paper.</p>
          ) : (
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
                  const pct = Math.round((a.correct / a.total) * 100);
                  return (
                    <tr key={a.id}>
                      <td className="mono muted">{fmtDate(a.submittedAt)}</td>
                      <td>
                        <span className="row-title">{a.paperTitle}</span>
                        <span className="row-sub mono">{a.examName} · {a.year}</span>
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
                        <Link href={`/results/${a.id}`} className="paper-go">Review →</Link>
                      </td>
                    </tr>
                  );
                })}
              </tbody>
            </table>
          )}
        </section>
      </main>
    </Guard>
  );
}