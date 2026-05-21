import Mathlib

lemma groupHomology.groupHomology.splitting_of_semisimple
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) [IsSemisimple (Rep k G)] (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) A n ≅
      DirectSum (λ i : ℕ, groupHomology.groupHomology (k:=k) (G:=G) (A ⟦i⟧) n) := by
  sorry
