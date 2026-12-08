// lib/auth.jsx
'use client';

import { createContext, useCallback, useContext, useEffect, useState } from 'react';
import { supabase } from './supabase';

const AuthContext = createContext(null);

function mapSupabaseUser(sbUser) {
  if (!sbUser) return null;
  const email = sbUser.email || '';
  const meta = sbUser.user_metadata || {};
  const role =
    meta.role || (email.toLowerCase().includes('admin') ? 'admin' : 'student');
  const name =
    meta.name || (role === 'admin' ? 'Administrator' : email.split('@')[0]);
  return {
    id: sbUser.id,
    name,
    email,
    role,
    avatarUrl: meta.avatar_url || null,
  };
}

export function normalizeAttempt(row) {
  if (!row) return null;
  return {
    id: row.id,
    userId: row.user_id,
    paperId: row.paper_id,
    examId: row.exam_id,
    examName: row.exam_name,
    paperTitle: row.paper_title,
    year: row.year,
    difficulty: row.difficulty,
    submittedAt: row.submitted_at,
    reason: row.reason,
    durationUsed: row.duration_used,
    total: row.total,
    correct: row.correct,
    incorrect: row.incorrect,
    unattempted: row.unattempted,
    answers: row.answers || {},
    sections: Array.isArray(row.sections) ? row.sections : [],
  };
}

export function AuthProvider({ children }) {
  const [user, setUser] = useState(null);
  const [attempts, setAttempts] = useState([]);
  const [attemptsLoading, setAttemptsLoading] = useState(false);
  const [ready, setReady] = useState(false);

  const loadAttempts = useCallback(async (userId) => {
    if (!userId) {
      setAttempts([]);
      return;
    }
    setAttemptsLoading(true);
    try {
      const { data, error } = await supabase
        .from('attempts')
        .select('*')
        .eq('user_id', userId)
        .order('submitted_at', { ascending: false });

      if (!error && data) {
        setAttempts(data.map(normalizeAttempt));
      } else {
        setAttempts([]);
      }
    } finally {
      setAttemptsLoading(false);
    }
  }, []);

  useEffect(() => {
    let active = true;

    supabase.auth.getSession().then(({ data }) => {
      if (!active) return;
      const mapped = mapSupabaseUser(data?.session?.user ?? null);
      setUser(mapped);
      setReady(true);
      loadAttempts(mapped?.id);
    });

    const {
      data: { subscription },
    } = supabase.auth.onAuthStateChange((_event, session) => {
      const mapped = mapSupabaseUser(session?.user ?? null);
      setUser(mapped);
      setReady(true);
      loadAttempts(mapped?.id);
    });

    return () => {
      active = false;
      subscription.unsubscribe();
    };
  }, [loadAttempts]);

  const signIn = useCallback(async ({ email, password }) => {
    const { data, error } = await supabase.auth.signInWithPassword({
      email,
      password,
    });
    if (error) return { error: error.message };
    const mapped = mapSupabaseUser(data.user);
    setUser(mapped);
    return { user: mapped };
  }, []);

  const signUp = useCallback(async ({ email, password, name, role }) => {
    const resolvedRole =
      role || (email.toLowerCase().includes('admin') ? 'admin' : 'student');
    const resolvedName =
      name || (resolvedRole === 'admin' ? 'Administrator' : email.split('@')[0]);

    const { data, error } = await supabase.auth.signUp({
      email,
      password,
      options: {
        data: {
          name: resolvedName,
          role: resolvedRole,
        },
      },
    });
    if (error) return { error: error.message };

    if (data.session?.user) {
      const mapped = mapSupabaseUser(data.session.user);
      setUser(mapped);
      return { user: mapped };
    }

    return { needsConfirmation: true, user: mapSupabaseUser(data.user) };
  }, []);

  const signOut = useCallback(async () => {
    await supabase.auth.signOut();
    setUser(null);
    setAttempts([]);
  }, []);

  const updateProfile = useCallback(
    async ({ name, avatarFile }) => {
      if (!user?.id) throw new Error('Not signed in');

      let nextAvatarUrl = user.avatarUrl || null;
      if (avatarFile) {
        const ext = (avatarFile.name?.split('.').pop() || 'png').replace(/[^a-z0-9]/gi, '');
        const filePath = `${user.id}/avatar-${Date.now()}.${ext || 'png'}`;
        const { error: uploadErr } = await supabase.storage
          .from('profile pic')
          .upload(filePath, avatarFile, {
            cacheControl: '3600',
            upsert: true,
          });
        if (uploadErr) throw uploadErr;

        const { data: pub } = supabase.storage
          .from('profile pic')
          .getPublicUrl(filePath);
        nextAvatarUrl = pub?.publicUrl || nextAvatarUrl;
      }

      const nextName = (name || '').trim() || user.name;
      const { data, error } = await supabase.auth.updateUser({
        data: {
          name: nextName,
          avatar_url: nextAvatarUrl,
        },
      });
      if (error) throw error;

      const mapped = mapSupabaseUser(data.user);
      setUser(mapped);
      return mapped;
    },
    [user]
  );

  const saveAttempt = useCallback(
    async (attempt) => {
      if (!user?.id) throw new Error('Not signed in');
      const payload = {
        id: attempt.id,
        user_id: user.id,
        paper_id: attempt.paperId,
        exam_id: attempt.examId,
        exam_name: attempt.examName,
        paper_title: attempt.paperTitle,
        year: attempt.year,
        difficulty: attempt.difficulty,
        submitted_at: new Date(attempt.submittedAt).toISOString(),
        reason: attempt.reason,
        duration_used: attempt.durationUsed,
        total: attempt.total,
        correct: attempt.correct,
        incorrect: attempt.incorrect,
        unattempted: attempt.unattempted,
        answers: attempt.answers,
        sections: attempt.sections,
      };

      const { data, error } = await supabase
        .from('attempts')
        .insert(payload)
        .select()
        .single();

      if (error) throw error;
      const normalized = normalizeAttempt(data);
      setAttempts((prev) => [normalized, ...prev]);
      return normalized;
    },
    [user]
  );

  return (
    <AuthContext.Provider
      value={{
        user,
        ready,
        attempts,
        attemptsLoading,
        refreshAttempts: () => loadAttempts(user?.id),
        signIn,
        signUp,
        signOut,
        updateProfile,
        saveAttempt,
      }}
    >
      {children}
    </AuthContext.Provider>
  );
}

export const useAuth = () => useContext(AuthContext);
