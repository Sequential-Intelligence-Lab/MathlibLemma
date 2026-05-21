import Mathlib

lemma SuccDiffBounded.exists_pos {C : ℕ} {u : ℕ → ℕ}
    (h : SuccDiffBounded C u) (hC : 0 < C) :
    ∀ n, u (n + 1) ≤ u (n + 2) := by
  sorry
