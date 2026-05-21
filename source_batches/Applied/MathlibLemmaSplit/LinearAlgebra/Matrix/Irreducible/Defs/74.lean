import Mathlib

/-- For an irreducible nonnegative matrix, the projective action on the positive cone is
topologically transitive. -/
lemma Matrix.IsIrreducible.projective_action_topologically_transitive
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsIrreducible A)
    (h_nonneg : ∀ i j, 0 ≤ A i j) :
    ∀ U V : Set (n → ℝ),
      IsOpen U → IsOpen V →
      (∃ x, x ∈ U ∧ ∀ i, 0 < x i) →
      (∃ y, y ∈ V ∧ ∀ i, 0 < y i) →
      ∃ k, ∃ x ∈ U, A ^ k |>.mulVec x ∈ V := by
  sorry
