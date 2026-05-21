import Mathlib

theorem Finset.min'_eq_of_forall_le_iff {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty)
    {a b : α} (ha : a ∈ s) (hb : b ∈ s)
    (h : ∀ x ∈ s, a ≤ x ↔ b ≤ x) :
    a = b := by
  -- From x = a we get b ≤ a
  have h₁ : a ≤ a ↔ b ≤ a := h a ha
  have hba : b ≤ a := h₁.mp le_rfl

  -- From x = b we get a ≤ b
  have h₂ : a ≤ b ↔ b ≤ b := h b hb
  have hab : a ≤ b := h₂.mpr le_rfl

  -- Antisymmetry gives equality
  exact le_antisymm hab hba
