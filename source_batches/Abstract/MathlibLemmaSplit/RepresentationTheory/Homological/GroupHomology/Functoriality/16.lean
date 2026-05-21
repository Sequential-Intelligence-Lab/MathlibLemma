import Mathlib

lemma groupHomology.cyclesMap_id_f
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ) :
    groupHomology.cyclesMap (MonoidHom.id G) (𝟙 A) n = 𝟙 _ := by
  sorry
