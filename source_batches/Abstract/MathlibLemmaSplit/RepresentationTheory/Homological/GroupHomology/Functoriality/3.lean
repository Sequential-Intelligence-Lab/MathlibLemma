import Mathlib

lemma groupHomology.chainsMap_naturality_res
    {k G H K : Type*} [CommRing k] [Group G] [Group H] [Group K]
    {A : Rep k H} {B : Rep k H}
    (f : G →* H) (g : H →* K) (φ : A ⟶ B) :
    groupHomology.chainsMap (g.comp f)
      ((Action.res _ f).map ((Action.res _ g).map φ)) =
      groupHomology.chainsMap f ((Action.res _ f).map φ) ≫
      groupHomology.chainsMap g φ := by
  sorry
