import Mathlib

open MeasureTheory

-- 90. Stopped process is measurable w.r.t. the product of time Borel and stopping σ-algebra.
-- NOTE:
-- `ProgMeasurable filt u` only gives measurability of the restriction of `u` to
-- `Set.Iic i × Ω` with respect to the product σ-algebra `Borel (Set.Iic i) ⊗ filt i`.
-- The goal here asks for measurability on the full product `ι × Ω` with σ-algebra
 -- `Borel ι ⊗ m` (where `m` is the ambient measurable space on `Ω`).
--
-- This does not follow directly from the definition of `ProgMeasurable` under the current
-- assumptions; a proof typically needs extra structure/lemmas (e.g. turning
-- `StronglyMeasurable` on each `Set.Iic i × Ω` into global `Measurable` via a countable cover,
-- and often additional hypotheses on `β` such as `[PseudoMetrizableSpace β] [BorelSpace β]`).
lemma measurable_stoppedProcess_prod_stopping
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι] [SecondCountableTopology ι]
  [MeasurableSpace ι] [BorelSpace ι] [TopologicalSpace β] [MeasurableSpace β]
  [Nonempty ι]
  (filt : Filtration ι m)
  (u : ι → Ω → β)
  (hu : ProgMeasurable filt u)
  (τ : Ω → WithTop ι)
  (hτ : IsStoppingTime filt τ) :
  Measurable (fun p : ι × Ω =>
    stoppedProcess u τ p.1 p.2) := by
  sorry
