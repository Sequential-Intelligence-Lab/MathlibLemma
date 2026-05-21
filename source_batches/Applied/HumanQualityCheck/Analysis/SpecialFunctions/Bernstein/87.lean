import Mathlib

open scoped BigOperators
open Finset

-- 88. A lemma about maximal variance at `x = 1/2`
lemma variance_max_at_half
    (n : ℕ) (hn : n ≠ 0) :
    ∀ x : Set.Icc (0 : ℝ) 1,
      (∑ k : Fin (n+1),
        ((x - (k : ℝ) / (n : ℝ)) ^ 2) *
          bernstein (n : ℕ) k x) ≤
      (∑ k : Fin (n+1),
        (((1/2 : ℝ) - (k : ℝ) / (n : ℝ)) ^ 2) *
          bernstein (n : ℕ) k
            ⟨(1/2 : ℝ), by
              constructor <;> norm_num⟩) := by
  intro x
  -- Use the closed form for the Bernstein variance.
  have hvar_x :
      (∑ k : Fin (n + 1),
            ((x - (k : ℝ) / (n : ℝ)) ^ 2) * bernstein (n : ℕ) k x) =
        (x : ℝ) * (1 - x) / n := by
    simpa [bernstein.z] using (bernstein.variance (n := n) hn x)
  have hvar_half :
      (∑ k : Fin (n + 1),
            (((1 / 2 : ℝ) - (k : ℝ) / (n : ℝ)) ^ 2) *
              bernstein (n : ℕ) k ⟨(1 / 2 : ℝ), by constructor <;> norm_num⟩) =
        (1 / 2 : ℝ) * (1 - (1 / 2 : ℝ)) / n := by
    simpa [bernstein.z] using
      (bernstein.variance (n := n) hn ⟨(1 / 2 : ℝ), by constructor <;> norm_num⟩)
  -- Reduce to a simple real inequality.
  rw [hvar_x, hvar_half]
  have hn0 : 0 ≤ (n : ℝ) := by
    exact_mod_cast (Nat.zero_le n)
  have hhalf : (1 / 4 : ℝ) = (1 / 2 : ℝ) * (1 - (1 / 2 : ℝ)) := by
    norm_num
  have hx : (x : ℝ) * (1 - x) ≤ (1 / 4 : ℝ) := by
    have hs : 0 ≤ ((x : ℝ) - (1 / 2 : ℝ)) ^ 2 := by
      positivity
    have hId : (x : ℝ) * (1 - x) = (1 / 4 : ℝ) - ((x : ℝ) - (1 / 2 : ℝ)) ^ 2 := by
      ring
    -- `a - b ≤ a` when `0 ≤ b`.
    simpa [hId] using (sub_le_self (1 / 4 : ℝ) hs)
  have hx' : (x : ℝ) * (1 - x) ≤ (1 / 2 : ℝ) * (1 - (1 / 2 : ℝ)) := by
    simpa [hhalf] using hx
  exact div_le_div_of_nonneg_right hx' hn0
