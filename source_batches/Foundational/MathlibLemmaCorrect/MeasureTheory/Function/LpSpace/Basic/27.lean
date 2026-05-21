import Mathlib

lemma Lp.memLp_norm_coe {α E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E]
    (f : MeasureTheory.Lp E p μ) :
    MeasureTheory.MemLp (fun x => ‖f x‖) p μ := by
  sorry
