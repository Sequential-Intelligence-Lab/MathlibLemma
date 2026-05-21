import Mathlib

-- 8. Coinflation natural transformation properties

lemma groupHomology.coinfNatTrans_id
    {k G : Type*} [CommRing k] [Group G]
    (n : ℕ) :
    groupHomology.coinfNatTrans (k := k) (G := G) (S := ⊥) n =
      𝟙 _ := by
  sorry
