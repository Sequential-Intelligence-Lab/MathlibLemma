import Mathlib

lemma groupHomology.coinfNatTrans_comp_subgroup
    {k G : Type*} [CommRing k] [Group G]
    (S T : Subgroup G) [S.Normal] [T.Normal] (hST : S ≤ T) (n : ℕ) :
    groupHomology.coinfNatTrans (k := k) (G := G) S n ≫
      (quotientToCoinvariantsFunctor k S ⋙
        groupHomology.functor k (G ⧸ S) n).mapNatTrans
          (groupHomology.coinfNatTrans (k := k) (G := G ⧸ S)
            (S := T.map (QuotientGroup.mk' S)) n) =
    groupHomology.coinfNatTrans (k := k) (G := G) T n := by
  sorry
