import Mathlib

lemma groupHomology.H1π_naturality
    {k G : Type*} [CommRing k] [Group G]
    {A B : Rep k G} (f : A ⟶ B) :
    groupHomology.H1π A ≫ groupHomology.map (MonoidHom.id G) f 1 =
      groupHomology.mapCycles₁ (MonoidHom.id G) f ≫
        groupHomology.H1π B := by
  sorry
