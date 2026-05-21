import Mathlib

lemma groupHomology.cyclesMap₂_naturality
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    {A : Rep k G} {B : Rep k H}
    (f : G →* H) (φ : A ⟶ (Action.res _ f).obj B)
    {A' : Rep k G} (g : A' ⟶ A) :
    groupHomology.mapCycles₂ f (g ≫ φ) =
      groupHomology.map (MonoidHom.id G) g 2 ≫
        groupHomology.mapCycles₂ f φ := by
  sorry
