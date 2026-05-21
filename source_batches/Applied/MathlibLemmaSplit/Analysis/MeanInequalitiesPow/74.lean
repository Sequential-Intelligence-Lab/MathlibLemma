import Mathlib

lemma Real.arith_mean_le_rpow_mean_mul
    (w : ι → ℝ) (x y : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hx : ∀ i ∈ s, 0 ≤ x i) (hy : ∀ i ∈ s, 0 ≤ y i)
    {p : ℝ} (hp1 : 1 ≤ p) :
    ∑ i ∈ s, w i * (x i * y i) ≤
      ((∑ i ∈ s, w i * x i ^ p) ^ (1 / p)) *
      ((∑ i ∈ s, w i * y i ^ p) ^ (1 / p)) := by
  sorry
