import Mathlib

lemma Real.mean_inequality_matrix_col
    {n m : ℕ} (A : Matrix (Fin n) (Fin m) ℝ)
    (w : Fin m → ℝ) (z : Fin n → ℝ)
    (hw : ∀ j, 0 ≤ w j) (hw' : ∑ j, w j = 1)
    (hz : ∀ i, 0 ≤ z i) {p : ℝ} (hp1 : 1 ≤ p) :
    (∑ i, z i * (∑ j, w j * A i j)) ^ p ≤
      ∑ i, z i * (∑ j, w j * (A i j) ^ p) := by
  sorry
