import Mathlib

-- 77. Coinduction of a projective module is projective under finite index.
lemma coind_projective
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [S.FiniteIndex]
    (A : Rep k S) [Module.Projective k A] :
    Module.Projective k ((Rep.coindFunctor k S.subtype).obj A) := by
  sorry
