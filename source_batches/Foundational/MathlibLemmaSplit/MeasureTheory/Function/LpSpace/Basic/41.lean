import Mathlib

lemma Lp.memLp_compContinuous {α E F : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E] [NormedAddCommGroup F]
    {g : E → F} (hg : Continuous g) (g0 : g 0 = 0)
    {f : α → E} (hf : MeasureTheory.MemLp f p μ) :
    MeasureTheory.MemLp (fun x => g (f x)) p μ := by
  sorry
