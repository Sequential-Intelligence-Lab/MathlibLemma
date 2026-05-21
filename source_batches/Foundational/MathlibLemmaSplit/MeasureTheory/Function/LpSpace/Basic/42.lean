import Mathlib

lemma Lp.compContinuous_memLp {α E F : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup E] [NormedAddCommGroup F]
    {g : E → F} (hg : Continuous g) (g0 : g 0 = 0)
    (f : MeasureTheory.Lp E p μ) :
    MeasureTheory.MemLp (fun x => g (f x)) p μ := by
  sorry
