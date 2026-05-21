import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma differentiable_bernstein_in_x
    (n k : ℕ) :
    Differentiable ℝ fun x : ℝ =>
      (n.choose k : ℝ) * x ^ k * (1 - x) ^ (n - k) := by
  have h1 : Differentiable ℝ (fun x : ℝ => (x : ℝ)) := by
    apply differentiable_id
  
  have h2 : Differentiable ℝ (fun x : ℝ => (x : ℝ) ^ k) := by
    have h2₁ : Differentiable ℝ (fun x : ℝ => (x : ℝ)) := h1
    exact h2₁.pow k
  
  have h3 : Differentiable ℝ (fun x : ℝ => (1 : ℝ) - x) := by
    have h3₁ : Differentiable ℝ (fun x : ℝ => (x : ℝ)) := h1
    have h3₂ : Differentiable ℝ (fun x : ℝ => (1 : ℝ)) := differentiable_const _
    -- Subtract the identity function from the constant function 1
    exact h3₂.sub h3₁
  
  have h4 : Differentiable ℝ (fun x : ℝ => ((1 : ℝ) - x) ^ (n - k)) := by
    have h4₁ : Differentiable ℝ (fun x : ℝ => (1 : ℝ) - x) := h3
    -- Use the fact that the power of a differentiable function is differentiable
    exact h4₁.pow (n - k)
  
  have h5 : Differentiable ℝ (fun x : ℝ => (x : ℝ) ^ k * ((1 : ℝ) - x) ^ (n - k)) := by
    have h5₁ : Differentiable ℝ (fun x : ℝ => (x : ℝ) ^ k) := h2
    have h5₂ : Differentiable ℝ (fun x : ℝ => ((1 : ℝ) - x) ^ (n - k)) := h4
    -- Use the product rule for differentiation
    exact h5₁.mul h5₂
  
  have h6 : Differentiable ℝ (fun x : ℝ => (n.choose k : ℝ) * ((x : ℝ) ^ k * ((1 : ℝ) - x) ^ (n - k))) := by
    have h6₁ : Differentiable ℝ (fun x : ℝ => (n.choose k : ℝ)) := differentiable_const _
    have h6₂ : Differentiable ℝ (fun x : ℝ => (x : ℝ) ^ k * ((1 : ℝ) - x) ^ (n - k)) := h5
    -- Use the product rule for differentiation
    have h6₃ : Differentiable ℝ (fun x : ℝ => (n.choose k : ℝ) * ((x : ℝ) ^ k * ((1 : ℝ) - x) ^ (n - k))) := by
      apply Differentiable.mul h6₁ h6₂
    exact h6₃
  
  have h7 : Differentiable ℝ (fun x : ℝ => (n.choose k : ℝ) * x ^ k * (1 - x) ^ (n - k)) := by
    have h7₁ : Differentiable ℝ (fun x : ℝ => (n.choose k : ℝ) * ((x : ℝ) ^ k * ((1 : ℝ) - x) ^ (n - k))) := h6
    -- Note that (n.choose k : ℝ) * x ^ k * (1 - x) ^ (n - k) is the same as (n.choose k : ℝ) * (x ^ k * (1 - x) ^ (n - k))
    -- because multiplication is left-associative in Lean.
    have h7₂ : (fun x : ℝ => (n.choose k : ℝ) * x ^ k * (1 - x) ^ (n - k)) = (fun x : ℝ => (n.choose k : ℝ) * ((x : ℝ) ^ k * ((1 : ℝ) - x) ^ (n - k))) := by
      funext x
      ring_nf
      <;> simp [mul_assoc]
      <;> norm_num
      <;> ring_nf
    rw [h7₂]
    exact h7₁
  
  exact h7