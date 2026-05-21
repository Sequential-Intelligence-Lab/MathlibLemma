import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- Hoeffding's lemma: sub-gaussian bound for bounded random variables using `cgf`. -/
lemma hoeffding_lemma
    (a b : ℝ)
    (horder : a ≤ b)
    (hX : ∀ᵐ ω ∂μ, a ≤ X ω ∧ X ω ≤ b) :
    cgf (fun ω ↦ X ω - (a + b)/2) μ t ≤ t^2 * (b - a)^2 / 8 := by
  sorry
