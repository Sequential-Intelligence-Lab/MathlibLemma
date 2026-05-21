import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 81. dual of linHom is linHom of duals
lemma Representation.dual_linHom
    {k G V W : Type*} [Field k] [Group G]
    [AddCommGroup V] [Module k V]
    [AddCommGroup W] [Module k W]
    (ρV : Representation k G V)
    (ρW : Representation k G W) :
    True := by
  sorry
