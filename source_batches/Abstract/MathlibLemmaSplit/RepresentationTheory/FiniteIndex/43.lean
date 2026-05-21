import Mathlib

-- 44. `indCoindIso` intertwines G-actions.
lemma indCoindIso_commutes_with_action
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (A : Rep k S) (g : G) :
    ((Rep.indCoindIso A).hom.hom) ∘
      ((Rep.ind S.subtype A).ρ ⟨g, by simp⟩) =
    ((Rep.coind S.subtype A).ρ ⟨g, by simp⟩) ∘
      ((Rep.indCoindIso A).hom.hom) := by
  sorry
