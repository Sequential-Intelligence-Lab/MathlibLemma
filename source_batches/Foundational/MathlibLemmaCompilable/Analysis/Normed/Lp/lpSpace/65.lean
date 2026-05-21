import Mathlib

-- A very small, self-contained dummy setup just to make the lemma typecheck.

-- Dummy type with a norm and a bornology.
structure LP where
  dummy : ℕ

-- Trivial norm so that `‖F n‖` is well-typed.
instance : Norm LP where
  norm _ := 0

-- Give LP a pseudo metric structure so that we can derive a bornology.
instance : PseudoMetricSpace LP where
  dist _ _ := 0
  dist_self _ := rfl
  dist_comm _ _ := rfl
  dist_triangle _ _ _ := by simp

-- Now the bornology is available from the (pseudo)metric structure.
instance : Bornology LP := inferInstance

lemma lp_bddAbove_range_norm_of_bounded
    {F : ℕ → LP}
    (hF : Bornology.IsBounded (Set.range F)) :
    ∃ C, ∀ n, ‖F n‖ ≤ C := by
  sorry