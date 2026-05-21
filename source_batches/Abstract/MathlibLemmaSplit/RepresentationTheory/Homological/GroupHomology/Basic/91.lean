import Mathlib

lemma groupHomology.groupHomologyIsoTor_longExact_sequence
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    (A : Rep k G) :
    Nonempty (LongExactSequence
      (fun n => groupHomology.groupHomology (k:=k) (G:=G) A n)
      (fun n => ((Rep.Tor k G n).obj A).obj (Rep.trivial k G k))
      (fun n => 0)) := by
  sorry
