import Mathlib

lemma hittingBtwn_const_eq_bot
    {ι Ω} [Preorder ι] [OrderBot ι] [InfSet ι]
    (c N : ι) (x : ℝ) :
    hittingBtwn (fun (_ : ι) (_ : Ω) => x) (Set.Icc x x) c N = ⊥ := by
  sorry
