import Mathlib

-- 90. A lemma about uniform convexity of the Bernstein kernel
lemma bernstein_kernel_strict_convex
    (n : ℕ) :
    StrictConvexOn ℝ (Set.Icc (0 : ℝ) 1)
      (fun x =>
        ∑ k : Fin (n+1),
          (n.choose k : ℝ) * x ^ (k : ℕ) * (1 - x) ^ (n - k)) := by
  sorry
