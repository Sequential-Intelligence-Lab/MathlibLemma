import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma RCLike.im_comp_ofReal (K : Type*) [RCLike K] :
    RCLike.im ∘ (fun x : ℝ => (x : K)) = fun _ => (0 : ℝ) := by
  have h_main : ∀ (x : ℝ), (RCLike.im ∘ (fun x : ℝ => (x : K))) x = (0 : ℝ) := by
    intro x
    have h₁ : (RCLike.im ∘ (fun x : ℝ => (x : K))) x = RCLike.im (x : K) := by
      simp [Function.comp_apply]
    rw [h₁]
    have h₂ : RCLike.im (x : K) = 0 := by
      -- Use the property that the imaginary part of the coercion of a real number is zero.
      have h₃ : RCLike.im (x : K) = 0 := by
        -- Use the fact that the coercion from ℝ to K is RCLike.ofReal and the imaginary part of RCLike.ofReal x is zero.
        simpa [RCLike.ext_iff] using RCLike.im_coe x
      exact h₃
    rw [h₂]
  
  have h_final : RCLike.im ∘ (fun x : ℝ => (x : K)) = fun _ => (0 : ℝ) := by
    funext x
    apply h_main
  
  exact h_final