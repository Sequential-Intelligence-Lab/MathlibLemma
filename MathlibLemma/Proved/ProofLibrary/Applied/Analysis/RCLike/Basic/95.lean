import Mathlib

lemma RCLike.re_sum {K : Type*} [RCLike K] {ι : Type*} (s : Finset ι) (f : ι → K) :
    RCLike.re (∑ i ∈ s, f i) = ∑ i ∈ s, RCLike.re (f i) := by
  classical
  -- Use the fact that the continuous linear map `RCLike.reCLM` commutes with sums
  simpa using
    (RCLike.reCLM : K →L[ℝ] ℝ).map_sum (s := s) (f := fun i => f i)

lemma RCLike.realPart_sum {K : Type*} [RCLike K] {ι : Type*} (s : Finset ι) (f : ι → K) :
    RCLike.re (Finset.sum (s := s) (fun i => f i)) =
      Finset.sum (s := s) (fun i => RCLike.re (f i)) := by
  -- This is just the same statement as `RCLike.re_sum` with expanded notation
  simpa using
    (RCLike.re_sum (s := s) (f := f))
