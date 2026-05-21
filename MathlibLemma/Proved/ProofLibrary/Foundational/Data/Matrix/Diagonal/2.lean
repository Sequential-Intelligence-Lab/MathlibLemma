import Mathlib

lemma diagonal_inj_iff [Zero α] [DecidableEq n] {d₁ d₂ : n → α} :
    Matrix.diagonal d₁ = Matrix.diagonal d₂ ↔ ∀ i, d₁ i = d₂ i := by
  constructor
  · intro h i
    -- Compare (i,i)-entries on both sides
    have hi := congrArg (fun M => M i i) h
    simpa [Matrix.diagonal] using hi
  · intro h
    -- Use matrix extensionality
    ext i j
    by_cases hij : i = j
    · subst hij
      simpa [Matrix.diagonal, h i]
    · simp [Matrix.diagonal, hij]
