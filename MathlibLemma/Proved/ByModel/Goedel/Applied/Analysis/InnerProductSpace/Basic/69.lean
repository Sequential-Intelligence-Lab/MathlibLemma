import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma norm_inner_eq_sqrt_real_inner_self
    {E : Type*} [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y : E) :
    ‖(inner (𝕜 := ℝ) x y : ℝ)‖ = Real.sqrt ((inner (𝕜 := ℝ) x y : ℝ) ^ 2) := by
  have h₁ : ‖(inner (𝕜 := ℝ) x y : ℝ)‖ = |(inner (𝕜 := ℝ) x y : ℝ)| := by
    simp [Real.norm_eq_abs]
    <;>
    simp_all [InnerProductSpace]
    <;>
    norm_cast
  
  have h₂ : Real.sqrt ((inner (𝕜 := ℝ) x y : ℝ) ^ 2) = |(inner (𝕜 := ℝ) x y : ℝ)| := by
    rw [Real.sqrt_sq_eq_abs]
    <;>
    simp_all [InnerProductSpace]
    <;>
    norm_cast
  
  have h₃ : ‖(inner (𝕜 := ℝ) x y : ℝ)‖ = Real.sqrt ((inner (𝕜 := ℝ) x y : ℝ) ^ 2) := by
    rw [h₁]
    rw [h₂]
    <;>
    simp_all [InnerProductSpace]
    <;>
    norm_cast
  
  exact h₃