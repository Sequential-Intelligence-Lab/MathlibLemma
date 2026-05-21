import Mathlib

lemma Matrix.spectrum_subset_Union_gershgorin
    {K n : Type*} [NormedField K] [Fintype n] [DecidableEq n]
    (A : Matrix n n K) :
    spectrum K (Matrix.toLin' A) ⊆
      ⋃ i : n,
        Metric.closedBall (A i i) (∑ j ∈ Finset.univ.erase i, ‖A i j‖) := by
  sorry