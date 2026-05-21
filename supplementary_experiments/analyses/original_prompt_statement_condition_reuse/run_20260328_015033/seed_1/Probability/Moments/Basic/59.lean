import Mathlib

open scoped Real
open ProbabilityTheory

/-! ### Brainstormed lemmas about `moment` -/

/-- Moment generating function is additive with respect to the measure. -/
lemma mgf_add_measure_nonneg
    {Ω : Type*} [m : MeasurableSpace Ω]
    (μ ν : Measure Ω) (X : Ω → ℝ) (t : ℝ)
    (hμ : Integrable (fun ω ↦ Real.exp (t * X ω)) μ)
    (hν : Integrable (fun ω ↦ Real.exp (t * X ω)) ν) :
    ProbabilityTheory.mgf X (μ + ν) t =
      ProbabilityTheory.mgf X μ t + ProbabilityTheory.mgf X ν t := by
  sorry