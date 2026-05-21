import Mathlib

lemma Real.mean_inequality_matrix_row
    {n m : ℕ} (A : Matrix (Fin n) (Fin m) ℝ)
    (w : Fin n → ℝ) (z : Fin m → ℝ)
    (hw : ∀ i, 0 ≤ w i) (hw' : ∑ i, w i = 1)
    (hz : ∀ j, 0 ≤ z j) {p : ℝ} (hp1 : 1 ≤ p) :
    (∑ j, z j * (∑ i, w i * A i j)) ^ p ≤
      ∑ j, z j * (∑ i, w i * (A i j) ^ p) := by
  sorry
