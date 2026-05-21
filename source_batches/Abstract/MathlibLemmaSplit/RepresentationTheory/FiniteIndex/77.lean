import Mathlib

-- 78. Induction of an injective module is injective under finite index.
lemma ind_injectiveModule
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [S.FiniteIndex]
    (A : Rep k S) [Module.Injective k A] :
    Module.Injective k ((Rep.indFunctor k S.subtype).obj A) := by
  sorry
