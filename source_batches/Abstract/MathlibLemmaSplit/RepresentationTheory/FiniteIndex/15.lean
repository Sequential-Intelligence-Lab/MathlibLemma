import Mathlib

-- 16. `coindToInd` is surjective if the representation is induced from the trivial one.
lemma coindToInd_surjective_for_induced_trivial
    {k G : Type*} [CommRing k] [Group G] (S : Subgroup G) [S.FiniteIndex] :
    Function.Surjective
      (Rep.coindToInd (Rep.trivial k S)) := by
  sorry
