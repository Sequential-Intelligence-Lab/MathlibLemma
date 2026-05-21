import Mathlib

lemma RCLike.im_prod {K : Type*} [RCLike K] {ι : Type*} (s : Finset ι) (f : ι → K) :
    RCLike.im (∏ i in s, f i) =
      (∑ i in s, RCLike.im (f i)) + (∑ i in s, RCLike.re (f i)) := by
  sorry
