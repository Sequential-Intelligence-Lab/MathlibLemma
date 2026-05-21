import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 42. Norm of leftRegular representation equals averaging operator
lemma Representation.leftRegular_norm_scalar
    {k G : Type*} [Field k] [Group G] [Fintype G] :
    ∃ c : k, c ≠ 0 ∧
      ∀ x : G →₀ k, (Representation.leftRegular k G).norm x = c • x := by
  sorry
