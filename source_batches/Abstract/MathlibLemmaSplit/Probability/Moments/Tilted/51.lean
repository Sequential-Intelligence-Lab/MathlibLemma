import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- If `X` has sub-gaussian tails, then the integrable exponential set is all of `ℝ`. -/
lemma integrableExpSet_univ_of_subGaussian
    (K : ℝ)
    (hKpos : 0 < K)
    (hSubG : ∀ t : ℝ, |t| ≤ (1 : ℝ) → mgf X μ t ≤ Real.exp (K^2 * t^2)) :
    integrableExpSet X μ = (⊤ : Set ℝ) := by
  sorry
