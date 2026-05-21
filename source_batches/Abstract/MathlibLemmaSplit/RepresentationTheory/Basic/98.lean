import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 99. Norm of rightRegular equals norm of leftRegular
lemma Representation.rightRegular_norm_eq_leftRegular_norm
    {k G : Type*} [CommSemiring k] [Group G] [Fintype G] :
    Representation.norm (ρ := Representation.rightRegular k G)
    = Representation.norm (ρ := Representation.leftRegular k G) := by
  sorry
