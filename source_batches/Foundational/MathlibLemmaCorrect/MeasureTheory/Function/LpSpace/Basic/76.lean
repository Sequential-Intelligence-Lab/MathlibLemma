import Mathlib

lemma Lp.compMeasurePreserving_compLp
    {α β E : Type*} [NormedAddCommGroup E]
    {mα : MeasurableSpace α} {mβ : MeasurableSpace β}
    {p : ℝ≥0∞} {μα : Measure α} {μβ : Measure β}
    (f : α → β) (hf : MeasurePreserving f μα μβ)
    {F : Type*} [NormedAddCommGroup F]
    {g : E → F} (hg : LipschitzWith 1 g) (g0 : g 0 = 0)
    (u : MeasureTheory.Lp E p μβ) :
    MeasureTheory.LipschitzWith.compLp (E := E) (F := F) (p := p) (μ := μα) hg g0
      (MeasureTheory.Lp.compMeasurePreserving (E := E) (p := p) (μ := μα) (μb := μβ) f hf u) =
    MeasureTheory.Lp.compMeasurePreserving (E := F) (p := p) (μ := μα) (μb := μβ) f hf
      (MeasureTheory.LipschitzWith.compLp (E := E) (F := F) (p := p) (μ := μβ) hg g0 u) := by
  sorry
