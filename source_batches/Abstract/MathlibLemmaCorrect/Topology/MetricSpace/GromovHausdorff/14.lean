import Mathlib

/-- The infimum in the definition of `ghDist` can be restricted to couplings whose Hausdorff
distance is bounded by the sum of diameters plus 1. -/
lemma GromovHausdorff.ghDist_eq_csInf_restricted
    (X Y : Type*) [MetricSpace X] [Nonempty X] [CompactSpace X]
    [MetricSpace Y] [Nonempty Y] [CompactSpace Y] :
    GromovHausdorff.ghDist X Y =
      sInf ((fun p : NonemptyCompacts (lp (fun _ : ℕ => ℝ) ∞) ×
                       NonemptyCompacts (lp (fun _ : ℕ => ℝ) ∞) =>
                hausdorffDist (p.1 : Set _) p.2) ''
        {a | Quotient.mk _ a = GromovHausdorff.toGHSpace X} ×ˢ
        {b | Quotient.mk _ b = GromovHausdorff.toGHSpace Y} ∩
        {r | r ≤ diam (Set.univ : Set X) + 1 + diam (Set.univ : Set Y)}) := by
  sorry
