// app/admin/page.jsx
'use client';

import Link from 'next/link';
import SiteHeader from '@/components/SiteHeader';
import Guard from '@/components/Guard';
import { EXAMS, PAPERS } from '@/lib/data';

export default function AdminPage() {
  const totalQuestions = EXAMS.reduce((n, e) => n + e.bank.length, 0);

  return (
    <Guard role="admin">
      <SiteHeader />
      <main className="page">
        <header className="page-head">
          <p className="eyebrow">Administration</p>
          <h1 className="display-2">Papers</h1>
          <p className="lede">Author content, set timers, and divide papers into sections.</p>
        </header>

        <div className="stat-grid">
          <div className="stat"><p className="k">Papers</p><p className="v">{PAPERS.length}</p></div>
          <div className="stat"><p className="k">Questions</p><p className="v">{totalQuestions}</p></div>
          <div className="stat"><p className="k">Examinations</p><p className="v">{EXAMS.length}</p></div>
          <div className="stat"><p className="k">Sectional papers</p><p className="v">{PAPERS.filter((p) => p.timerMode === 'sectional').length}</p></div>
        </div>

        <section className="block">
          <div className="block-head">
            <p className="eyebrow">All papers</p>
            <button className="btn btn-ghost btn-xs">+ New paper</button>
          </div>

          <table className="table">
            <thead>
              <tr>
                <th>Exam</th>
                <th>Paper</th>
                <th>Questions</th>
                <th>Timer</th>
                <th />
              </tr>
            </thead>
            <tbody>
              {PAPERS.map((p) => (
                <tr key={p.id}>
                  <td className="mono muted">{p.examCode}</td>
                  <td>
                    <span className="row-title">{p.title}</span>
                    <span className="row-sub mono">{p.year} · {p.difficulty}</span>
                  </td>
                  <td className="mono">{p.questions.length}</td>
                  <td>
                    <span className="pill">{p.timerMode}</span>{' '}
                    <span className="mono muted">{p.durationMin} min</span>
                  </td>
                  <td className="ta-right">
                    <Link href={`/admin/${p.id}`} className="paper-go">Edit →</Link>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </section>
      </main>
    </Guard>
  );
}