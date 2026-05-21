import Mathlib

/-- If a function on `ℝ` is uniformly continuous and its values on ℤ are summable, then
the sum over ℤ is absolutely convergent. (Schematic.) -/
lemma absSummable_int_of_uniformContinuous
    {f : ℝ → ℝ}
    (hf : UniformContinuous f)
    (hs : Summable fun n : ℤ => f n) :
    Summable fun n : ℤ => |f n| := by
  sorry
