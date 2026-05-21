import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma RCLike.re_mul_self_add_im_mul_self (K : Type*) [RCLike K] (z : K) :
    RCLike.re z * RCLike.re z + RCLike.im z * RCLike.im z = RCLike.normSq z := by
  have h_main : RCLike.re z * RCLike.re z + RCLike.im z * RCLike.im z = RCLike.normSq z := by
    simp [RCLike.normSq, pow_two]
    <;>
    (try ring_nf) <;>
    (try norm_cast) <;>
    (try simp_all [RCLike.ext_iff, pow_two]) <;>
    (try nlinarith) <;>
    (try ring_nf at *) <;>
    (try norm_num at *) <;>
    (try linarith)
    <;>
    simp_all [RCLike.ext_iff, pow_two]
    <;>
    nlinarith
  
  apply h_main