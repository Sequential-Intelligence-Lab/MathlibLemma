import Mathlib

lemma groupHomology.map_iso_comp_hom
    {k G H : Type _} [CommRing k] [Group G] [Group H]
    {M : Rep k G} {N : Rep k H}
    (φ : G ≃* H) (e : M ≅ (Rep.map φ.toMonoidHom).obj N) (n : ℕ) :
    groupHomology.map φ.toMonoidHom e.hom n ≫
        groupHomology.map φ.symm.toMonoidHom e.inv n =
      𝟙 _ := by
  sorry
