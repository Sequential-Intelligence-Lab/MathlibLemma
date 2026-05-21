import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- The cgf uniquely determines the law of `X` if the mgf is finite on a neighborhood of `0`. -/
lemma law_eq_of_cgf_eq
    (μX μY : Measure ℝ)
    (hX : ∀ t ∈ Ioo (-1 : ℝ) 1, ∫ x, Real.exp (t * x) ∂μX < ⊤)
    (hY : ∀ t ∈ Ioo (-1 : ℝ) 1, ∫ x, Real.exp (t * x) ∂μY < ⊤)
    (heq : ∀ t ∈ Ioo (-1 : ℝ) 1,
      cgf (fun x ↦ x) μX t = cgf (fun x ↦ x) μY t) :
    μX = μY := by
  sorry
