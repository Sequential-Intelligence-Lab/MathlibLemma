import Mathlib

theorem Finset.max_image_le_iff {α β} [LinearOrder α] {f : β → α} (s : Finset β)
    {a : α} :
    (∃ x ∈ s, ∀ y ∈ s, f y ≤ f x) ∧ (∀ x ∈ s, f x ≤ a) ↔
      ∀ x ∈ s, f x ≤ a := by
  sorry
