import Mathlib

-- 6. Pointwise convergence of Bernstein approximation at an interior point using derivatives
lemma bernsteinApproximation_taylor_interior
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (f : C(I, E)) (x : I) (hx : (x : ℝ) ∈ Set.Ioo (0 : ℝ) 1) :
    Tendsto (fun n : ℕ => bernsteinApproximation n f x) atTop (𝓝 (f x)) := by
  sorry
