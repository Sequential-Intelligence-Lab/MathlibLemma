import Mathlib

theorem Finset.min_mem_iff {α} [LinearOrder α] {s : Finset α} {a : WithTop α} :
    a ∈ s.image (fun x : α ↦ (x : WithTop α)) ∧
      (∀ b ∈ s.image (fun x : α ↦ (x : WithTop α)), a ≤ b) ↔ a = s.min := by
  sorry
