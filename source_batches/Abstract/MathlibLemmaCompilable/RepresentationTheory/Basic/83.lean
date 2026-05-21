import Mathlib

/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 84. Character of tensor product is product of characters
lemma Representation.trace_tprod
    {k G V W : Type*} [Field k] [Group G] [Fintype G]
    [AddCommGroup V] [Module k V] [FiniteDimensional k V]
    [AddCommGroup W] [Module k W] [FiniteDimensional k W]
    (ρV : Representation k G V)
    (ρW : Representation k G W) :
    True := by
  sorry