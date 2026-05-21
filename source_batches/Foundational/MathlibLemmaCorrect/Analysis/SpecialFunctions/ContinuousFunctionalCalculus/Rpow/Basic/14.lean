import Mathlib

lemma NNReal.nnrpow_le_iff_le_log {a b c : ℝ≥0} (ha : 1 < a) (hc : 0 < c) :
    NNReal.nnrpow a b ≤ c ↔ (b : ℝ) * Real.log a ≤ Real.log c := by
  sorry
