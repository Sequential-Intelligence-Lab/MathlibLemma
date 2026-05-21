import Mathlib

theorem Finset.min'_strictAnti_on {α} [LinearOrder α] :
    StrictAntiOn (fun (s : Finset α) ↦ (if h : s.Nonempty then s.min' h else (Classical.choice ‹Nonempty α›)))
      {s : Finset α | s.Nonempty} := by
  sorry
