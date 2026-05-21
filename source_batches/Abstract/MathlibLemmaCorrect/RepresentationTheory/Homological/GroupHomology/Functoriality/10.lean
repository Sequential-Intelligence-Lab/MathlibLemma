import Mathlib

lemma groupHomology.chainsMap_sub_hom
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    {A : Rep k G} {B : Rep k H}
    (f : G →* H) (φ ψ : A ⟶ (Action.res _ f).obj B) :
    groupHomology.chainsMap f (φ - ψ) =
      groupHomology.chainsMap f φ - groupHomology.chainsMap f ψ := by
  sorry
