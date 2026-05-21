import Mathlib

open scoped BigOperators

-- Use `Pi` directly; name mentions EuclideanSpace but we don't depend on it.
lemma EuclideanSpace.single_ne_zero_iff
    {ι 𝕜 : Type*} [DecidableEq ι] [Zero 𝕜]
    {i : ι} {a : 𝕜} :
    (Pi.single i a : ι → 𝕜) ≠ 0 ↔ a ≠ 0 := by
  constructor
  · -- (Pi.single i a) ≠ 0 → a ≠ 0
    intro h
    -- Prove by contrapositive: a = 0 → (Pi.single i a) = 0
    contrapose! h
    -- h : a = 0
    -- After rewriting a to 0, this is exactly Pi.single_zero
    simpa [h, Pi.single_zero] 
  · -- a ≠ 0 → (Pi.single i a) ≠ 0
    intro h
    -- Prove by contrapositive: (Pi.single i a) = 0 → a = 0
    contrapose! h
    -- h : (Pi.single i a : ι → 𝕜) = 0
    -- Evaluate at i
    have hi := congrArg (fun f => f i) h
    -- Simplify both sides at i
    simpa using hi
