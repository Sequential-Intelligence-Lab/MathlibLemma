import Mathlib

lemma groupHomology.cycles_map_injective
    {k G : Type*} [CommRing k] [Group G]
    {A B : Rep k G} (f : A ⟶ B)
    (n : ℕ) (hf : Function.Injective f) :
    Function.Injective
      (groupHomology.cycles (k:=k) (G:=G) A n ⟶ groupHomology.cycles (k:=k) (G:=G) B n) := by
  sorry
