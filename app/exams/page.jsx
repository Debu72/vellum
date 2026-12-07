// app/exams/page.jsx
'use client';

import Link from 'next/link';
import SiteHeader from '@/components/SiteHeader';
import Guard from '@/components/Guard';
import { EXAMS } from '@/lib/data';

export default function ExamsPage() {
  return (
    <Guard>
      <SiteHeader />
      <main className="page">
        <header className="page-head">
          <p className="eyebrow">Archive</p>
          <h1 className="display-2">Examinations</h1>
          <p className="lede">
            Four paper trails. Choose one to drill into its years and difficulty tiers.
          </p>
        </header>

        <div className="exam-grid">
          {EXAMS.map((exam, i) => (
            <Link key={exam.id} href={`/exams/${exam.id}`} className="exam-card">
              <div className="exam-card-top">
                <span className="mono muted">{String(i + 1).padStart(2, '0')}</span>
                <span className="arrow">→</span>
              </div>
              <h2 className="exam-card-title">{exam.name}</h2>
              <p className="exam-card-blurb">{exam.blurb}</p>
              <div className="exam-card-meta">
                <span>{exam.papers.length} papers</span>
                <span className="dot-sep" />
                <span>{exam.bank.length} questions</span>
              </div>
            </Link>
          ))}
        </div>
      </main>
    </Guard>
  );
}