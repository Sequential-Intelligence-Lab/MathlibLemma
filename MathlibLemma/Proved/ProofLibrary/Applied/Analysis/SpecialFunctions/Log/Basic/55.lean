import Mathlib

lemma Real.log_injOn_Icc (a b : ℝ) (ha : 0 < a) (hab : a ≤ b) :
    Set.InjOn Real.log (Set.Icc a b) := by
  -- `log` is injective on the positive reals `(0, ∞)`
  have h_inj_pos : Set.InjOn Real.log (Set.Ioi (0 : ℝ)) :=
    Real.log_injOn_pos
  -- `[a, b]` is a subset of `(0, ∞)` since `0 < a` and `a ≤ x` for `x ∈ [a, b]`
  have hsubset : Set.Icc a b ⊆ Set.Ioi (0 : ℝ) := by
    intro x hx
    -- hx : x ∈ Icc a b, so hx.1 : a ≤ x
    have hx_pos : 0 < x := lt_of_lt_of_le ha hx.1
    -- Membership in Ioi 0 is just `0 < x`
    exact hx_pos
  -- Restrict injectivity from `(0, ∞)` to `[a, b]`
  exact h_inj_pos.mono hsubset
