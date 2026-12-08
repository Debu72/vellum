// app/account/page.jsx
'use client';

import { useState } from 'react';
import Link from 'next/link';
import SiteHeader from '@/components/SiteHeader';
import Guard from '@/components/Guard';
import { useAuth } from '@/lib/auth';
import { fmtDate, fmtTime, initials } from '@/lib/format';

export default function AccountPage() {
  const { user, attempts, attemptsLoading, updateProfile } = useAuth();

  const [editing, setEditing] = useState(false);
  const [nameInput, setNameInput] = useState('');
  const [avatarFile, setAvatarFile] = useState(null);
  const [previewUrl, setPreviewUrl] = useState('');
  const [saving, setSaving] = useState(false);
  const [profileErr, setProfileErr] = useState('');
  const [profileMsg, setProfileMsg] = useState('');

  const scored = attempts.map((a) =>
    a.total ? Math.round((a.correct / a.total) * 100) : 0
  );
  const avg = scored.length
    ? Math.round(scored.reduce((x, y) => x + y, 0) / scored.length)
    : 0;
  const best = scored.length ? Math.max(...scored) : 0;
  const totalTime = attempts.reduce((x, a) => x + (a.durationUsed || 0), 0);

  const openEdit = () => {
    setNameInput(user?.name || '');
    setAvatarFile(null);
    setPreviewUrl('');
    setProfileErr('');
    setProfileMsg('');
    setEditing((v) => !v);
  };

  const handleFileChange = (e) => {
    const file = e.target.files?.[0];
    if (!file) return;
    setAvatarFile(file);
    setPreviewUrl(URL.createObjectURL(file));
  };

  const handleSaveProfile = async (e) => {
    e.preventDefault();
    setSaving(true);
    setProfileErr('');
    setProfileMsg('');
    try {
      await updateProfile({ name: nameInput, avatarFile });
      setEditing(false);
      setAvatarFile(null);
      setPreviewUrl('');
      setProfileMsg('Profile updated.');
    } catch (err) {
      setProfileErr(err?.message || 'Could not update profile.');
    } finally {
      setSaving(false);
    }
  };

  const displayAvatar = previewUrl || user?.avatarUrl;

  return (
    <Guard>
      <SiteHeader />
      <main className="page">
        <Link href="/exams" className="back-link">
          ← All examinations
        </Link>

        <header className="profile-head">
          <div className="profile-avatar">
            {displayAvatar ? (
              <img src={displayAvatar} alt={user?.name || 'Profile'} className="profile-avatar-img" />
            ) : (
              initials(user?.name)
            )}
          </div>
          <div className="profile-meta">
            <p className="eyebrow">Account &amp; History</p>
            <h1 className="display-2">{user?.name}</h1>
            <p className="muted mono">
              {user?.email} · <span className="pill pill-role">{user?.role}</span>
            </p>
          </div>
          <div className="profile-actions">
            <button type="button" className="btn btn-ghost btn-xs" onClick={openEdit}>
              {editing ? 'Cancel' : 'Edit profile'}
            </button>
            {user?.role === 'admin' && (
              <Link href="/admin" className="btn btn-primary btn-xs">
                Admin console →
              </Link>
            )}
          </div>
        </header>

        {profileMsg && !editing && (
          <p className="auth-hint auth-notice" role="status" style={{ marginTop: 0, marginBottom: 20 }}>
            {profileMsg}
          </p>
        )}

        {editing && (
          <form className="admin-panel profile-edit-panel" onSubmit={handleSaveProfile}>
            <div className="field-row">
              <div className="field">
                <label htmlFor="profile-name">Display name</label>
                <input
                  id="profile-name"
                  className="input"
                  value={nameInput}
                  onChange={(e) => setNameInput(e.target.value)}
                  placeholder="Your name"
                  required
                />
              </div>
              <div className="field">
                <label htmlFor="profile-avatar-file">Profile picture</label>
                <input
                  id="profile-avatar-file"
                  className="input input-file"
                  type="file"
                  accept="image/*"
                  onChange={handleFileChange}
                />
              </div>
            </div>

            {profileErr && (
              <p className="auth-hint auth-error" role="alert" style={{ marginTop: 0, marginBottom: 14 }}>
                {profileErr}
              </p>
            )}

            <div className="admin-actions">
              <button type="submit" className="btn btn-primary btn-xs" disabled={saving}>
                {saving ? 'Saving…' : 'Save profile'}
              </button>
            </div>
          </form>
        )}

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
              Set a new paper →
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
