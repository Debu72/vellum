// components/Guard.jsx
'use client';

import { useEffect } from 'react';
import { useRouter } from 'next/navigation';
import { useAuth } from '@/lib/auth';

export default function Guard({ role, children }) {
  const { user, ready } = useAuth();
  const router = useRouter();

  useEffect(() => {
    if (!ready) return;
    if (!user) router.replace('/login');
    else if (role && user.role !== role) router.replace('/exams');
  }, [ready, user, role, router]);

  if (!ready || !user) return <div className="boot" />;
  if (role && user.role !== role) return null;
  return children;
}