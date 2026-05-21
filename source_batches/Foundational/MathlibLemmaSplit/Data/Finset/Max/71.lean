import Mathlib

theorem Finset.min'_image_eq_of_surjective {α β} [LinearOrder β] {f : α → β}
    (hf : Function.Surjective f) (s : Finset β) (hs : s.Nonempty)
    (himg : s ⊆ (Finset.univ.image f)) :
    ∃ t : Finset α, (t.image f).min' (by
      have : t.Nonempty := by sorry
      exact this.image _) = s.min' hs := by
  sorry
