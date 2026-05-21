import Mathlib

-- 13. `coindToInd` is natural with respect to representation morphisms.
lemma coindToInd_naturality
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G} [S.FiniteIndex]
    {A B : Rep k S} (f : A ⟶ B) :
    Rep.coindToInd B ∘ₗ (Rep.coind S.subtype).map f =
      (Rep.ind S.subtype).map f ∘ₗ Rep.coindToInd A := by
  sorry
