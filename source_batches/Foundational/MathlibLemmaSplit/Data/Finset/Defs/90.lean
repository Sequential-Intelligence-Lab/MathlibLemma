import Mathlib

lemma Finset.preimage_mono {α β} [DecidableEq α] [DecidableEq β]
    {f : α → β} {s t : Finset β} (h : s ⊆ t) :
    s.preimage f (by intro; simp) ⊆ t.preimage f (by intro; simp) := by
  sorry
