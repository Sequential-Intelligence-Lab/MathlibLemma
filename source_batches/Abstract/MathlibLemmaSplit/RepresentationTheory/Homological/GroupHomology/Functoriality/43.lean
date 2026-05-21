import Mathlib

lemma groupHomology.coinfNatTrans_epi
    {k G : Type*} [CommRing k] [Group G]
    (S : Subgroup G) [S.Normal] (n : ℕ) :
    Epi (groupHomology.coinfNatTrans (k := k) (G := G) S n) := by
  sorry
