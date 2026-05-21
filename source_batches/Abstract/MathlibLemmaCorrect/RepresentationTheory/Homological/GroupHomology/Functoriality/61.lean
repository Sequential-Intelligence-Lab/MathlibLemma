import Mathlib

lemma groupHomology.H2π_naturality
    {k G : Type*} [CommRing k] [Group G]
    {A B : Rep k G} (f : A ⟶ B) :
    groupHomology.H2π A ≫ groupHomology.map (MonoidHom.id G) f 2 =
      groupHomology.mapCycles₂ (MonoidHom.id G) f ≫
        groupHomology.H2π B := by
  sorry
