import Mathlib

lemma groupHomology.chainsMap_congr_hom
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    {A : Rep k G} {B : Rep k H}
    {f : G →* H} {φ₁ φ₂ : A ⟶ (Action.res _ f).obj B}
    (hφ : φ₁ = φ₂) :
    groupHomology.chainsMap f φ₁ = groupHomology.chainsMap f φ₂ := by
  sorry
