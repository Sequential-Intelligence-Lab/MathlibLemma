import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma RCLike.ofReal_comp_re (K : Type*) [RCLike K] :
    (fun z : K => (RCLike.re z : K)) = RCLike.ofReal ∘ RCLike.re := by
  have h_main : (fun z : K => (RCLike.re z : K)) = RCLike.ofReal ∘ RCLike.re := by
    funext z
    -- Simplify the expression (RCLike.re z : K) using the coercion definition
    simp [RCLike.ofReal_re]
    <;>
    simp_all [Function.comp_apply]
    <;>
    norm_cast
    <;>
    simp_all [RCLike.ofReal_re]
    <;>
    rfl
  
  apply h_main
