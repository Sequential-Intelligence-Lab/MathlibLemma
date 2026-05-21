import Mathlib

lemma Lp.memLp_enorm_coe {α E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedAddCommGroup E] [ContinuousENorm E]
    (f : MeasureTheory.Lp E p μ) :
    MeasureTheory.MemLp (fun x => ‖f x‖ₑ) p μ := by
  sorry
