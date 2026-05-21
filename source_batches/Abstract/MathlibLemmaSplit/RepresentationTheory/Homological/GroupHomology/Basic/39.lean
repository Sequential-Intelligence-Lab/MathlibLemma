import Mathlib

lemma groupHomology.groupHomology_of_product_group
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    (A : Rep k (G × H)) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G×H) A n ≅
      ⨁ (i+j = n), groupHomology.groupHomology (k:=k) (G:=G) (A.restrict _) i ⊗[k]
        groupHomology.groupHomology (k:=k) (G:=H) (A.restrict _) j := by
  sorry
