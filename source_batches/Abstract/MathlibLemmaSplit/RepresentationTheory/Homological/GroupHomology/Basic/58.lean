import Mathlib

lemma groupHomology.groupHomology_strict_mono_of_nontrivial
    {k G : Type*} [CommRing k] [Group G] [Nontrivial G]
    (A : Rep k G) :
    StrictMono (fun n => Module.rank k (groupHomology.groupHomology (k:=k) (G:=G) A n)) := by
  sorry
