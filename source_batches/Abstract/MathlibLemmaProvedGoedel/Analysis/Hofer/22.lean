import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Continuous.locally_bounded_of_bounded_on_compaks
    {f : ℝ → ℝ} (hf : Continuous f)
    (hK : ∀ K : Set ℝ, IsCompact K → ∃ M, ∀ x ∈ K, |f x| ≤ M) :
    ∀ x, ∃ r > 0, ∃ M, ∀ y, |y - x| ≤ r → |f y| ≤ M := by
  have h_main : ∀ (x : ℝ), ∃ (r : ℝ), r > 0 ∧ ∃ (M : ℝ), ∀ (y : ℝ), |y - x| ≤ r → |f y| ≤ M := by
    intro x
    -- Choose r = 1
    have h₁ : (1 : ℝ) > 0 := by norm_num
    -- Define the compact set K as the closed ball around x with radius 1
    have h₂ : IsCompact {y : ℝ | |y - x| ≤ 1} := by
      -- The closed ball in ℝ is compact
      have h₃ : IsCompact {y : ℝ | |y - x| ≤ 1} := by
        -- Use the fact that closed balls in metric spaces are compact
        apply isCompact_closedBall
      exact h₃
    -- Obtain M from the hypothesis hK
    have h₃ : ∃ M, ∀ (y : ℝ), y ∈ {y : ℝ | |y - x| ≤ 1} → |f y| ≤ M := by
      obtain ⟨M, hM⟩ := hK {y : ℝ | |y - x| ≤ 1} h₂
      refine' ⟨M, _⟩
      intro y hy
      exact hM y hy
    -- Extract M and use it to bound f(y) for |y - x| ≤ 1
    obtain ⟨M, hM⟩ := h₃
    refine' ⟨1, by norm_num, M, _⟩
    intro y hy
    have h₄ : y ∈ {y : ℝ | |y - x| ≤ 1} := by
      -- Show that y is in the closed ball
      exact hy
    -- Use the bound M obtained from hK
    have h₅ : |f y| ≤ M := hM y h₄
    exact h₅
  
  intro x
  obtain ⟨r, hr_pos, M, hM⟩ := h_main x
  refine' ⟨r, hr_pos, M, _⟩
  intro y hy
  exact hM y hy