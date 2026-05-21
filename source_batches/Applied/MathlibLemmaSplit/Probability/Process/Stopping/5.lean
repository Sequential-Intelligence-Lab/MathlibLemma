import Mathlib

-- 6. A deterministic time is the minimum of a stopping time and a constant.
lemma IsStoppingTime.min_eq_const
  {Ω ι : Type*} {m : MeasurableSpace Ω} [Preorder ι]
  (f : Filtration ι m) (i : ι) (τ : Ω → WithTop ι) :
  (fun ω => (min (τ ω) i : WithTop ι)) =
    fun ω => MeasureTheory.stoppedValue (fun _ _ => i) τ ω := by
  sorry
