// lib/auth.jsx
'use client';

import { createContext, useCallback, useContext, useEffect, useState } from 'react';
import { PAPERS } from './data';

const AuthContext = createContext(null);

/* Build a believable past attempt so the account page has something to show. */
function buildSeed(paperId, correctCount, wrongCount, daysAgo, durationUsed) {
  const paper = PAPERS.find((p) => p.id === paperId);
  const answers = {};
  paper.questions.forEach((q, i) => {
    if (i < correctCount) answers[q.id] = q.answer;
    else if (i < correctCount + wrongCount)
      answers[q.id] = (q.answer + 1) % q.options.length;
  });
  return {
    id: `seed-${paperId}`,
    paperId,
    examId: paper.examId,
    examName: paper.examName,
    paperTitle: paper.title,
    year: paper.year,
    difficulty: paper.difficulty,
    submittedAt: Date.now() - daysAgo * 86400000,
    reason: 'manual',
    durationUsed,
    total: paper.questions.length,
    correct: correctCount,
    incorrect: wrongCount,
    unattempted: paper.questions.length - correctCount - wrongCount,
    answers,
    sections: [],
  };
}

const SEEDS = [
  buildSeed('gate-cs-2023', 11, 3, 6, 2380),
  buildSeed('upsc-2023', 5, 1, 13, 1120),
  buildSeed('cat-2022', 4, 1, 21, 980),
];

export function AuthProvider({ children }) {
  const [user, setUser] = useState(null);
  const [attempts, setAttempts] = useState([]);
  const [ready, setReady] = useState(false);

  useEffect(() => {
    try {
      const rawUser = localStorage.getItem('vellum.user');
      if (rawUser) setUser(JSON.parse(rawUser));

      const rawAttempts = localStorage.getItem('vellum.attempts');
      if (rawAttempts) {
        setAttempts(JSON.parse(rawAttempts));
      } else {
        localStorage.setItem('vellum.attempts', JSON.stringify(SEEDS));
        setAttempts(SEEDS);
      }
    } catch (err) {
      /* ignore */
    }
    setReady(true);
  }, []);

  const signIn = useCallback(({ email, name, role }) => {
    const resolvedRole =
      role || (email.toLowerCase().includes('admin') ? 'admin' : 'student');
    const nextUser = {
      id: `u_${Math.random().toString(36).slice(2, 9)}`,
      name: name || (resolvedRole === 'admin' ? 'Administrator' : email.split('@')[0]),
      email,
      role: resolvedRole,
    };
    localStorage.setItem('vellum.user', JSON.stringify(nextUser));
    setUser(nextUser);
    return nextUser;
  }, []);

  const signOut = useCallback(() => {
    localStorage.removeItem('vellum.user');
    setUser(null);
  }, []);

  const saveAttempt = useCallback((attempt) => {
    setAttempts((prev) => {
      const next = [attempt, ...prev];
      localStorage.setItem('vellum.attempts', JSON.stringify(next));
      return next;
    });
  }, []);

  return (
    <AuthContext.Provider value={{ user, ready, attempts, signIn, signOut, saveAttempt }}>
      {children}
    </AuthContext.Provider>
  );
}

export const useAuth = () => useContext(AuthContext);