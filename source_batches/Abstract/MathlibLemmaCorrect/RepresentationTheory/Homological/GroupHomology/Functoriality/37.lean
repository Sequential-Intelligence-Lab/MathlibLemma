import Mathlib

lemma groupHomology.H0Iso_naturality
    {k G : Type*} [CommRing k] [Group G]
    {A B : Rep k G} (f : A ⟶ B) :
    groupHomology.map (MonoidHom.id G) f 0 ≫
      (groupHomology.H0Iso B).hom =
      (groupHomology.H0Iso A).hom ≫
        (coinvariantsFunctor k G).map f := by
  sorry
