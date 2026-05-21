import Mathlib

theorem Finset.max'_strictMono_on {α} [LinearOrder α] :
    StrictMonoOn (fun (s : Finset α) ↦ (if h : s.Nonempty then s.max' h else (Classical.choice ‹Nonempty α›)))
      {s : Finset α | s.Nonempty} := by
  sorry
