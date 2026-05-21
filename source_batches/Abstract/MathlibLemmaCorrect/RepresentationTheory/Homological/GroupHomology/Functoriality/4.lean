import Mathlib

lemma groupHomology.chainsMap_ofComp_eq_comp_chainsMap
    {k G H K : Type*} [CommRing k] [Group G] [Group H] [Group K]
    {A : Rep k G} {B : Rep k H} {C : Rep k K}
    (f : G →* H) (g : H →* K)
    (φ : A ⟶ (Action.res _ f).obj B) (ψ : B ⟶ (Action.res _ g).obj C)
    (n : ℕ) :
    (groupHomology.chainsMap (g.comp f) (φ ≫ (Action.res _ f).map ψ)).f n =
      ((groupHomology.chainsMap f φ ≫ groupHomology.chainsMap g ψ).f n) := by
  sorry
