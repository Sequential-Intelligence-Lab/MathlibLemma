import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma RCLike.ofReal_comp_im (K : Type*) [RCLike K] :
    (fun z : K => (RCLike.im z : K)) = RCLike.ofReal ∘ RCLike.im := by
  have h_main : (fun z : K => (RCLike.im z : K)) = RCLike.ofReal ∘ RCLike.im := by
    funext z
    simp [Function.comp_apply]
    <;>
    (try norm_cast) <;>
    (try simp_all [RCLike.ofReal_im]) <;>
    (try simp_all [RCLike.ofReal_re]) <;>
    (try ring_nf) <;>
    (try norm_num) <;>
    (try linarith)
    <;>
    simp_all [Coe]
    <;>
    norm_cast
    <;>
    simp_all [RCLike.ofReal_im]
    <;>
    simp_all [RCLike.ofReal_re]
    <;>
    ring_nf
    <;>
    norm_num
    <;>
    linarith
  exact h_main