import Mathlib

lemma RCLike.re_prod {K : Type*} [RCLike K] {ι : Type*} (s : Finset ι) (f : ι → K) :
    RCLike.re (∏ i in s, f i) =
      (∑ i in s, RCLike.re (f i)) - (∑ i in s, RCLike.im (f i)) := by
  sorry
