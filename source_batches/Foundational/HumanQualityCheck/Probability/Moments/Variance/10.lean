import Mathlib

open MeasureTheory ProbabilityTheory

/--
This lemma requires `[IsProbabilityMeasure μ]`.
Without it, the expectation of a constant `c` is `c * μ(univ)`,
so the equivalence fails if the total measure is not 1.
-/
lemma evariance_eq_zero_iff_expectation_eq
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) {X : Ω → ℝ} (hX : AEMeasurable X μ) :
    ProbabilityTheory.evariance X μ = 0 ↔
      X =ᵐ[μ] fun _ => ∫ x, X x ∂μ := by
  sorry
