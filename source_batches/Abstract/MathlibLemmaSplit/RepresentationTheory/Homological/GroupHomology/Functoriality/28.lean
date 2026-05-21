import Mathlib

lemma groupHomology.map_iso_0_of_iso
    {k G : Type*} [CommRing k] [Group G]
    {A B : Rep k G} (e : A ≅ B) :
    groupHomology.map (MonoidHom.id G) e.hom 0 =
      (e.hom) ≫ (e.inv) := by
  sorry
