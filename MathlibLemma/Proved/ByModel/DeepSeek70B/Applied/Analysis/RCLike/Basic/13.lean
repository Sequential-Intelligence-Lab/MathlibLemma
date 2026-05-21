import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma RCLike.im_neg (K : Type*) [RCLike K] (z : K) :
    RCLike.im (-z) = - RCLike.im z := by
  -- Simplify the expression using the properties of the imaginary part and negation.
  simp [RCLike.im, Complex.ext_iff, neg_add, neg_mul, neg_neg]
  -- Use the ring tactic to simplify the algebraic expressions.
  <;> ring
  -- Use the ring_nf tactic to normalize the algebraic expressions.
  <;> ring_nf
  -- Use the simp_all tactic to simplify all expressions and conclude the proof.
  <;> simp_all