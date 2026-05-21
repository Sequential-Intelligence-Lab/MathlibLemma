import Mathlib

/-- A version of the maximum modulus principle for functions valued in a strictly convex normed
space: if the norm of a holomorphic function attains a local maximum in the interior of a domain,
then the function is constant on the connected component. -/
lemma eqOn_const_of_local_max_norm
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [StrictConvexSpace ℝ E]
    {f : ℂ → E} {U : Set ℂ} {z₀ : ℂ}
    (hUopen : IsOpen U) (hUconn : IsConnected U)
    (hz₀ : z₀ ∈ U)
    (hDiff : DifferentiableOn ℂ f U)
    (hmax : ∀ᵠ z in 𝓝[<] z₀, ‖f z‖ ≤ ‖f z₀‖) :
    ∃ c : E, Set.EqOn f (fun _ => c) U := by
  sorry
