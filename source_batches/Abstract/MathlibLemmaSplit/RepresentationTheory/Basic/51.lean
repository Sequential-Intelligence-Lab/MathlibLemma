import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 52. freeness of free representation as k-module when G finite
lemma Representation.free_finite_rank
    {k G α : Type*} [Field k] [Fintype G] [Monoid G] :
    FiniteDimensional k (Representation.free k G α).asModule := by
  sorry
