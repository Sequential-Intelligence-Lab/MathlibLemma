import Mathlib

/-- In a normed group, a series whose partial sums form a Cauchy sequence is summable. -/
lemma Summable_of_cauchySeq_partial_sums {G : Type*} [NormedGroup G]
    (a : ℕ → G) (h : CauchySeq fun n => ∑ i in Finset.range n, a i) :
    Summable a := by
  sorry
