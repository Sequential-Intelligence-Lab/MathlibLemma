import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Martingale.sub_martingale {Ω ι} [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : MeasureTheory.Measure Ω}
    {ℱ : MeasureTheory.Filtration ι m0} {f g : ι → Ω → ℝ}
    (hf : MeasureTheory.Martingale f ℱ μ)
    (hg : MeasureTheory.Martingale g ℱ μ) :
    MeasureTheory.Martingale (fun i ω => f i ω - g i ω) ℱ μ := by
  -- We need to show that the difference of two martingales is also a martingale.
  refine' hf.sub hg
  -- Using the `sub` lemma from the `Martingale` class, we can directly conclude that the difference of two martingales is a martingale.
  -- This lemma relies on the linearity of the expectation operator and the martingale properties of `f` and `g`.
  <;> simp_all [MeasureTheory.Martingale]
  -- Simplifying the expressions using the properties of martingales and the linearity of expectation confirms the result.
  <;> aesop