import Mathlib

open scoped BigOperators

lemma RCLike.im_sum {K : Type*} [RCLike K] {ι : Type*} [DecidableEq ι]
    (s : Finset ι) (f : ι → K) :
    RCLike.im (∑ i ∈ s, f i) = ∑ i ∈ s, RCLike.im (f i) := by
  classical
  -- `map_sum` for the additive monoid hom `RCLike.im : K →+ℝ ℝ`
  simpa using
    (map_sum (RCLike.im : K →+ℝ ℝ) (fun i => f i) s)
