import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma exists_cIn_Ioc_with_deriv_eq_zero {f : ℝ → ℝ} {a b : ℝ}
    (hfc : ContinuousOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioc a b))
    (hneq : f a = f b) (hab : a < b) :
    ∃ c ∈ Set.Ioc a b, deriv f c = 0 := by
  have h_subset : Set.Ioo a b ⊆ Set.Ioc a b := by
    intro x hx
    simp only [Set.mem_Ioo, Set.mem_Ioc] at hx ⊢
    exact ⟨by linarith [hx.1], by linarith [hx.2]⟩
  
  have h_diff_on_open : DifferentiableOn ℝ f (Set.Ioo a b) := by
    apply DifferentiableOn.mono hfd h_subset
  
  have h_main : ∃ c ∈ Set.Ioo a b, deriv f c = 0 := by
    have h1 : ∃ c ∈ Set.Ioo a b, deriv f c = 0 := by
      -- Apply Rolle's Theorem to find a point where the derivative is zero
      have h2 : ∃ c ∈ Set.Ioo a b, deriv f c = 0 := by
        apply exists_deriv_eq_zero _ _ _
        <;> simp_all [hab, hneq]
        <;>
          (try norm_num) <;>
          (try linarith) <;>
          (try exact hfc) <;>
          (try exact h_diff_on_open)
        <;>
          (try
            {
              -- Prove that f is continuous on [a, b]
              exact hfc
            }) <;>
          (try
            {
              -- Prove that f is differentiable on (a, b)
              exact h_diff_on_open
            }) <;>
          (try
            {
              -- Prove that f(a) = f(b)
              linarith
            })
      exact h2
    exact h1
  
  have h_final : ∃ c ∈ Set.Ioc a b, deriv f c = 0 := by
    obtain ⟨c, hc, hc'⟩ := h_main
    refine' ⟨c, _, hc'⟩
    -- Since c is in the open interval (a, b), it is also in the half-open interval (a, b]
    have h₁ : a < c := hc.1
    have h₂ : c < b := hc.2
    exact ⟨h₁, le_of_lt h₂⟩
  
  exact h_final
