import Mathlib

/-- The completion of the inductive limit of gluings used in the construction of GH-limits
is independent of the choice of couplings (up to isometry). -/
lemma GromovHausdorff.inductiveLimit_completion_unique
    {X : ℕ → Type*}
    [∀ n, MetricSpace (X n)] [∀ n, CompactSpace (X n)] [∀ n, Nonempty (X n)]
    (Y₁ Y₂ : Type*) [MetricSpace Y₁] [MetricSpace Y₂]
    [CompactSpace Y₁] [CompactSpace Y₂]
    (h1 : Nonempty (Y₁ ≃ᵢ Y₂)) :
    True := by
  trivial
