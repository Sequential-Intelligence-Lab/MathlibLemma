import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma norm_sum_bound_of_pairwise_orthogonal
    {E : Type*} [InnerProductSpace K E] [Fintype ι]
    {v : ι → E} (horth : Pairwise (fun i j => i ≠ j → ⟪v i, v j⟫_K = 0))
    (a : ι → K) :
    ‖∑ i, a i • v i‖^2 = ∑ i, ‖a i • v i‖^2 := by
  sorry

--------------------------------------------------------------------------------
-- Finset / sums / erase / sup related
--------------------------------------------------------------------------------

variable [DecidableEq ι]
