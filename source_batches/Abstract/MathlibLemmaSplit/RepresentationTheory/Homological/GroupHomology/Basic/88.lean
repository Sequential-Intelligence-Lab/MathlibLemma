import Mathlib

lemma groupHomology.groupHomologyIsoTor_functorial_in_n
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    (A : Rep k G) :
    ∀ (m n : ℕ) (h : m ≤ n),
      groupHomology.groupHomologyIsoTor (k:=k) (G:=G) A m ≪≫
        groupHomology.groupHomologyIsoTor (k:=k) (G:=G) A n = Iso.refl _ := by
  sorry
