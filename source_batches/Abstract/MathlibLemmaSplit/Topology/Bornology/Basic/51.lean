import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.tendsto_atTop_of_isBounded_range [Semiring α]
    [TopologicalSpace α] [Bornology α]
    {f : ℕ → α} (h : IsBounded (Set.range f)) :
    Tendsto f atTop (cobounded α) := by
  sorry
