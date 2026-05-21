import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.compactSpace_of_boundedSpace [TopologicalSpace α] [Bornology α]
    [BoundedSpace α] [T1Space α] :
    CompactSpace α := by
  sorry
