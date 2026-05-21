import Mathlib

lemma groupHomology.map_surjective_of_epi
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    {A : Rep k G} {B : Rep k H}
    (f : G →* H) (φ : A ⟶ (Action.res _ f).obj B)
    (hf : Function.Surjective f) (hφ : Epi φ) (n : ℕ) :
    Epi (groupHomology.map f φ n) := by
  sorry
