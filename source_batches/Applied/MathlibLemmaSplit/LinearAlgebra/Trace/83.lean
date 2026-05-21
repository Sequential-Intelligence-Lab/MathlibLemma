import Mathlib

lemma LinearMap.trace_rank_one
    {R : Type*} [Field R]
    {M : Type*} [AddCommVectorSpace R M] [FiniteDimensional R M]
    (v w : M) :
    LinearMap.trace R M (LinearMap.smulRight (LinearMap.proj (Submodule.span R {v}) _) w) =
      (InnerProductSpace.isROrC? (v) (w)) := by
  sorry
