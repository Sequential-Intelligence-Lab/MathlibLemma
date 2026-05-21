import Mathlib

-- 16. Compactness of the image of `[0,1]` under a continuous map to a locally convex space
lemma isCompact_range_continuousMap_Icc
    {E : Type*} [TopologicalSpace E]
    (f : C(I, E)) : IsCompact (Set.range f) := by
  sorry
