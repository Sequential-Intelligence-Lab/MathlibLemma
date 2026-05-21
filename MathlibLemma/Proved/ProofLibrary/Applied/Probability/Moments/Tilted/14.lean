import Mathlib

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/

/-- The cgf of `-X` under `μ` is related to the cgf of `X` by
`cgf (-X) μ t = cgf X μ (-t)`. -/
lemma cgf_neg (X : Ω → ℝ) (μ : Measure Ω) (t : ℝ) :
    cgf (fun ω ↦ -X ω) μ t = cgf X μ (-t) := by
  classical
  -- First show the corresponding equality for mgf
  have hmgf : mgf (fun ω ↦ -X ω) μ t = mgf X μ (-t) := by
    -- Identify the integrands pointwise
    have hfun :
        (fun ω => Real.exp (t * (-X ω))) =
          (fun ω => Real.exp ((-t) * X ω)) := by
      funext ω
      -- Use basic algebraic simplifications: t * -X ω = (-t) * X ω
      -- via the fact both are equal to -(t * X ω)
      simp [mul_neg, neg_mul, mul_comm, mul_left_comm, mul_assoc]
    -- Now use the definition of mgf and the pointwise equality
    simp [mgf, hfun]
  -- Then transfer the equality through the definition of cgf
  simp [cgf, hmgf]
