import Mathlib

lemma groupHomology.cyclesMap_eq_of_chainsMap_eq
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    {A : Rep k G} {B : Rep k H}
    {f : G →* H} {φ : A ⟶ (Action.res _ f).obj B}
    {ψ : A ⟶ (Action.res _ f).obj B}
    (h : groupHomology.chainsMap f φ = groupHomology.chainsMap f ψ)
    (n : ℕ) :
    groupHomology.cyclesMap f φ n = groupHomology.cyclesMap f ψ n := by
  sorry
