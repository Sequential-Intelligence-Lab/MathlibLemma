import Mathlib

lemma groupHomology.map_id
    {k G : Type _} [CommRing k] [Group G]
    (M : Rep k G) (n : ℕ) :
    groupHomology.map (𝟙 (Rep k G)) (𝟙 M) n =
      (CategoryTheory.id _) := by
  sorry
