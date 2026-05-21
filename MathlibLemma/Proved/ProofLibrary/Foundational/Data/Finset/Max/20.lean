import Mathlib

theorem Finset.max'_eq_of_forall_le_iff {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty)
    {a b : α} (ha : a ∈ s) (hb : b ∈ s)
    (h : ∀ x ∈ s, x ≤ a ↔ x ≤ b) :
    a = b := by
  -- From x = a
  have h1 : a ≤ b := (h a ha).mp le_rfl
  -- From x = b
  have h2 : b ≤ a := (h b hb).mpr le_rfl
  exact le_antisymm h1 h2
