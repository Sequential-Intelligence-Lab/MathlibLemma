import Mathlib

lemma SuccDiffBounded.const_mul {C : ℕ} {u : ℕ → ℕ} (h : SuccDiffBounded C u) (c : ℕ) :
    SuccDiffBounded C fun n => c * u n := by
  sorry
