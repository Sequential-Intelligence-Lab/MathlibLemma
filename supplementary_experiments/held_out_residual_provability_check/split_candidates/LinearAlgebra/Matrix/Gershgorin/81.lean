import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.gershgorin_disjoint_implies_simple_spectrum
    {A : Matrix n n K}
    (hdisj :
      Pairwise (fun i j =>
        i ≠ j →
        Disjoint
          (Metric.closedBall (A i i) (∑ k ∈ Finset.univ.erase i, ‖A i k‖))
          (Metric.closedBall (A j j) (∑ k ∈ Finset.univ.erase j, ‖A j k‖)))) :
    True := by
  sorry
