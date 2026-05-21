import Mathlib

lemma RCLike.im_finsupp_sum {K : Type*} [RCLike K]
    {ι : Type*} {M : Type*} [Zero M] (f : ι →₀ M) (g : ι → M → K) :
    RCLike.im (f.sum fun a b => g a b) =
      f.sum fun a b => RCLike.im (g a b) := by
  classical
  -- Rewrite `Finsupp.sum` as a `Finset.sum` and use linearity of `RCLike.im`
  simpa [Finsupp.sum] using
    (RCLike.imCLM.toLinearMap.map_sum
      (s := f.support)
      (f := fun a => g a (f a)))
