import Mathlib

/-- A point whose orbit under the Newton map is bounded in a normed field either converges to a
root or accumulates at points where the derivative vanishes. -/
lemma Polynomial.cluster_points_newtonMap_or_root_or_critical
    {K : Type*} [NontriviallyNormedField K] [CompleteSpace K]
    (P : K[X]) (x : K)
    (hbounded : Bornology.IsBounded (Set.range fun n : ℕ ↦ P.newtonMap^[n] x)) :
    ∃ y, (aeval y P = 0 ∨ aeval y (Polynomial.derivative P) = 0) ∧
      Filter.Tendsto (fun k : ℕ ↦ P.newtonMap^[k] x) Filter.atTop (Filter.pure y) := by
  sorry
