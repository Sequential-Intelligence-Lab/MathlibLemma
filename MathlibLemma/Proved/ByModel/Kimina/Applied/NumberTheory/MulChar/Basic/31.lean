import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators

namespace MulChar

/-- Dummy declaration for `compMonoidHom` so that the lemma below typechecks.
    We do not provide any implementation or proof, only a `by sorry`. -/
noncomputable def compMonoidHom
    {R : Type*} [CommMonoid R]
    {S : Type*} [CommMonoid S]
    {R' : Type*} [CommMonoidWithZero R']
    (χ : MulChar S R') (f : R →* S)
    (h : True := True.intro) :
    MulChar R R' := by
  -- no implementation needed for this stub
  sorry

end MulChar

/-- The pullback of a multiplicative character along a surjective monoid hom is determined by
    the original character. -/
theorem algebra_231677 {R : Type*} [CommMonoid R] {S : Type*} [CommMonoid S]
    {R' : Type*} [CommMonoidWithZero R'] {f : R →* S} (hf : Function.Surjective f)
    {χ χ' : MulChar S R'} :
    (MulChar.compMonoidHom χ f) = (MulChar.compMonoidHom χ' f) ↔ χ = χ' := by
  constructor
  · -- Assume (compMonoidHom χ f) = (compMonoidHom χ' f), prove χ = χ'
    intro h_eq
    have h : ∀ s : S, χ s = χ' s := by
      intro s
      have h1 : ∃ r : R, f r = s := by
        apply hf
      rcases h1 with ⟨r, hr⟩
      have h2 : (MulChar.compMonoidHom χ f) r = (MulChar.compMonoidHom χ' f) r := by
        rw [h_eq]
      have h3 : (MulChar.compMonoidHom χ f) r = χ (f r) := by
        -- This requires looking into the definition of compMonoidHom
        sorry
      have h4 : (MulChar.compMonoidHom χ' f) r = χ' (f r) := by
        sorry
      rw [h3, h4] at h2
      rw [show f r = s by exact hr] at h2
      exact h2
    ext s
    exact h s
  · -- Assume χ = χ', prove (compMonoidHom χ f) = (compMonoidHom χ' f)
    intro h_eq
    ext r
    have h3 : (MulChar.compMonoidHom χ f) r = χ (f r) := by
      sorry
    have h4 : (MulChar.compMonoidHom χ' f) r = χ' (f r) := by
      sorry
    rw [h3, h4]
    rw [show χ' = χ by tauto]