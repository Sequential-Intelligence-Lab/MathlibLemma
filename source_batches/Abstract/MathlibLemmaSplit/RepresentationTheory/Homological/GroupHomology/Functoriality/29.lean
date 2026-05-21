import Mathlib

-- 4. Interaction with tensor product of representations

lemma groupHomology.chainsMap_tensored
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    (A₁ A₂ : Rep k G) (B₁ B₂ : Rep k H)
    (f : G →* H)
    (φ₁ : A₁ ⟶ (Action.res _ f).obj B₁)
    (φ₂ : A₂ ⟶ (Action.res _ f).obj B₂) :
    groupHomology.chainsMap f
      ((Rep.tensorHom A₁ A₂ B₁ B₂).hom (φ₁, φ₂)) =
    (groupHomology.chainsMap f φ₁).tensor
      (groupHomology.chainsMap f φ₂) := by
  sorry
