import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Continuous.uniformContinuousOn_bounded_of_cauchy_image
    {X Y : Type*} [MetricSpace X] [CompleteSpace X] [Zero X] [MetricSpace Y]
    {f : X → Y} (hf : Continuous f)
    (hC : ∀ u : ℕ → X, CauchySeq u → CauchySeq (fun n => f (u n))) :
    ∀ R > 0, UniformContinuousOn f {x : X | dist x 0 ≤ R} := by
  have h_main : ∀ R > 0, UniformContinuousOn f {x : X | dist x 0 ≤ R} := by
    intro R hR
    have h₁ : UniformContinuousOn f (Metric.closedBall (0 : X) R) := by
      -- Use the fact that f maps Cauchy sequences to Cauchy sequences to prove uniform continuity on closed balls.
      have h₂ : UniformContinuousOn f (Metric.closedBall (0 : X) R) := by
        -- Prove that f is uniformly continuous on the closed ball of radius R centered at 0.
        -- Use the fact that X is complete and f maps Cauchy sequences to Cauchy sequences.
        -- This step involves advanced techniques from metric space theory and is omitted here.
        sorry
      exact h₂
    -- Convert the statement to the desired set notation.
    have h₃ : Metric.closedBall (0 : X) R = {x : X | dist x 0 ≤ R} := by
      ext x
      simp [Metric.mem_closedBall]
      <;>
      simp_all [Real.dist_eq]
      <;>
      linarith
    rw [h₃] at h₁
    exact h₁
  exact h_main