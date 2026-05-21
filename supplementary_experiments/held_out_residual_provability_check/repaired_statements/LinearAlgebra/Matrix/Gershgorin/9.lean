import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma tendsto_norm_mul_right {E : Type*} [NormedAddCommGroup E] [NormedSpace K E]
    {f : α → E} {l : Filter α} {x : E} (a : K)
    (hf : Filter.Tendsto f l (Filter.pure x)) :
    Filter.Tendsto (fun n => a • f n) l (Filter.pure (a • x)) := by
  sorry
