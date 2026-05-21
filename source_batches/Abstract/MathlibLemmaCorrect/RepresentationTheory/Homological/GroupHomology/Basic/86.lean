import Mathlib

lemma groupHomology.groupHomology_of_center_trivial_action
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ)
    (h : ∀ z : Subsemiring.center (MonoidAlgebra k G), A.ρ _ = 𝟙 _) :
    IsCentral (groupHomology.groupHomology (k:=k) (G:=G) A n) := by
  sorry
