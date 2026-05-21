import Mathlib

lemma variance_add_le [IsFiniteMeasure μ] {Ω : Type*} {mΩ : MeasurableSpace Ω}
    (μ : Measure Ω) {X Y : Ω → ℝ}
    (hX : ProbabilityTheory.MemLp X 2 μ) (hY : ProbabilityTheory.MemLp Y 2 μ) :
    ProbabilityTheory.variance (X + Y) μ ≤
      2 * (ProbabilityTheory.variance X μ + ProbabilityTheory.variance Y μ) := by
  sorry
