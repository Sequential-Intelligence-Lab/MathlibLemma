import Mathlib

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/

/-- The mean under the tilted measure can be expressed as a ratio of expectations. -/
lemma integral_tilted_ratio
    (ht : Integrable (fun ω ↦ Real.exp (t * X ω)) μ)
    (hX : Integrable (fun ω ↦ X ω * Real.exp (t * X ω)) μ) :
    (∫ ω, X ω ∂(μ.tilted (fun ω ↦ t * X ω)))
      = (∫ ω, X ω * Real.exp (t * X ω) ∂μ) /
        (∫ ω, Real.exp (t * X ω) ∂μ) := by
  classical
  -- Rewrite the tilted integral using the density formula.
  have htilt :
      (∫ ω, X ω ∂(μ.tilted (fun ω ↦ t * X ω))) =
        ∫ ω, (Real.exp (t * X ω) / (∫ x, Real.exp (t * X x) ∂μ)) * X ω ∂μ := by
    simpa [MeasureTheory.integral_tilted, smul_eq_mul, mul_assoc, mul_left_comm, mul_comm]
      using
        (MeasureTheory.integral_tilted (μ := μ) (f := fun ω ↦ t * X ω) (g := fun ω ↦ X ω))
  -- Turn the pointwise product into the desired numerator, then pull the constant denominator out.
  calc
    (∫ ω, X ω ∂(μ.tilted (fun ω ↦ t * X ω)))
        = ∫ ω, (Real.exp (t * X ω) / (∫ x, Real.exp (t * X x) ∂μ)) * X ω ∂μ :=
          htilt
    _ = ∫ ω, (X ω * Real.exp (t * X ω)) / (∫ x, Real.exp (t * X x) ∂μ) ∂μ := by
          simp [div_eq_mul_inv, mul_assoc, mul_left_comm, mul_comm]
    _ = (∫ ω, X ω * Real.exp (t * X ω) ∂μ) / (∫ x, Real.exp (t * X x) ∂μ) := by
          simp [div_eq_mul_inv, integral_mul_const]
