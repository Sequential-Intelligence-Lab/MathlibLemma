import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- Uniform integrability of the family of tilted densities on compact subsets of the interior
    of the integrable exponential set. -/
lemma uniformIntegrable_tilted_on_compact
    (K : Set ℝ) (hKc : IsCompact K)
    (hK : K ⊆ interior (integrableExpSet X μ)) :
    UniformIntegrable (fun t ω ↦ Real.exp (t * X ω - cgf X μ t)) μ
      (𝓟 := {t | t ∈ K}) := by
  sorry
