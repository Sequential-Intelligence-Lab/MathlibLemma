import Mathlib

open MeasureTheory

/-- The marginal of a product probability measure on the second coordinate is the original
measure. -/
lemma ProbabilityMeasure.snd_marginal_prod
    {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
    (μ : ProbabilityMeasure Ω)
    (ν : ProbabilityMeasure Ω') :
    ((μ.prod ν).toMeasure.map Prod.snd)
      = ν.toMeasure := by
  -- Use measure extensionality on measurable sets of Ω'
  ext s hs
  -- Identify the preimage of `s` under `Prod.snd`
  have hpre : Prod.snd ⁻¹' s = (Set.univ : Set Ω) ×ˢ s := by
    ext x
    rcases x with ⟨x, y⟩
    simp [Prod.snd, Set.mem_prod]
  -- Compute both sides
  simp [Measure.map_apply, measurable_snd, hs, hpre, Measure.prod_apply, hs]
