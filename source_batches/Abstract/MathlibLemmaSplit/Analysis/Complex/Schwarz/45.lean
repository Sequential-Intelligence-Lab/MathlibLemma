import Mathlib

/-- A complex differentiable function on a bounded domain that is Lipschitz and has zero derivative
on a set with an accumulation point is constant. -/
lemma eqOn_const_of_deriv_zero_on_accumulation
    {f : ℂ → ℂ} {U : Set ℂ}
    (hUopen : IsOpen U) (hBound : Bounded U)
    (hDiff : DifferentiableOn ℂ f U)
    (hLip : ∃ L : ℝ, LipschitzOnWith L f U)
    {A : Set ℂ} (hA : A ⊆ U) (hAcc : ∃ z₀ ∈ A, z₀ ∈ closure (A \ {z₀}))
    (hDerivZero : ∀ z ∈ A, deriv f z = 0) :
    ∃ c : ℂ, Set.EqOn f (fun _ => c) U := by
  sorry
