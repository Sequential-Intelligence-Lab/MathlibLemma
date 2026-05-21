import Mathlib

lemma groupHomology.groupHomologyIsoTensorTor
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    (A : Rep k G) (B : Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) (A ⊗ B) n ≅
      ((Rep.Tor k G n).obj A).obj B := by
  sorry
