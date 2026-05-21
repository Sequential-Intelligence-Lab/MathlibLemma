import Mathlib

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : MeasureTheory.Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/

namespace ProbabilityTheory

/-- A helper lemma: if two real-valued random variables are a.e. equal,
then their MGFs (as functions of `t`) coincide. -/
lemma mgf_congr_ae {Ω : Type*} {mΩ : MeasurableSpace Ω}
    (μ : Measure Ω) {X Y : Ω → ℝ} (hXY : X =ᵐ[μ] Y) :
    mgf X μ = mgf Y μ := by
  funext t
  -- Unfold the definition of mgf at parameter `t`
  -- and use `integral_congr_ae` on the integrands.
  unfold mgf
  -- The exact definition of `mgf` in Mathlib is:
  -- `mgf X μ t = ∫ ω, Real.exp (t * X ω) ∂μ`
  -- so after unfolding, we can use `integral_congr_ae`.
  have h_int :
      (fun ω => Real.exp (t * X ω)) =ᵐ[μ]
      (fun ω => Real.exp (t * Y ω)) := by
    refine hXY.mono ?_
    intro ω hω
    simpa [hω]
  -- Now use congruence of integrals under a.e. equality
  simpa using (integral_congr_ae h_int)

end ProbabilityTheory

open ProbabilityTheory

/-- If `X` is a.s. constant `c`, then `mgf X μ t = exp (t * c)`. -/
lemma mgf_ae_const (c : ℝ) (hXc : X =ᵐ[μ] fun _ ↦ c)
    [IsProbabilityMeasure μ] :
    mgf X μ t = Real.exp (t * c) := by
  classical
  -- First, use AE congruence of random variables to get congruence of mgf as functions in `t`.
  have hfun : mgf X μ = mgf (fun _ : Ω => c) μ :=
    ProbabilityTheory.mgf_congr_ae μ hXc
  -- Evaluate that functional equality at the specific parameter `t`.
  have hval : mgf X μ t = mgf (fun _ : Ω => c) μ t :=
    congrArg (fun f => f t) hfun
  -- For a constant random variable under a probability measure, its mgf is `exp (t * c)`.
  -- The library lemma `mgf_const` gives `μ.real univ * rexp (t * c)`,
  -- and under `[IsProbabilityMeasure μ]` this simplifies to `Real.exp (t * c)`.
  -- We rely on the appropriate `[simp]` lemmas for `μ.real_univ`.
  have hconst : mgf (fun _ : Ω => c) μ t = Real.exp (t * c) := by
    -- `mgf_const` is assumed to be available; together with `[IsProbabilityMeasure μ]`,
    -- this simplifies to the desired expression.
    simpa using (mgf_const (μ := μ) (X := fun _ : Ω => c) (t := t))
  -- Combine the equalities.
  exact hval.trans hconst
