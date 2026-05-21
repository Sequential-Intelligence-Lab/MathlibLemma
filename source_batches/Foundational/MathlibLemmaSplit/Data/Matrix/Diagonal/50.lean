import Mathlib

lemma diagonal_finset_sum [AddZeroClass α] [DecidableEq n]
    (s : Finset ι) (f : ι → n → α) :
    diagonal (fun i => ∑ j in s, f j i) =
      ∑ j in s, diagonal (f j) := by
  sorry
