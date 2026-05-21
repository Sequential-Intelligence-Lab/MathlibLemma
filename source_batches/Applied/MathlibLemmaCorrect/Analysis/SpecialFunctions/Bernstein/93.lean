import Mathlib

-- 94. A lemma about uniform convergence of Bernstein approximations of trigonometric functions
lemma bernsteinApproximation_sin
    :
    Tendsto (fun n : ℕ =>
      bernsteinApproximation n (ContinuousMap.comp (ContinuousMap.realSin) ContinuousMap.subtypeVal))
      atTop
      (𝓝 (ContinuousMap.comp (ContinuousMap.realSin) ContinuousMap.subtypeVal)) := by
  sorry
