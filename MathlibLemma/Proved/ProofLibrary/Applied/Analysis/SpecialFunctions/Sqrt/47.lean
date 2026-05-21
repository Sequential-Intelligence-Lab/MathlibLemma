import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_comp (f : ℝ → ℝ) :
    Real.sqrt ∘ f = fun x => √(f x) := by
  have h_main : Real.sqrt ∘ f = fun x => √(f x) := by
    funext x
    -- Simplify both sides to show they are equal at every point x
    simp [Function.comp_apply]
    <;>
    simp_all [Real.sqrt_eq_iff_sq_eq]
    <;>
    ring_nf
    <;>
    norm_num
    <;>
    linarith
  
  exact h_main
