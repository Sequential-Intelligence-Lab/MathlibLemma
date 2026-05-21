import Mathlib

open scoped BigOperators

-- Use `Pi` directly; name mentions EuclideanSpace but we don't depend on it.
lemma EuclideanSpace.single_ne_zero_iff
    {ι 𝕜 : Type*} [DecidableEq ι] [Zero 𝕜]
    {i : ι} {a : 𝕜} :
    (Pi.single i a : ι → 𝕜) ≠ 0 ↔ a ≠ 0 := by
  constructor
  · -- (Pi.single i a ≠ 0) → a ≠ 0
    intro h ha
    apply h
    subst ha
    -- Show (Pi.single i 0) = 0
    ext j
    by_cases hij : i = j
    · subst hij
      simp
    · simp [Pi.single, hij]
  · -- a ≠ 0 → (Pi.single i a ≠ 0)
    intro ha h
    apply ha
    -- Evaluate the equality at i
    have hi := congrArg (fun f : ι → 𝕜 => f i) h
    simpa using hi