import Mathlib

-- 6. Compatibility of `indToCoindAux` with direct sums of representations.
lemma indToCoindAux_directSum
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    (A B : Rep k S) (g g₁ : G) (a : A) (b : B) :
    Rep.indToCoindAux (A ⊞ B) g (a, b) g₁ =
      (Rep.indToCoindAux A g a g₁,
       Rep.indToCoindAux B g b g₁) := by
  sorry
