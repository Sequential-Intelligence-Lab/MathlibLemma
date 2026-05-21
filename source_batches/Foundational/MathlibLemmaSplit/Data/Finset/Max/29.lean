import Mathlib

theorem Finset.min_image_ge_iff {α β} [LinearOrder α] {f : β → α} (s : Finset β)
    {a : α} :
    (∃ x ∈ s, ∀ y ∈ s, f x ≤ f y) ∧ (∀ x ∈ s, a ≤ f x) ↔
      ∀ x ∈ s, a ≤ f x := by
  sorry
