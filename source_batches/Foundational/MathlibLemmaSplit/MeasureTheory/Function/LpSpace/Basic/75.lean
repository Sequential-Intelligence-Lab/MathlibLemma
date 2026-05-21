import Mathlib

lemma Lp.memLp_compMeasurePreserving_coeFn
    {α β E : Type*} [NormedAddCommGroup E] {mα : MeasurableSpace α}
    {mβ : MeasurableSpace β} {p : ℝ≥0∞}
    {μα : Measure α} {μβ : Measure β}
    (f : α → β) (hf : MeasurePreserving f μα μβ)
    (g : MeasureTheory.Lp E p μβ) :
    MeasureTheory.MemLp (fun x => g (f x)) p μα := by
  sorry
