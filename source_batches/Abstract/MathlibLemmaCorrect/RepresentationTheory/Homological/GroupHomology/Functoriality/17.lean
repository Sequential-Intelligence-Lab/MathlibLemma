import Mathlib

lemma groupHomology.cyclesMap_zero_hom
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    {A : Rep k G} {B : Rep k H} (f : G →* H) (n : ℕ) :
    groupHomology.cyclesMap f (0 : A ⟶ (Action.res _ f).obj B) n = 0 := by
  sorry
