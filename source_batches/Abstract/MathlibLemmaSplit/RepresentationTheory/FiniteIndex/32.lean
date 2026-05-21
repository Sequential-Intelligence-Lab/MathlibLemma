import Mathlib

-- 33. Behaviour of `coindToInd` under group homomorphisms on the group argument.
lemma coindToInd_map_group_hom
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    (φ : G →* H) {S : Subgroup G} [S.FiniteIndex]
    (A : Rep k S) :
    (Rep.coindToInd A) =
      (LinearMap.comp _ _) := by
  sorry
