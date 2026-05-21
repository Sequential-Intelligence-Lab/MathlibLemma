import Mathlib

lemma groupHomology.groupHomology_map_injective
    {k G : Type*} [CommRing k] [Group G]
    {A B : Rep k G} (f : A ⟶ B) (n : ℕ)
    (hf : Function.Injective f) :
    Function.Injective (groupHomology.map (k:=k) (G:=G) f n) := by
  sorry
