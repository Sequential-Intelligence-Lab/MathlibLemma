import Mathlib

-- 36. `indToCoind` preserves finite presentation.
lemma indToCoind_preserves_finite_presentation
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k S) [Module.FinitePresentation k A] :
    Module.FinitePresentation k ((Rep.coind S.subtype A)) := by
  sorry
