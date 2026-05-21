import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Fin.max_eq_left {n : ℕ} {i j : Fin n} (h : j ≤ i) : max i j = i := by
  apply Fin.ext
  simp only [Fin.le_def] at h ⊢
  all_goals
  try { 
    have h2 : max (i : ℕ) (j : ℕ) = (i : ℕ) := by
      apply Nat.max_eq_left 
      exact h
    simp_all [h2]
  }