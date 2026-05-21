import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma RCLike.normSq_eq_mul_conj (K : Type*) [RCLike K] (z : K) :
    (RCLike.normSq z : K) = z * star z := by
  have h3 : (RCLike.normSq z : K) = z * star z := by
    apply RCLike.ext_iff.2
    constructor
    · -- Real part
      simp [pow_two, RCLike.normSq_apply, mul_add, add_mul, pow_two, mul_comm]
      all_goals ring_nf
    · -- Imaginary part
      simp [pow_two, RCLike.normSq_apply, mul_add, add_mul, pow_two, mul_comm]
      all_goals ring_nf
  exact h3
