import Mathlib

lemma RCLike.re_sum {K : Type*} [RCLike K] {ι : Type*} (s : Finset ι) (f : ι → K) :
    RCLike.re (∑ i ∈ s, f i) = ∑ i ∈ s, RCLike.re (f i) := by
  -- `RCLike.realPart` is an `AddMonoidHom K ℝ` whose value is `RCLike.re`.
  -- Use the general `map_sum` lemma for additive homomorphisms.
  simpa using (RCLike.realPart.map_sum (fun i => f i) s)

lemma RCLike.realPart_sum {K : Type*} [RCLike K] {ι : Type*} (s : Finset ι) (f : ι → K) :
    RCLike.re (Finset.sum (s := s) (fun i => f i)) =
      Finset.sum (s := s) (fun i => RCLike.re (f i)) := by
  -- This is just `RCLike.re_sum` with the sum written using `Finset.sum` notation.
  -- The two notations are definitional equal, so `simpa` suffices.
  simpa using (RCLike.re_sum (s := s) (f := f))