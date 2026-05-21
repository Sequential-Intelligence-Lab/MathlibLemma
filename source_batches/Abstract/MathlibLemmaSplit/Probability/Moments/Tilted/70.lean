import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- If `cgf X μ` is finite in a neighborhood of zero and analytic, then `X` is uniquely determined
    (up to a.s. equality) by `cgf`. -/
lemma ae_eq_of_cgf_eq
    (Y : Ω → ℝ)
    (hX0 : 0 ∈ interior (integrableExpSet X μ))
    (hY0 : 0 ∈ interior (integrableExpSet Y μ))
    (hEq : ∀ᶠ t in 𝓝 (0 : ℝ), cgf X μ t = cgf Y μ t) :
    X =ᵐ[μ] Y := by
  sorry
