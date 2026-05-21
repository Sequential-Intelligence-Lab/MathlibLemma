import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- Law of large numbers in cgf form for empirical averages of i.i.d. variables. -/
lemma cgf_empirical_average_tendsto
    (Xn : ℕ → Ω → ℝ)
    (hIID : i.i.d Xn μ)
    (hExp : ∀ t ∈ Icc (-1 : ℝ) 1,
      Integrable (fun ω ↦ Real.exp (t * Xn 0 ω)) μ) :
    Tendsto (fun n ↦ cgf (fun ω ↦ (1 / (n+1)) * ∑ i in Finset.range (n+1), Xn i ω) μ t)
      atTop
      (𝓝 (cgf (Xn 0) μ (t / (n+1)))) := by
  sorry

/-
  More generic inequalities and existence lemmas connecting integrability and mgf/cgf.
-/
