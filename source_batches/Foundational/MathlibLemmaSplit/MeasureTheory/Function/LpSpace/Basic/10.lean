import Mathlib

lemma Lp.compMeasurePreserving_comp {α β γ E : Type*}
    {mα : MeasurableSpace α} {mβ : MeasurableSpace β} {mγ : MeasurableSpace γ}
    {p : ℝ≥0∞} {μα : Measure α} {μβ : Measure β} {μγ : Measure γ}
    [NormedAddCommGroup E] (f : β → γ) (g : α → β)
    (hf : MeasurePreserving f μβ μγ) (hg : MeasurePreserving g μα μβ)
    (u : MeasureTheory.Lp E p μγ) :
    MeasureTheory.Lp.compMeasurePreserving (E := E) (p := p) (μ := μα) (μb := μγ)
      (f ∘ g) (hf.comp hg) u =
      MeasureTheory.Lp.compMeasurePreserving (E := E) (p := p) (μ := μα) (μb := μβ)
        g hg
        (MeasureTheory.Lp.compMeasurePreserving (E := E) (p := p) (μ := μβ) (μb := μγ)
          f hf u) := by
  sorry
