import Mathlib

lemma groupHomology.groupHomology_exact_seq_short
    {k G : Type*} [CommRing k] [Group G]
    {A B C : Rep k G} (f : A ⟶ B) (g : B ⟶ C)
    (hfg : f ≫ g = 0) (h : ShortExact f g) (n : ℕ) :
    Nonempty (LongExactSequence
      (fun n => groupHomology.groupHomology (k:=k) (G:=G) A n)
      (fun n => groupHomology.groupHomology (k:=k) (G:=G) B n)
      (fun n => groupHomology.groupHomology (k:=k) (G:=G) C n)) := by
  sorry
