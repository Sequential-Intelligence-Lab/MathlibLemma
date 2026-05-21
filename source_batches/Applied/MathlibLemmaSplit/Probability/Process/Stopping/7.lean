import Mathlib

-- 8. Stopped value of a constant process is constant.
lemma stoppedValue_const_process
  {Ω ι β : Type*} [Nonempty ι] (c : Ω → β) (τ : Ω → WithTop ι) :
  MeasureTheory.stoppedValue (fun _ ω => c ω) τ = c := by
  sorry
