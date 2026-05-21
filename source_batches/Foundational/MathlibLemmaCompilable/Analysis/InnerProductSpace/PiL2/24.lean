import Mathlib

open scoped RealInnerProductSpace

variable {ι 𝕜 : Type*}
variable [RCLike 𝕜]
variable [Fintype ι]
variable [DecidableEq ι]

lemma OrthonormalBasis.norm_repr_symm
    (b : OrthonormalBasis ι 𝕜 (EuclideanSpace 𝕜 ι)) (x : EuclideanSpace 𝕜 ι) :
    ‖b.repr.symm x‖ = ‖x‖ := by
  sorry