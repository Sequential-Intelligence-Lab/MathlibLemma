import Mathlib

-- 1. Basic properties and variants of `chainsMap`

lemma groupHomology.chainsMap_injective_f
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    {A : Rep k G} {B : Rep k H}
    (f : G →* H) (φ : A ⟶ (Action.res _ f).obj B)
    (hf : Function.Injective f) (hφ : Function.Injective φ.hom)
    (n : ℕ) :
    Function.Injective ((groupHomology.chainsMap f φ).f n) := by
  sorry
