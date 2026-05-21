import Mathlib

-- 35. `coindToInd` preserves finite generation of modules.
lemma coindToInd_preserves_fg
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G} [S.FiniteIndex]
    (A : Rep k S) [Module.Finite k A] :
    Module.Finite k ((Rep.ind S.subtype A)) := by
  sorry
