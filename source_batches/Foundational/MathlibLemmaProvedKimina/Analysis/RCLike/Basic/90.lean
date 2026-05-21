import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma RCLike.im_comp_ofReal (K : Type*) [RCLike K] :
    RCLike.im ∘ (fun x : ℝ => (x : K)) = fun _ => (0 : ℝ) := by
  funext x
  have h1 : RCLike.im ((x : K)) = (0 : ℝ) := by
    have h2 : (x : K) = RCLike.ofReal (K := K) x := by
      simp
    rw [h2]
    apply RCLike.ofReal_im
  simpa using h1