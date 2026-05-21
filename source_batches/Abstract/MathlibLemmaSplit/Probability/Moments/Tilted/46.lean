import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- Martingale property of the likelihood ratio process associated to the tilt. -/
lemma martingale_likelihood_ratio
    (F : ℕ → MeasurableSpace Ω)
    (hF : ∀ n, F n ≤ mΩ)
    (hF_mono : Monotone F)
    (Xn : ℕ → Ω → ℝ)
    (hXn : ∀ n, F n.Measurable (Xn n))
    (hExp : ∀ n, Integrable (fun ω ↦ exp (t * Xn n ω)) μ) :
    Martingale (fun n ω ↦ (∫ x, Real.exp (t * Xn n x) ∂μ)⁻¹ * Real.exp (t * Xn n ω)) F μ := by
  sorry
