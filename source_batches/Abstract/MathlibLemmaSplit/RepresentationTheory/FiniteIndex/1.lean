import Mathlib

-- 2. Behaviour of `indToCoindAux` under conjugation of the index and argument.
lemma indToCoindAux_conj
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k S) (h g g₁ : G) (a : A) :
    Rep.indToCoindAux A (h * g * h⁻¹) a (h * g₁ * h⁻¹) =
      Rep.indToCoindAux A g a g₁ := by
  sorry
