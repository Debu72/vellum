// components/SiteHeader.jsx
'use client';

import { useEffect, useMemo, useRef, useState } from 'react';
import Link from 'next/link';
import { usePathname, useRouter } from 'next/navigation';
import { useAuth } from '@/lib/auth';
import { fetchExams } from '@/lib/data';
import { initials } from '@/lib/format';
import { ThemeToggle } from '@/lib/theme';

export default function SiteHeader({ searchQuery, onSearchChange }) {
  const { user, signOut } = useAuth();
  const pathname = usePathname();
  const router = useRouter();

  const [localQuery, setLocalQuery] = useState(searchQuery ?? '');
  const [exams, setExams] = useState([]);
  const [open, setOpen] = useState(false);
  const wrapRef = useRef(null);

  const isControlled = typeof onSearchChange === 'function';
  const query = isControlled ? (searchQuery ?? '') : localQuery;

  useEffect(() => {
    let active = true;
    fetchExams()
      .then((list) => {
        if (active) setExams(list);
      })
      .catch(() => {});
    return () => {
      active = false;
    };
  }, []);

  useEffect(() => {
    const onDocClick = (e) => {
      if (wrapRef.current && !wrapRef.current.contains(e.target)) {
        setOpen(false);
      }
    };
    document.addEventListener('mousedown', onDocClick);
    return () => document.removeEventListener('mousedown', onDocClick);
  }, []);

  const matches = useMemo(() => {
    const q = query.trim().toLowerCase();
    if (!q) return [];
    return exams.filter(
      (e) =>
        e.name.toLowerCase().includes(q) ||
        e.code.toLowerCase().includes(q) ||
        e.blurb.toLowerCase().includes(q)
    );
  }, [exams, query]);

  const handleChange = (val) => {
    if (isControlled) onSearchChange(val);
    else setLocalQuery(val);
    setOpen(true);
  };

  const handleSubmit = (e) => {
    e.preventDefault();
    setOpen(false);
    const trimmed = query.trim();
    if (pathname === '/exams' && isControlled) return;
    router.push(trimmed ? `/exams?q=${encodeURIComponent(trimmed)}` : '/exams');
  };

  return (
    <header className="nav">
      <div className="nav-inner">
        <Link href="/exams" className="brand">
          <img src="/logo.jpg" alt="Vellum" className="brand-logo" />
          Vellum
        </Link>

        <div className="header-search-wrap" ref={wrapRef}>
          <form className="header-search" onSubmit={handleSubmit} role="search">
            <svg
              className="header-search-icon"
              width="14"
              height="14"
              viewBox="0 0 24 24"
              fill="none"
              stroke="currentColor"
              strokeWidth="2"
              strokeLinecap="round"
              strokeLinejoin="round"
              aria-hidden="true"
            >
              <circle cx="11" cy="11" r="8" />
              <line x1="21" y1="21" x2="16.65" y2="16.65" />
            </svg>
            <input
              type="search"
              className="header-search-input"
              placeholder="Search any exam (e.g. GATE, UPSC, CAT)…"
              value={query}
              onFocus={() => setOpen(true)}
              onChange={(e) => handleChange(e.target.value)}
              aria-label="Search examinations"
            />
            {query && (
              <button
                type="button"
                className="header-search-clear"
                onClick={() => {
                  handleChange('');
                  setOpen(false);
                }}
                aria-label="Clear search"
              >
                ×
              </button>
            )}
          </form>

          {open && query.trim() && pathname !== '/exams' && (
            <div className="search-dropdown">
              {matches.length === 0 ? (
                <div className="search-empty mono">No matching examinations</div>
              ) : (
                matches.slice(0, 6).map((exam) => (
                  <Link
                    key={exam.id}
                    href={`/exams/${exam.id}`}
                    className="search-item"
                    onClick={() => setOpen(false)}
                  >
                    <span
                      className="search-dot"
                      style={{ background: exam.accentColor }}
                    />
                    <span className="search-code mono">{exam.code}</span>
                    <span className="search-name">{exam.name}</span>
                    <span className="search-count mono muted">
                      {exam.papers.length} papers
                    </span>
                  </Link>
                ))
              )}
            </div>
          )}
        </div>

        <div className="nav-right">
          <ThemeToggle />
          {user && (
            <Link
              href="/account"
              className={`user-chip user-chip-link ${
                pathname.startsWith('/account') ? 'active' : ''
              }`}
              title="Open account & attempt history"
            >
              <span className="avatar">
                {user.avatarUrl ? (
                  <img src={user.avatarUrl} alt={user.name} className="avatar-img" />
                ) : (
                  initials(user.name)
                )}
              </span>
              <span className="user-name">{user.name}</span>
              <span className="pill pill-role">{user.role}</span>
            </Link>
          )}
          <button
            className="btn btn-ghost btn-xs"
            onClick={async () => {
              await signOut();
              router.push('/login');
            }}
          >
            Sign out
          </button>
        </div>
      </div>
    </header>
  );
}
