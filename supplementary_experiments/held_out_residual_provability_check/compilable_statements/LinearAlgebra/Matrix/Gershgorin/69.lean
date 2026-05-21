import Mathlib

lemma Matrix.diagonal_strictly_dominant_of_row
    {K n : Type*} [NormedField K] [Fintype n] [DecidableEq n]
    {A : Matrix n n K}
    (h : ∀ k, ‖A k k‖ > ∑ j ∈ Finset.univ.erase k, ‖A k j‖) :
    ∀ k, A k k ≠ 0 := by
  sorry