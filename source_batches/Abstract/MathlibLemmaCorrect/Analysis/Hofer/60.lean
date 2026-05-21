import Mathlib

/-- If a sequence of sets in a metric space is nested and the diameters go to 0,
then any two points in the intersection are equal. -/
lemma sInter_eq_singleton_of_diam_eq_zero
    {X : Type*} [MetricSpace X]
    (F : ℕ → Set X)
    (hmono : ∀ n, F (n+1) ⊆ F n)
    (hdiam : Tendsto (fun n => Metric.diam (F n)) atTop (𝓝 0)) :
    (Set.sInter (Set.range F)).Subsingleton := by
  sorry
