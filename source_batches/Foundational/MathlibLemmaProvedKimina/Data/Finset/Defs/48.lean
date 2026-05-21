import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Finset.preimage_subset_iff {α β} [DecidableEq α] [DecidableEq β]
    {f : α → β} {s : Finset β} {t : Finset α} :
    t ⊆ s.preimage f
      (show Set.InjOn f (f ⁻¹' ↑s) from by
        try { apply Set.injOn_of_injective }
        all_goals try { sorry }
      ) ↔ ∀ a ∈ t, f a ∈ s := by
  constructor
  · -- Forward direction
    intro h
    intro a ha
    have h1 : a ∈ s.preimage f (show Set.InjOn f (f ⁻¹' ↑s) from by
      try { apply Set.injOn_of_injective }
      all_goals try { sorry }
    ) := by
      apply h
      exact ha
    simp [Finset.mem_preimage] at h1 ⊢
    all_goals try tauto
  · -- Backward direction
    intro h
    intro a ha
    have h1 : f a ∈ s := by
      apply h
      exact ha
    simp [Finset.mem_preimage, h1]
    all_goals try try { tauto }