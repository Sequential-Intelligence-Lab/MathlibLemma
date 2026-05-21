import Mathlib

lemma groupHomology.coresNatTrans_id
    {k G : Type*} [CommRing k] [Group G]
    (n : ℕ) :
    groupHomology.coresNatTrans (k := k) (G := G) (H := G)
      (MonoidHom.id G) n =
    𝟙 _ := by
  sorry
