import Mathlib

open MeasureTheory

theorem Martingale.sub_martingale {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : MeasureTheory.Measure Ω}
    {ℱ : MeasureTheory.Filtration ι m0} {f g : ι → Ω → ℝ}
    (hf : MeasureTheory.Martingale f ℱ μ)
    (hg : MeasureTheory.Martingale g ℱ μ) :
    MeasureTheory.Martingale (fun i ω => f i ω - g i ω) ℱ μ := by
  classical
  -- Rephrase the goal so that it matches the conclusion of `hf.sub hg`.
  change MeasureTheory.Martingale (fun i => fun ω => f i ω - g i ω) ℱ μ
  -- This is definitionally equal to `f - g`, so we can use the existing lemma.
  simpa using hf.sub hg
