import Mathlib

-- 8. `indToCoindAux` commutes with duals of representations (pointwise dual).
lemma indToCoindAux_dual
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k S) (g g₁ : G) (φ : Module.Dual k A) :
    Rep.indToCoindAux Aᵐᵒᵖ g φ g₁ =
      fun a => φ (Rep.indToCoindAux A g a g₁) := by
  sorry
