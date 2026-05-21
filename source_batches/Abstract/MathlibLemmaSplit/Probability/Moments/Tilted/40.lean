import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- Pushforward of a tilted measure by a measurable map. -/
lemma map_tilted (g : Ω → ℝ) (Y : Ω → E) (hY : Measurable Y) :
    Measure.map Y (μ.tilted (t * g ·))
      = (Measure.tilted (Measure.map Y μ) (t * (fun y ↦ ∫⁻ ω in {ω | Y ω = y}, ENNReal.ofReal (g ω) ∂μ) ·)) := by
  sorry
