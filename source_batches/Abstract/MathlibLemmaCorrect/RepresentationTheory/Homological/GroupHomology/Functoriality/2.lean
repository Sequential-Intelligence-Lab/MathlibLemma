import Mathlib

lemma groupHomology.chainsMap_iso_of_iso
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    {A : Rep k G} {B : Rep k H}
    (f : G ≃* H) (φ : A ≅ (Action.res _ (f : G →* H)).obj B) :
    (groupHomology.chainsMap (f : G →* H) φ.hom).IsIso := by
  sorry
