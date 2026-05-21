import Mathlib

lemma lp.bddAbove_range_norm_of_bounded
    {ι : Type*} {E : ι → Type*}
    [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} {F : ℕ → lp E p}
    (hF : Bornology.IsBounded (Set.range F)) :
    ∃ C, ∀ n, ‖F n‖ ≤ C := by
  sorry
