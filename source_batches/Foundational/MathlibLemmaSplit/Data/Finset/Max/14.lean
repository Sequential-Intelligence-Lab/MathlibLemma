import Mathlib

theorem Finset.max_mem_iff {α} [LinearOrder α] {s : Finset α} {a : WithBot α} :
    a ∈ s.image (fun x : α ↦ (x : WithBot α)) ∧
      (∀ b ∈ s.image (fun x : α ↦ (x : WithBot α)), b ≤ a) ↔ a = s.max := by
  sorry
