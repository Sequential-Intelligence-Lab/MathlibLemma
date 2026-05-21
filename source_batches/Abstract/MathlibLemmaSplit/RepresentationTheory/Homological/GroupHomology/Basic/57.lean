import Mathlib

lemma groupHomology.groupHomology_monotone_in_degree
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) :
    MonoidHomClass (fun n : ℕ => groupHomology.groupHomology (k:=k) (G:=G) A n)
      (End (ModuleCat k)) := by
  sorry
