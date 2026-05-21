import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_mem_closure_image_Ici (x : ℝ) :
    √x ∈ closure (Real.sqrt '' Set.Ici 0) := by
  have h_main : √x ∈ Real.sqrt '' Set.Ici 0 := by
    by_cases hx : x ≥ 0
    · -- Case: x ≥ 0
      have h₁ : √x = Real.sqrt x := by
        simp [Real.sqrt_eq_zero_of_nonpos, hx]
        <;>
        (try norm_num) <;>
        (try linarith)
      rw [h₁]
      -- Since x ≥ 0, we can use x itself as the preimage
      refine' ⟨x, by exact hx, _⟩
      <;> simp
    · -- Case: x < 0
      have h₁ : √x = 0 := by
        rw [Real.sqrt_eq_zero_of_nonpos] <;> linarith
      rw [h₁]
      -- 0 is in the image because sqrt(0) = 0 and 0 ≥ 0
      refine' ⟨0, by norm_num, _⟩
      <;> simp [Real.sqrt_zero]
      <;> norm_num
  
  have h_final : √x ∈ closure (Real.sqrt '' Set.Ici 0) := by
    -- Since √x is in the set, it is trivially in the closure of the set.
    have h₂ : √x ∈ Real.sqrt '' Set.Ici 0 := h_main
    have h₃ : Real.sqrt '' Set.Ici 0 ⊆ closure (Real.sqrt '' Set.Ici 0) := by
      apply subset_closure
    -- Therefore, √x is in the closure of Real.sqrt '' Set.Ici 0.
    exact h₃ h₂
  
  exact h_final