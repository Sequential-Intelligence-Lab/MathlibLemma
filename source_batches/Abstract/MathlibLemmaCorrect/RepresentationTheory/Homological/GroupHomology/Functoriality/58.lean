import Mathlib

-- 15. Misc. compatibilities

lemma groupHomology.cyclesMap₁_naturality
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    {A : Rep k G} {B : Rep k H}
    (f : G →* H) (φ : A ⟶ (Action.res _ f).obj B)
    {A' : Rep k G} (g : A' ⟶ A) :
    groupHomology.mapCycles₁ f (g ≫ φ) =
      groupHomology.map (MonoidHom.id G) g 1 ≫
        groupHomology.mapCycles₁ f φ := by
  sorry
