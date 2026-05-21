import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- Convergence of cgfs implies convergence in distribution under suitable tightness assumptions. -/
lemma tendsto_inLaw_of_tendsto_cgf
    {Xn : ℕ → Ω → ℝ}
    (μn : ℕ → Measure Ω)
    (hcgf : ∀ t ∈ Ioo (-1 : ℝ) 1,
      Tendsto (fun n ↦ cgf (Xn n) (μn n) t) atTop (𝓝 (cgf X μ t)))
    (htight : Tight (fun n ↦ Measure.map (Xn n) (μn n))) :
    WeakConvergence (fun n ↦ Measure.map (Xn n) (μn n)) (Measure.map X μ) := by
  sorry
