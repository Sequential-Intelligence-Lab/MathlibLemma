import Mathlib

/-- For a primitive matrix, the leading eigenvector has strictly positive coordinates, and any
other eigenvector with nonnegative entries must be a multiple of it. -/
lemma Matrix.IsPrimitive.unique_pos_eigenvector
    {n R : Type*} [IsROrC R] [Fintype n] [DecidableEq n]
    {A : Matrix n n R} (h : Matrix.IsPrimitive A)
    (h_nonneg : ∀ i j, 0 ≤ (Real.part (A i j))) :
    ∃ v : n → R, (∀ i, 0 < Real.part (v i)) ∧
      (∀ w : n → R,
          (∀ i, 0 ≤ Real.part (w i)) →
          ∃ λ : R, w = λ • v) := by
  sorry
