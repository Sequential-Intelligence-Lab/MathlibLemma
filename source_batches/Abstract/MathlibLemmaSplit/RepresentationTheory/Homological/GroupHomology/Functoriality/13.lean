import Mathlib

lemma groupHomology.cyclesMap_surjective
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    {A : Rep k G} {B : Rep k H}
    (f : G →* H) (φ : A ⟶ (Action.res _ f).obj B)
    (hf : Function.Surjective f) (hφ : Function.Surjective φ.hom)
    (n : ℕ) :
    Function.Surjective (groupHomology.cyclesMap f φ n) := by
  sorry
