import Mathlib

lemma groupHomology.groupHomology_map_surjective
    {k G : Type*} [CommRing k] [Group G]
    {A B : Rep k G} (f : A ⟶ B) (n : ℕ)
    (hf : Function.Surjective f) :
    Function.Surjective (groupHomology.map (k:=k) (G:=G) f n) := by
  sorry
