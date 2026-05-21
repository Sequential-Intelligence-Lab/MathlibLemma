import Mathlib

/-- If a complex differentiable function has derivative with strictly positive real part on a
simply connected region, then it is injective there. -/
lemma injOn_of_deriv_re_pos
    {f : ℂ → ℂ} {U : Set ℂ}
    (hUopen : IsOpen U) (hUconn : IsSimplyConnected U)
    (hDiff : DifferentiableOn ℂ f U)
    (hRePos : ∀ z ∈ U, 0 < (deriv f z).re) :
    Set.InjOn f U := by
  sorry
