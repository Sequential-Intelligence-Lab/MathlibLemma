import Mathlib

/-- The discriminant of `ℚ(α)` divides the discriminant of `𝓞 K` for any primitive element `α`. -/
lemma discr_adjoin_divides_discr
    (K : Type*) [Field K] [NumberField K]
    (α : K)
    (h : (Algebra.adjoin ℚ ({α} : Set K)) = ⊤) :
    (Algebra.discr ℚ (Algebra.adjoin ℚ ({α} : Set K)).basisOfFinite) ∣ NumberField.discr K := by
  sorry
