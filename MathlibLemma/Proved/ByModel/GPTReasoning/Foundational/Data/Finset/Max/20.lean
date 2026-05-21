import Mathlib

theorem Finset.max'_eq_of_forall_le_iff {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty)
    {a b : α} (ha : a ∈ s) (hb : b ∈ s)
    (h : ∀ x ∈ s, x ≤ a ↔ x ≤ b) :
    a = b := by
  -- From x = a and a ∈ s, get a ≤ b
  have h_ab : a ≤ b := by
    have := h a ha
    -- this : a ≤ a ↔ a ≤ b
    exact (this.mp le_rfl)
  -- From x = b and b ∈ s, get b ≤ a
  have h_ba : b ≤ a := by
    have := h b hb
    -- this : b ≤ a ↔ b ≤ b
    -- Wait, careful: h b hb : b ≤ a ↔ b ≤ b is *not* correct.
    -- It is b ≤ a ↔ b ≤ b only if we swap a,b; but actually it is b ≤ a ↔ b ≤ b?
    -- Re-evaluate: h b hb : b ≤ a ↔ b ≤ b? No, it is b ≤ a ↔ b ≤ b if a=b.
    -- But by definition it is: b ≤ a ↔ b ≤ b? No.
    -- The statement is: x ≤ a ↔ x ≤ b, with x=b gives b ≤ a ↔ b ≤ b.
    -- So we can use the right-to-left implication, starting from le_rfl : b ≤ b.
    exact (this.mpr le_rfl)
  exact le_antisymm h_ab h_ba