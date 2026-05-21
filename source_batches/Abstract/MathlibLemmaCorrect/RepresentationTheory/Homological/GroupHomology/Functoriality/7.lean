import Mathlib

lemma groupHomology.chainsMap_zero_left
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    {A : Rep k G} {B : Rep k H}
    (f : G →* H) :
    groupHomology.chainsMap f (0 : A ⟶ (Action.res _ f).obj B) =
      0 := by
  sorry
