import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
--------------------------------------------------------------------------------
-- Approximation by increasing terminal times / decreasing start times
--------------------------------------------------------------------------------

lemma hittingBtwn_sup_right
    [CompleteLattice ι] {u : ι → Ω → β} {s : Set β} {n : ι} {f : ℕ → ι}
    (hmono : Monotone f) :
    (fun ω => sInf (Set.range fun k => hittingBtwn u s n (f k ω) ω))
      ≤ hittingAfter u s n := by
  sorry
