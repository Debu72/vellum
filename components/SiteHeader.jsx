// components/SiteHeader.jsx
'use client';

import Link from 'next/link';
import { usePathname, useRouter } from 'next/navigation';
import { useAuth } from '@/lib/auth';
import { initials } from '@/lib/format';

const LINKS = [
  { href: '/exams', label: 'Archive' },
  { href: '/account', label: 'History' },
];

export default function SiteHeader() {
  const { user, signOut } = useAuth();
  const path = usePathname();
  const router = useRouter();

  const links = user?.role === 'admin'
    ? [...LINKS, { href: '/admin', label: 'Admin' }]
    : LINKS;

  return (
    <header className="nav">
      <div className="nav-inner">
        <Link href="/exams" className="brand">
          <span className="brand-mark" />
          Vellum
        </Link>

        <nav className="nav-links">
          {links.map((l) => (
            <Link
              key={l.href}
              href={l.href}
              className={`nav-link ${path.startsWith(l.href) ? 'active' : ''}`}
            >
              {l.label}
            </Link>
          ))}
        </nav>

        <div className="nav-right">
          {user && (
            <div className="user-chip">
              <span className="avatar">{initials(user.name)}</span>
              <span className="user-name">{user.name}</span>
              <span className="pill">{user.role}</span>
            </div>
          )}
          <button
            className="btn btn-ghost btn-xs"
            onClick={() => {
              signOut();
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