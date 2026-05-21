import Mathlib

-- 76. Symmetry of `indToCoindAux` under interchange of `g` and `g₁` modulo subgroup action.
lemma indToCoindAux_symmetry_mod_S
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k S) (g g₁ : G) (a : A)
    (h : ∃ s : S, g₁ = s * g) :
    Rep.indToCoindAux A g a g₁ =
      A.ρ (Classical.some h) (Rep.indToCoindAux A g a g) := by
  sorry
