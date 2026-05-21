import Mathlib

lemma groupHomology.functor_map_directSum_ι
    {k G ι : Type*} [CommRing k] [Group G]
    (n : ℕ) (A : ι → Rep k G) (i : ι) :
    (groupHomology.functor k G n).map
      (DirectSum.lof ι (fun i => Rep k G) i (A i)) =
      (DirectSum.lof ι (fun i => ModuleCat k) i
        ((groupHomology.functor k G n).obj (A i))) := by
  sorry
