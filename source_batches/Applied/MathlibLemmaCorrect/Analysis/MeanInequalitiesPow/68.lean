import Mathlib

lemma ENNReal.rpow_sum_le
    {p : ℝ} (hp1 : 1 ≤ p) (x : ι → ℝ≥0∞) :
    (∑ i ∈ s, x i) ^ p ≤
      (Nat.card s : ℝ≥0∞) ^ (p - 1) * ∑ i ∈ s, (x i) ^ p := by
  sorry
