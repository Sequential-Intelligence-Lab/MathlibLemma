import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_uniformContinuousOn_Icc (a b : ℝ) (h : 0 ≤ a) :
    UniformContinuousOn Real.sqrt (Set.Icc a b) := by
  have h_main : UniformContinuousOn Real.sqrt (Set.Icc a b) := by
    by_cases h₁ : a ≤ b
    · -- Case: a ≤ b
      have h₂ : IsCompact (Set.Icc a b) := isCompact_Icc
      have h₃ : ContinuousOn Real.sqrt (Set.Icc a b) := by
        apply ContinuousOn.mono (ContinuousOn.sqrt continuousOn_id)
        intro x hx
        -- Prove that [a, b] ⊆ [0, ∞)
        have h₄ : a ≤ x := hx.1
        have h₅ : x ≤ b := hx.2
        have h₆ : 0 ≤ x := by linarith
        exact h₆
      -- Use Heine-Cantor theorem
      exact h₂.uniformContinuousOn_of_continuous h₃
    · -- Case: a > b
      have h₂ : Set.Icc a b = ∅ := by
        apply Set.eq_empty_of_forall_not_mem
        intro x hx
        have h₃ : a ≤ x := hx.1
        have h₄ : x ≤ b := hx.2
        have h₅ : a > b := by linarith
        linarith
      rw [h₂]
      -- Prove that the empty set is uniformly continuous
      refine' Metric.uniformContinuousOn_iff.mpr fun ε εpos => ⟨1, by norm_num, _⟩
      intro x hx y hy hxy
      exfalso
      simp_all
  exact h_main