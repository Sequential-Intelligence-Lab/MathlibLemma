import Mathlib

lemma Matrix.diagonal_strictly_dominant_of_col
    {K n}
    [Fintype n] [DecidableEq n] [NormedField K]
    {A : Matrix n n K}
    (h : ∀ k, ‖A k k‖ > ∑ i ∈ Finset.univ.erase k, ‖A i k‖) :
    ∀ k, A k k ≠ 0 := by
  sorry