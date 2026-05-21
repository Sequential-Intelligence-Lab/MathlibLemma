import Mathlib

-- 49. Behaviour of `indCoindIso` for trivial group.
lemma indCoindIso_trivial_group
    {k : Type*} [CommRing k]
    (G : Subgroup (⊤ : Subgroup (Unit))) (A : Rep k G) [DecidableRel (QuotientGroup.rightRel G)]
    [G.FiniteIndex] :
    Rep.indCoindIso A =
      Iso.refl _ := by
  sorry
