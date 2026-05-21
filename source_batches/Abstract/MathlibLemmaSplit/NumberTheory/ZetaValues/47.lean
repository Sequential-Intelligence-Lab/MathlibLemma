import Mathlib

lemma bernoulliFun_mul_cos_integral (k : ℕ) (n : ℕ) (h : n ≠ 0) :
    ∫ x in 0..1, bernoulliFun k x * Real.cos (2*Real.pi*n*x) =
      (Real.pi)^(k) * ((-1:ℝ)^(k+1) * (k)! /
        (2^(k-1) * (n:ℝ)^k)) := by
  sorry
