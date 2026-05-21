import Mathlib

-- 43. Stopped value is constant on levels where τ is constant.
lemma stoppedValue_const_on
  {Ω ι β : Type*} [Nonempty ι]
  (u : ι → Ω → β) (τ : Ω → WithTop ι) (i : ι) :
  Set.PairwiseOn {ω | τ ω = i} (fun x y => MeasureTheory.stoppedValue u τ x =
    MeasureTheory.stoppedValue u τ y) := by
  sorry
