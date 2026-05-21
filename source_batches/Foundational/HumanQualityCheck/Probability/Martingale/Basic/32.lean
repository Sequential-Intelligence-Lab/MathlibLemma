import Mathlib

universe u v

open MeasureTheory

variable {Ω : Type u} {ι : Type v} [Preorder ι]

/-- This lemma requires an `[IsFiniteMeasure μ]` assumption.
A constant `c` is integrable if and only if the measure of the space is finite.
Without this assumption, `f i - c` may not be integrable,
which violates the definition of a Martingale.
-/
theorem Martingale.sub_const
    [mΩ : MeasurableSpace Ω] {μ : Measure Ω}
    {ℱ : Filtration ι mΩ} {f : ι → Ω → ℝ}
    (hf : Martingale f ℱ μ) (c : ℝ) :
    Martingale (fun i ω => f i ω - c) ℱ μ := by
  sorry
