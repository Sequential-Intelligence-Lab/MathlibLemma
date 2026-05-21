import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem HilbertBasis.repr_apply_orthogonal_sum
    {ι 𝕜 : Type*} [DecidableEq ι] [RCLike 𝕜]
    (E : Type*) [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    (b : HilbertBasis ι 𝕜 E) (x : ℓ²(ι, 𝕜)) :
    b.repr (b.repr.symm x) = x := by
  have h₁ : b.repr (b.repr.symm x) = x := by
    -- Use the property of the inverse of a linear equivalence
    apply LinearEquiv.apply_symm_apply
    <;> simp_all [HilbertBasis.repr]
    <;>
    (try aesop)
    <;>
    (try simp_all [LinearEquiv.apply_symm_apply])
    <;>
    (try norm_num)
    <;>
    (try ring)
    <;>
    (try field_simp)
    <;>
    (try linarith)
  
  apply h₁