import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 94. Restriction of representation to finite index subgroup relates to induction
lemma Representation.restrict_finiteIndex
    {k G V : Type*} [Field k] [Group G]
    [AddCommGroup V] [Module k V]
    (ρ : Representation k G V) (H : Subgroup G) [Fintype (G ⧸ H)] :
    True := by
  sorry
