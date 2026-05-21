import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- A uniform bound on `cgf` for bounded random variables. -/
lemma cgf_bound_of_bdd
    (hX : ∀ᵐ ω ∂μ, |X ω| ≤ M)
    (hM : 0 ≤ M) :
    |cgf X μ t| ≤ |t| * M := by
  sorry
