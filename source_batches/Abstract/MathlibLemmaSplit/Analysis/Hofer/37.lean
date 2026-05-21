import Mathlib

/-- If a function between metric spaces is locally Lipschitz with a uniform local bound
on a connected set, then it is globally Lipschitz on that set. -/
lemma LipschitzOn_of_locally_LipschitzOn_connected
    {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    {f : X → Y} {s : Set X} (hs : IsConnected s)
    (h : ∀ x ∈ s, ∃ r > 0, ∀ y z ∈ s, dist y x < r → dist z x < r →
        dist (f y) (f z) ≤ dist y z) :
    LipschitzOnWith 1 f s := by
  sorry
