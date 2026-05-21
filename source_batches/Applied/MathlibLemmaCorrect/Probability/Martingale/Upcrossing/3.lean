import Mathlib

lemma hittingBtwn_const_eq_start_or_end
    {ι Ω} [ConditionallyCompleteLinearOrderBot ι]
    {f : ι → Ω → ℝ} (x : ℝ) :
    ∀ {c N : ι}, hittingBtwn (fun (_ : ι) (_ : Ω) => x) (Set.Ioi x) c N = N := by
  sorry
