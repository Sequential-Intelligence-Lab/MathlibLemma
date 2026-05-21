import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- A version of Hölder's inequality that bounds the mgf of a sum of correlated random variables. -/
lemma mgf_sum_le_of_corr_bound
    (X Y : Ω → ℝ)
    (hX : t ∈ integrableExpSet X μ)
    (hY : t ∈ integrableExpSet Y μ)
    (hCov : |Covar X Y μ| ≤ C) :
    mgf (fun ω ↦ X ω + Y ω) μ t
      ≤ mgf X μ t * mgf Y μ t * Real.exp (C * t^2) := by
  sorry
