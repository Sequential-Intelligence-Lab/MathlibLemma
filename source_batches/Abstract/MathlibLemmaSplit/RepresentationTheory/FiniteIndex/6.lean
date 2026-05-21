import Mathlib

-- 7. Compatibility of `indToCoindAux` with tensor products of representations.
lemma indToCoindAux_tensor
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    (A B : Rep k S) (g g₁ : G) (a : A) (b : B) :
    Rep.indToCoindAux (A ⊗ᵣ B) g (a ⊗ₜ b) g₁ =
      Rep.indToCoindAux A g a g₁ ⊗ₜ Rep.indToCoindAux B g b g₁ := by
  sorry
