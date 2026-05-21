import Mathlib

lemma groupHomology.cyclesMap_comp_π_eq_π_comp_map
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    {A : Rep k G} {B : Rep k H}
    (f : G →* H) (φ : A ⟶ (Action.res _ f).obj B)
    (n : ℕ) :
    groupHomology.cyclesMap f φ n ≫ groupHomology.π B n =
      groupHomology.π A n ≫ groupHomology.map f φ n := by
  sorry
