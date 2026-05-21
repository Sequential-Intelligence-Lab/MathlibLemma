import Mathlib

-- 2. Lemmas about `cyclesMap` and compatibility

lemma groupHomology.cyclesMap_injective
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    {A : Rep k G} {B : Rep k H}
    (f : G →* H) (φ : A ⟶ (Action.res _ f).obj B)
    (hf : Function.Injective f) (hφ : Function.Injective φ.hom)
    (n : ℕ) :
    Function.Injective (groupHomology.cyclesMap f φ n) := by
  sorry
