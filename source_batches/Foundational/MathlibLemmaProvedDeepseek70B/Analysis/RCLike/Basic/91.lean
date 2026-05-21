import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma RCLike.ofReal_comp_re (K : Type*) [RCLike K] :
    (fun z : K => (RCLike.re z : K)) = RCLike.ofReal ∘ RCLike.re := by
  ext z
  -- We need to show that for any z in K, (fun z => (RCLike.re z : K)) z = (RCLike.ofReal ∘ RCLike.re) z
  -- Simplify the expression using the definition of function composition
  simp [Function.comp_apply]
  -- The left-hand side is (RCLike.re z : K), which is the same as RCLike.ofReal (RCLike.re z) because RCLike.re z is already in K
  -- The right-hand side is RCLike.ofReal (RCLike.re z), which is the same as the left-hand side
  <;> rfl