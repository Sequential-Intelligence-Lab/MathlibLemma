import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- The empirical mgf converges almost surely to the true mgf under i.i.d. sampling. -/
lemma empirical_mgf_tendsto_ae
    {Ωs : Type*} [Fintype Ωs]
    (Xs : Ωs → Ω → ℝ)
    (hIID : ∀ i j, i ≠ j → IndepFun (Xs i) (Xs j) μ)
    (hIdent : ∀ i, Xs i =ᵐ[μ] X)
    (hExp : Integrable (fun ω ↦ Real.exp (t * X ω)) μ) :
    (∫ ω, (1 / (Fintype.card Ωs : ℝ)) *
        ∑ i, Real.exp (t * Xs i ω) ∂μ)
        →[atTop] mgf X μ t := by
  sorry
