import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open CategoryTheory

/-- An abstract compatibility lemma for a "connecting morphism" with respect to
some maps in a category.

This is only a statement stub with `sorry` as the proof, intended to be
replaced later by the concrete version for `groupHomology`. -/
theorem groupHomology.δ_compat_with_change_of_group
    {C : Type _} [Category C]
    (A B : ℕ → C)
    (δ  : ∀ n, A (n + 1) ⟶ A n)
    (δ' : ∀ n, B (n + 1) ⟶ B n)
    (φ_succ : ∀ n, A (n + 1) ⟶ B (n + 1))
    (ψ : ∀ n, A n ⟶ B n)
    (n : ℕ) :
    φ_succ n ≫ δ' n = δ n ≫ ψ n := by
  sorry