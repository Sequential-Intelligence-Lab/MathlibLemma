import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
--------------------------------------------------------------------------------
-- Specialization to ℕ, ℤ, ℝ indices
--------------------------------------------------------------------------------

lemma hittingBtwn_of_nat_lt
    {u : ℕ → Ω → β} {s : Set β} {n m : ℕ} (h : m < n) :
    hittingBtwn u s n m = fun _ ↦ m := by
  sorry
