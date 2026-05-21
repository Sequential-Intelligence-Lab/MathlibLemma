import Mathlib

-- 4. `indToCoindAux` is zero if the vector is zero.
lemma indToCoindAux_apply_eq_zero_iff
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k S) (g g₁ : G) (a : A) :
    Rep.indToCoindAux A g a g₁ = 0 ↔
      (¬(QuotientGroup.rightRel S).r g₁ g ∨ a = 0) := by
  sorry
