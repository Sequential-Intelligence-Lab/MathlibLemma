import Mathlib

lemma groupHomology.map_smul_hom
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    {A : Rep k G} {B : Rep k H}
    (r : k) (f : G →* H) (φ : A ⟶ (Action.res _ f).obj B) (n : ℕ) :
    groupHomology.map f (r • φ) n =
      r • groupHomology.map f φ n := by
  sorry
