import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.spectrum_subset_Union_gershgorin
    {A : Matrix n n K} :
    spectrum K (Matrix.toLin' A) ⊆
      ⋃ i : n,
        Metric.closedBall (A i i) (∑ j ∈ Finset.univ.erase i, ‖A i j‖) := by
  sorry
