import Mathlib

theorem Finset.min'_eq_iff_mem_and_le {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty) {a : α} :
    s.min' hs = a ↔ a ∈ s ∧ ∀ b ∈ s, a ≤ b := by
    constructor
    · rintro rfl
      exact ⟨s.min'_mem hs, fun b hb => s.min'_le b hb⟩
    · rintro ⟨ha_mem, ha_le⟩
      apply le_antisymm
      · apply s.min'_le a ha_mem
      · apply ha_le (s.min' hs) (s.min'_mem hs)
