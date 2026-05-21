import Mathlib

lemma groupHomology.map_congr_hom
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    {A : Rep k G} {B : Rep k H} (n : ℕ)
    {f : G →* H} {φ ψ : A ⟶ (Action.res _ f).obj B}
    (h : φ = ψ) :
    groupHomology.map f φ n = groupHomology.map f ψ n := by
  sorry
