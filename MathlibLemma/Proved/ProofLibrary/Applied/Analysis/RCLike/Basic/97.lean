import Mathlib

lemma RCLike.re_finsupp_sum {K : Type*} [RCLike K]
    {ι : Type*} {M : Type*} [Zero M] (f : ι →₀ M) (g : ι → M → K) :
    RCLike.re (f.sum fun a b => g a b) =
      f.sum fun a b => RCLike.re (g a b) := by
  classical
  -- Expand `Finsupp.sum` on both sides and use `map_sum` for the additive hom `RCLike.re`
  simpa [Finsupp.sum] using
    (map_sum RCLike.re (fun a : ι => g a (f a)) f.support)
