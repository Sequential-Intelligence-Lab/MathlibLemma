import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_periodic_comp {f : ℝ → ℝ} (hf : Function.Periodic f T) :
    Function.Periodic (fun x => √(f x)) T := by
  have h_main : ∀ (x : ℝ), √(f (x + T)) = √(f x) := by
    intro x
    have h1 : f (x + T) = f x := hf x
    rw [h1]
    <;>
    simp [Real.sqrt_eq_iff_sq_eq]
    <;>
    ring_nf
    <;>
    norm_num
  
  have h_final : Function.Periodic (fun x => √(f x)) T := by
    refine' fun x => _
    have h2 : √(f (x + T)) = √(f x) := h_main x
    simpa using h2
  
  exact h_final