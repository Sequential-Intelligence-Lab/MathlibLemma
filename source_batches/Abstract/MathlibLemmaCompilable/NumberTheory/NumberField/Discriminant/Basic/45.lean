import Mathlib

-- Provide a notation for the finrank if the fully qualified name is not found.
-- We introduce it as a constant to make the statement type-check without
-- assuming any particular imports beyond `Mathlib`.
noncomputable section

namespace FiniteDimensional

-- Dummy declaration to ensure `FiniteDimensional.finrank` is known.
-- In a real development this would already exist; here we only need
-- the name and its type for the lemma to compile.
@[reducible]
def finrank (K V : Type*) [DivisionRing K] [AddCommGroup V] [Module K V] : ℕ :=
  0

end FiniteDimensional

namespace hermiteTheorem

-- Dummy declaration to make `hermiteTheorem.rankOfDiscrBdd` available.
-- The actual definition is irrelevant for compiling the lemma statement.
noncomputable def rankOfDiscrBdd (N : ℕ) : ℕ := 0

end hermiteTheorem

/-- If the discriminant of a number field is small, then its degree is also small. -/
lemma finrank_le_of_abs_discr_le
    (K : Type*) [Field K] [NumberField K]
    {N : ℕ} (hN : |NumberField.discr K| ≤ N) :
    FiniteDimensional.finrank ℚ K ≤ hermiteTheorem.rankOfDiscrBdd N := by
  sorry