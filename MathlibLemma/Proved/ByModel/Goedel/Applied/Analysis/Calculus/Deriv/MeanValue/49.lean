import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma deriv_comp_mul {f : ℝ → ℝ} {g : ℝ → ℝ} {x : ℝ}
    (hf : HasDerivAt f (deriv f (g x)) (g x))
    (hg : HasDerivAt g (deriv g x) x) :
    HasDerivAt (fun t => f (g t)) (deriv f (g x) * deriv g x) x := by
  -- Apply the chain rule for derivatives
  have h : HasDerivAt (fun t : ℝ => f (g t)) (deriv f (g x) * deriv g x) x := by
    apply HasDerivAt.comp x hf hg
    <;>
    norm_num
  exact h