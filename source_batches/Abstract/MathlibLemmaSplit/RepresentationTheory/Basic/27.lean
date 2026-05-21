import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 28. Invariants of a trivial representation is all V
lemma Representation.fixedSubmodule_trivial
    {k G V : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V] :
    (Representation.trivial k G V).fixedSubmodule = ⊤ := by
  sorry
