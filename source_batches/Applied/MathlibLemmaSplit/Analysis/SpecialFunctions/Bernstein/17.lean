import Mathlib

-- 18. Uniform convergence of a sequence of polynomials on a compact interval from coefficientwise convergence
lemma polynomial_uniform_convergence_Icc
    {α : Type*} [NormedRing α]
    (p : ℕ → Polynomial α) (q : Polynomial α)
    (hcoeff : ∀ n, ∀ k, (p n).coeff k →ᶠ[Filter.atTop] q.coeff k) :
    Tendsto (fun n => (p n).toContinuousMapOn (Set.Icc (0 : α) 1))
      Filter.atTop
      (𝓝 (q.toContinuousMapOn (Set.Icc (0 : α) 1))) := by
  sorry
