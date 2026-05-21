import Mathlib

-- 1. Behaviour of `indToCoindAux` with respect to group inversion in the index.
lemma indToCoindAux_inv_index
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k S) (g g₁ : G) (a : A) :
    Rep.indToCoindAux A g a g₁⁻¹ =
      Rep.indToCoindAux A (g⁻¹) (A.ρ ⟨g, by simp⟩ a) g₁ := by
  sorry
