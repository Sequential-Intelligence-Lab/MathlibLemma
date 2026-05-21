import Mathlib

/-- If a continuous function on a compact metric space is injective, then its inverse is
continuous. -/
lemma continuous_inverse_of_compact_injective
    {X Y : Type*} [MetricSpace X] [CompactSpace X] [MetricSpace Y]
    {f : X → Y} (hf : Continuous f)
    (hinj : Function.Injective f) :
    Continuous (fun y : range f => (hinj.invFun y.property)) := by
  sorry
