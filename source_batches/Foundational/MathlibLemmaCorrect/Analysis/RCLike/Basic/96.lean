import Mathlib

lemma RCLike.im_sum {K : Type*} [RCLike K] {ι : Type*} (s : Finset ι) (f : ι → K) :
    RCLike.im (∑ i in s, f i) = ∑ i in s, RCLike.im (f i) := by
  sorry
