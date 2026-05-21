import Mathlib

/-- A version of the Arzelà–Ascoli theorem in the Gromov-Hausdorff framework:
equicontinuous families of maps between GH-limits are precompact. -/
lemma GromovHausdorff.precompact_family_equicontinuous
    {X : Type*} [MetricSpace X] [CompactSpace X] [Nonempty X]
    (Y : Type*) [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    (F : Set (X → Y))
    (hEqui : ∀ ε > 0, ∃ δ > 0, ∀ f ∈ F, ∀ x y, dist x y < δ → dist (f x) (f y) < ε)
    (hBound : ∀ x, IsBounded (fun z : Y => ∃ f ∈ F, f x = z)) :
    TotallyBounded
      (Set.image (fun f : X → Y => GromovHausdorff.toGHSpace X) F) := by
  sorry
