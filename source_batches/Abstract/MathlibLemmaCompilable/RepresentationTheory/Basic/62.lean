import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 63. Dual fixedSubmodule is annihilator of coinvariants
lemma Representation.fixedSubmodule_dual
    {k G V : Type*} [Field k] [Group G]
    [AddCommGroup V] [Module k V]
    (ρ : Representation k G V) :
    True := by
  sorry
