import Mathlib

lemma groupHomology.chainsMap_of_eq_id_on_obj
    {k G : Type*} [CommRing k] [Group G]
    {A B : Rep k G} (φ : A ⟶ B)
    (hφ : φ.hom = LinearMap.id) :
    groupHomology.chainsMap (MonoidHom.id G) φ =
      (groupHomology.chainsMap (MonoidHom.id G) (𝟙 A)) ≫
      (groupHomology.chainsMap (MonoidHom.id G) (𝟙 B)) := by
  sorry
